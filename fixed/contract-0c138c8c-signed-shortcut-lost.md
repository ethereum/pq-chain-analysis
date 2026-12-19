---
id: contract-0c138c8c-signed-shortcut-lost
format: 2
title: CellSwap V2 pool permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a share holder that moves its account to real code loses permit; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  code: bytecode
  code_url: https://etherscan.io/address/0x0c138c8c0886d533389c95a278ca1f33081e5749#code
  copies: 35
  family: 11a6d04119dbcd79c4f397a45275f0b1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to call approve, not sign a permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  fn: name()(string)
  is: CellSwap V2
  says: the pool's share token is named CellSwap V2
  for:
  - what
- id: permit-sel
  selector: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
  - whose
- id: approve-sel
  selector: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  fn: approve(address,uint256)
  says: the code has approve, which a holder calls directly without a signature
  for:
  - action
  - justification
  - what
- id: ecrecover
  bytecode: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  has: '6000600182868686604051600081526020016040'
  says: permit calls precompile 0x01 (ecrecover) with the digest and v, r, s
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  has: 1415801561274e57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6127c057
  says: the recovered address must be nonzero and equal the owner argument, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: invalid-sig
  bytecode: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  has: 43656c7377617056323a20494e56414c49445f5349474e4154555245
  says: 'the revert text CelswapV2: INVALID_SIGNATURE is in the code'
  for:
  - notes
- id: no-1271
  selector: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 shares exist
  for:
  - evidence-2
  - what
- id: zero-holds
  call: '0x0c138c8c0886d533389c95a278ca1f33081e5749'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 shares
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c138c8c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CellSwap V2 pair, unverified (Uniswap V2 copy): permit recovers with ecrecover only, no ERC-1271;
    approve stays direct; all shares at the zero address. LOW to INFORMATIONAL signed-shortcut notice (PQ-19), candidate
    (bytecode). Refuter agrees; verify_card accepted. 35 addresses run this code; this card covers this one.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover signer to equal the owner, no ERC-1271 (ecrecover, compare, no-1271); approve is direct (approve-sel)"
  claims: "a4c1096d124a54623fe7c98583f727b88c790739606df8c451623e7e28a074e3"
related: []
---

## What happens

This CellSwap V2 pool lets a holder of its liquidity shares approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. Today all shares sit at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x0c138c8c0886d533389c95a278ca1f33081e5749#code) recovers the signer with ecrecover, requires it to equal the owner, and has no ERC-1271 path.
- All 1,000 shares of [the pool](https://etherscan.io/address/0x0c138c8c0886d533389c95a278ca1f33081e5749) are held by the zero address at the block.

## Reviewer notes

### Mechanism

The code is an unverified Uniswap V2 pair fork (revert strings 'CelswapV2: ...', name() 'CellSwap V2'). permit (selector 0xd505accf) checks the deadline ('CelswapV2: EXPIRED'), builds the EIP-712 digest (0x1901 prefix, DOMAIN_SEPARATOR, PERMIT_TYPEHASH, nonce), staticcalls precompile 0x01 with all remaining gas (GAS before STATICCALL at 0x26c8), then requires the recovered address to be nonzero and equal to the owner argument, else reverts 'CelswapV2: INVALID_SIGNATURE'; on success it sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender with no signature. The only guard on the signed path is the deadline and the per-owner nonce; there is no pause, so the path is live for anyone who mints shares (mint 0x6a627842). At the block totalSupply is 1,000 (MINIMUM_LIQUIDITY), all held by address(0), so no holder exists today.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: An ERC-1271 path: the isValidSignature selector 0x1626ba7e is absent from the code, so no signature checker library is used (no OpenZeppelin or Solady checker); ECDSA is the only signed path.
- Ruled out: A fixed gas amount: the precompile call forwards GAS, not a constant, so nothing breaks with nobody migrating.
- Ruled out: A rated issue (signature held and acted on by another party): a permit is checked in the same call that uses it.
- Ruled out: Source on Sourcify or Blockscout: neither has verified source for this address (queried 2026-12-10), so the evidence is bytecode.
- Ruled out: Other addresses: the study counts 35 addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
