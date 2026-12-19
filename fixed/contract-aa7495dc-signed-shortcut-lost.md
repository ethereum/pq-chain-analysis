---
id: contract-aa7495dc-signed-shortcut-lost
format: 2
title: SY-testETH permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit is lost, for holders who move to real code; approve stays open and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  code: bytecode
  code_url: https://etherscan.io/address/0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 432
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code; permit stops
  for them.
evidence_level: bytecode
checks:
- id: name
  call: '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  fn: name()(string)
  is: SY-testETH
  says: the token's name on chain is SY-testETH
  for:
  - what
- id: permit-ok
  call: '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  data: '0xd505accf0000000000000000000000001bd5c90927cb4720c9dbb8209cf05a57f76df1aa000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b6c09d39822dd91072a78ad25ab4ab3bdc20efeef67761677810059fa197b93920acc27fc8ddf9f1985f0b9d25ebfed837251331f83572a07d9aa1d70b75d64e6'
  is: 0x
  says: a permit signed with ECDSA by the owner 0x1bd5...f1aa is accepted
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b6c09d39822dd91072a78ad25ab4ab3bdc20efeef67761677810059fa197b93920acc27fc8ddf9f1985f0b9d25ebfed837251331f83572a07d9aa1d70b75d64e6'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: the recovered address must equal the owner named in the
    call'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x1bd5c90927cb4720c9dbb8209cf05a57f76df1aa'
  is: true
  says: a holder can set the same allowance by calling approve directly, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  has: 20c13b0b
  absent: true
  says: the code never asks an owner through the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-2
- id: supply
  call: '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  fn: totalSupply()(uint256)
  is: 192665042186151159
  says: SY-testETH tokens are outstanding with their holders
  for:
  - whose
- id: backing
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  is: 192665042186151159
  says: the contract holds wstETH equal to the SY supply, the backing of its holders' tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aa7495dc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SY-testETH token: permit accepts only an ECDSA signature for the named owner (shown
    by a simulated permit and its refusal for another owner), no ERC-1271; approve stays direct. PQ-19, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode; wstETH held equals the SY supply, users''. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad calls show ECDSA permit tied to the owner, both ERC-1271 selectors absent from bytecode, and direct approve returns true at block 26438999"
  claims: "3a82f46c827e9729cffc40f6a2d32a563a8ad3f443351af9ae1c162d774c5fe4"
related: []
---

## What happens

This token, SY-testETH, lets a holder approve a spender with approve or with a permit signed with ECDSA, whose recovered address must equal the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- A [permit](https://etherscan.io/address/0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8#code) signed by a holder's key is accepted; the same signature for another holder is refused as an invalid signature.
- The [contract code](https://etherscan.io/address/0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8#code) has no ERC-1271 check, so an account with real code has no other way to sign a permit.

## Reviewer notes

### Mechanism

Unverified code, 14,879 bytes. permit (0xd505accf) hashes an EIP-2612 Permit under DOMAIN_SEPARATOR 0xcda8...2355, recovers the signer with ECDSA and reverts 'ERC20Permit: invalid signature' unless it equals the owner argument. A simulated permit for a fresh key (0x1bd5...f1aa, signed for spender 0x...dead, value 1000, deadline max) returns success at the block; the same (v, r, s) with owner 0x...beef reverts with that reason. Neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) occurs in the code, so an owner with real code, whose ecrecover returns nothing under EIP-8151, cannot pass permit. approve (0x095ea7b3) called directly by the holder returns true and needs no signature. The code holds wstETH equal to its own totalSupply (192,665,042,186,151,159 each), so the backing belongs to SY holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a lock: approve and transferFrom stay open by direct calls; nothing here waits on a signature that others hold.
- Ruled out: proxy or copies: the dossier lists no proxy, no implementation and no copies; the code runs at this address with its own supply.
- Ruled out: a rated issue: no other function in the selector list takes a signature, and the dossier lists no replays or fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
