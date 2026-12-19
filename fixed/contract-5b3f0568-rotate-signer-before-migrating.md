---
id: contract-5b3f0568-rotate-signer-before-migrating
format: 2
title: Bonus claims stop if the claim signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer moves to real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9'
  code: bytecode
  code_url: https://etherscan.io/address/0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9#code
  copies: 2
  family: bbd9d1dd13d34c29c3cdf80e607664bd
  upgradeable: 'no'
  admin: '0x66a2d663f73d151e7ef552196de163d8023bc39e'
value:
  usd: 77743
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with updateSigner before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claim-sel
  bytecode: '0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9'
  has: 637796e4ce
  says: the code has the signed claim function
  for:
  - what
- id: cmp
  bytecode: '0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9'
  has: 6007546001600160a01b03908116911614
  says: the recovered address is compared for equality with the address in slot 7
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9'
  slot: '0x7'
  is: '0x000000000000000000000000fd2ac595d84628003abfda3096e9a88c53ccbaa4'
  says: slot 7 holds the claim signer
  for:
  - what
- id: setter
  bytecode: '0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9'
  has: '6007805460016001'
  says: updateSigner loads and rewrites slot 7
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-gate
  bytecode: '0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9'
  has: 6000546001600160a01b031633146101e0
  says: the setter checks that the caller is the owner in slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9'
  fn: owner()(address)
  is: '0x66a2d663f73d151e7ef552196de163d8023bc39e'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x66a2d663f73d151e7ef552196de163d8023bc39e'
  is: 10
  says: the owner key has sent transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b3f0568, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified bonus distributor: claimWithSig recovers a signature (all gas forwarded) and pays
    only when it equals the one signer stored in slot 7, an account with no code at the block; updateSigner, gated
    to the owner in slot 0 (a live account, nonce 10), replaces it. Under EIP-8151 claims stop only if that signer''s
    account takes real code: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, a candidate
    because the code is unverified and because who holds the signer key and whose the held tokens are stays open.
    The refuter agreed and added that the owner can also move the tokens out (withdrawDust), so nothing locks. Read
    by the reader against the sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithSig compares the recovered signer with stored slot 7 (cmp check), and owner-only updateSigner (owner-gate, setter) can rotate that slot before migrating"
  claims: "8f218696d9037f06d43da8016bf2d45d83ed4782d75a69d9cead1a3eddd07861"
related: []
---

## What happens

This distributor pays a claim only when the recovered signer equals one stored signer key. If that signer's account takes real code, claims revert; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The [bytecode](https://etherscan.io/address/0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9#code) compares the recovered address with the stored signer, and updateSigner, owner only, replaces it.

## Reviewer notes

### Mechanism

Unverified code. claimWithSig (0x7796e4ce) recovers a signature with a STATICCALL that forwards all gas, then compares the returned address with storage slot 7 (getSigner, 0xfd2ac595..., an account with no code at the block). updateSigner (0xa7ecd37e) passes the owner check (slot 0 == CALLER), rejects the zero address (ZERO_ADDRESS) and writes slot 7. The owner 0x66a2d663... is an account with no code and nonce 10.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: the only comparison of the recovered address is the equality with slot 7.
- Ruled out: a fixed gas amount: the recovery call forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a dead owner: owner() is an account with nonce 10 at the block.

### Questions

- No call in the last 90 days; who holds the signer key (team or a service) is not shown by the chain, and whose money the held tokens are is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
