---
id: vvspair-bdd5e759-signed-shortcut-lost
format: 2
title: VVS GOLD/WETH LP holders with real code lose permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code still calls approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1'
  name: VVSPair
  label: 'created by VVS Finance: Factory'
  code: verified
  code_url: https://etherscan.io/address/0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1#code
  copies: 20
  family: 6254d6e31151f9d547519397580b48ef
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to call approve directly once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: pair
  call: '0x54ff509102d51bf4e0d06184a051c1e917333254'
  fn: getPair(address,address)(address)
  args:
  - '0x089453742936dd35134383aee9d78bee63a69b01'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1'
  says: the VVS factory registers this address as its GOLD/WETH pair
  for:
  - what
- id: permit-sel
  selector: '0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has permit
  for:
  - justification
  - what
- id: permit-typehash
  bytecode: '0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit signs the EIP-2612 Permit type
  for:
  - notes
- id: permit-recovers
  call: '0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'VVS: INVALID_SIGNATURE'
  says: permit accepts only a signature that recovers to the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-direct
  call: '0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: a holder approves directly without a signature
  for:
  - action
  - justification
  - what
  - whose
- id: push20-a
  code: '0x159594ce881514905394d1915497d19052531151'
  is: empty
  says: the one non-ASCII PUSH20 constant is not a contract
  for:
  - notes
- id: src-permit
  source: '0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1'
  file: VVSPair.sol
  line: 283
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''VVS: INVALID_SIGNATURE'');'
  says: permit accepts only a signature recovering to the owner named in the call
  for:
  - evidence-1
- id: src-approve
  source: '0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1'
  file: VVSPair.sol
  lines:
  - 255
  - 256
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance directly
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bdd5e759, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VVS Finance GOLD/WETH pair, VVSPair (verified): permit requires the recovered address to be the
    owner named in the call (VVSPair.sol line 283, ecrecover with all gas), no ERC-1271; a holder''s approve (lines
    255-256) does the same act directly. Re-rated LOW -> INFORMATIONAL PQ-19. Dormant pair (reserves last changed
    2024-06-30), liquidity not gone (only the 1,000 minimum units at the zero address). Refuter agreed. Reader correction
    from the verifier: the shipped dossier had it unverified; the tool now reads it verified as VVSPair, so the
    header, evidence and checks cite the source.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit lost, approve kept: VVSPair.sol:283 requires recovered == owner, approve (255-256) sets msg.sender's allowance; both re-run ok on the node"
  claims: "bd40b92c20015a7acdf8e5831333ad313dbedb342909c55ed9bf18f3d12d71b9"
related: []
---

## What happens

This VVS Finance pair's LP token lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code can no longer use permit; approve still works.

## Evidence

- [Verified source](https://etherscan.io/address/0xbdd5e7593d7f9ebd042b141a0f32ba22346224a1#code), VVSPair.sol line 283: permit requires the recovered address to be the owner.

## Reviewer notes

### Mechanism

Verified VVSPair, a Uniswap V2 style pair (factory 0x54Ff5091..., getPair(GOLD, WETH) returns this address). permit (0xd505accf) hashes the EIP-2612 typehash 0x6e71edae... with the domain separator, recovers the signer with ecrecover and reverts 'VVS: INVALID_SIGNATURE' unless it equals the owner argument; a call with a junk signature reverts with that text at the block. No ERC-1271 selector (0x1626ba7e) is in the code. approve (0x095ea7b3) from the holder succeeds. Reserves were last updated at timestamp 1719729527 (2024-06-30); the pair holds 1e18 GOLD units and 1e12 wei WETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: address constants: the code holds three PUSH20 values (0x159594ce…1151, and the ASCII 'ds-math-mul-overflow' and 'ds-math-add-overflow'), none with code at the block; its PUSH32 values are revert strings, event topics, the domain-type hash and the permit typehash. The only key permit compares against is its owner argument.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.
- Ruled out: not in use: the pair is the factory's registered GOLD/WETH pair and holds reserves, so it is not an implementation or a retired copy; 19 other addresses run this code (family of 20).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
