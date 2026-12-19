---
id: contract-0795ab0d-signed-shortcut-lost
format: 2
title: Vault share permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; approve still works by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0795ab0dc75497a2c3f6345f2de0feef0eaa28c3'
  code: bytecode
  code_url: https://etherscan.io/address/0x0795ab0dc75497a2c3f6345f2de0feef0eaa28c3#code
  proxy_of: '0x2998d40665a70a6fc639277790f373905b51c670'
  copies: 8
  family: 4e1de240ddce8c6a0909621f7f25d7cd
  upgradeable: 'yes'
  admin: '0x79bb634d521e585a6e1eeec4facb7efbb623b1cf'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to use approve instead of permit before their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x2998d40665a70a6fc639277790f373905b51c670'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the vault share token has an EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: approve
  selector: '0x2998d40665a70a6fc639277790f373905b51c670'
  fn: approve(address,uint256)
  says: the share token has approve, called directly by the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom
  selector: '0x2998d40665a70a6fc639277790f373905b51c670'
  fn: transferFrom(address,address,uint256)
  says: the share token has transferFrom, which spends an allowance
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x2998d40665a70a6fc639277790f373905b51c670'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - what
- id: compare
  bytecode: '0x2998d40665a70a6fc639277790f373905b51c670'
  has: 5b90508973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614611a15576040517f4b800e46
  says: the recovered address must equal the owner argument, else permit reverts ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: permit-reverts
  call: '0x0795ab0dc75497a2c3f6345f2de0feef0eaa28c3'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817982222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x4b800e4600000000000000000000000041633ec076b7d768c006726516c4e5542119f4be000000000000000000000000000000000000000000000000000000000000dead'
  says: 'permit with a signature the owner did not make reverts ERC2612InvalidSigner: the recovered signer is checked
    against the owner'
  for:
  - evidence-1
  - what
- id: asset
  call: '0x0795ab0dc75497a2c3f6345f2de0feef0eaa28c3'
  fn: asset()(address)
  is: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  says: the vault's asset is sUSDe
  for:
  - what
- id: name
  call: '0x0795ab0dc75497a2c3f6345f2de0feef0eaa28c3'
  fn: name()(string)
  is: iUSD0++
  says: the share token is named iUSD0++
  for:
  - what
- id: supply
  call: '0x0795ab0dc75497a2c3f6345f2de0feef0eaa28c3'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: the vault has 1e18 shares
  for:
  - what
- id: dead
  call: '0x0795ab0dc75497a2c3f6345f2de0feef0eaa28c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '1000000000000000000'
  says: the dead address holds all 1e18 shares
  for:
  - what
- id: unpaused
  call: '0x0795ab0dc75497a2c3f6345f2de0feef0eaa28c3'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0795ab0d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The iUSD0++ sUSDe vault behind this proxy (unverified implementation): ECDSA-only permit reverting
    ERC2612InvalidSigner, no ERC-1271 fallback; direct approve works and deposits are open: migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare bytes and permit-reverts (ERC2612InvalidSigner for a forged signature) show the owner check; approve/transferFrom selectors present; asset() sUSDe and name iUSD0++ back 'sUSDe vault'"
  claims: "8f1dfcf6bcc94876874c22f28ed8536946c86b48de2844a988ce096ed959f0bf"
related: []
---

## What happens

This sUSDe vault (iUSD0++) has a permit that recovers the signer with ECDSA and requires it to be the owner named in the call. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. At the block all shares sit at the dead address.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x2998d40665a70a6fc639277790f373905b51c670#code) has permit, which reverts with ERC2612InvalidSigner unless the recovered address is the owner.
- The same [bytecode](https://etherscan.io/address/0x2998d40665a70a6fc639277790f373905b51c670#code) has approve and transferFrom, which take no signature.

## Reviewer notes

### Mechanism

EIP-1967 proxy to unverified implementation 0x2998...c670, an OpenZeppelin v5-style ERC-4626 vault with ERC20Permit, Pausable and Ownable2Step selectors; asset() is sUSDe, name and symbol iUSD0++. permit (0xd505accf) checks the deadline (ERC2612ExpiredSignature), builds the EIP-712 digest, calls the ecrecover precompile forwarding all gas (GAS STATICCALL at 0x31e5), reverts ECDSAInvalidSignature on a zero result, then compares the recovered address with the owner argument (EQ at 0x19bf) and otherwise reverts ERC2612InvalidSigner(signer, owner). A call with a made-up signature at the block reverts ERC2612InvalidSigner. approve (0x095ea7b3) sets the caller's allowance directly and transferFrom spends it. At the block paused() is false, totalSupply is 1e18 shares and balanceOf(0x...dEaD) is 1e18, and the vault holds 1e18 sUSDe wei. The proxy admin is ProxyAdmin 0x79bb...b1cf, whose owner 0x3B0A...1862 is a contract that is also the vault's pendingOwner.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: ERC-1271: the implementation's bytecode has no isValidSignature selector (0x1626ba7e); the recovered address is compared directly with the owner argument (EQ at 0x19bf).
- Ruled out: fixed gas: every STATICCALL in the implementation forwards all gas (GAS before each), including the precompile call at 0x31e5, so nothing breaks with nobody migrating.
- Ruled out: a closed path: permit is open at the block; paused() is false and the deadline is the caller's argument.
- Ruled out: copies: the family has 8 addresses running this code; the dossier lists none by address, and each has its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
