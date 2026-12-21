---
id: fraxsigner-0413afc3-rotate-signer-before-migrating
format: 2
title: Frax co-signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Approvals stop counting if the key's account takes real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  name: FraxSigner
  code: verified
  code_url: https://etherscan.io/address/0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc6ef452b0de9e95ccb153c2a5a7a90154aab3419'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Add a new key with addSigner and remove the old one before the co-signer service moves its key's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  file: src/FraxSigner.sol
  lines:
  - 105
  - 107
  has: ECDSA.tryRecover(approvalDigest(safe, hash, validUntil, policyHash), v, r, s);
  says: the approval is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  file: src/FraxSigner.sol
  lines:
  - 10
  - 11
  has: The Frax policy co-signer as a Safe owner.
  says: FraxSigner is described as the policy co-signer that Safes have as an owner
  for:
  - what
- id: escape
  source: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  file: src/FraxSigner.sol
  lines:
  - 121
  - 122
  has: pauses the normal path for
  says: with no key active the normal path of the hybrid Safes pauses; customers keep the escape hatch
  for:
  - notes
- id: holder
  source: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  file: src/FraxSigner.sol
  lines:
  - 52
  - 53
  has: hot keys held by the co-signer service
  says: the keys are held by the co-signer service
  for:
  - action
- id: add
  source: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  file: src/FraxSigner.sol
  line: 116
  has: function addSigner(address key) external onlyAdmin {
  says: the admin adds a key immediately
  for:
  - action
  - justification
  - what
- id: remove
  source: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  file: src/FraxSigner.sol
  line: 123
  has: function removeSigner(address key) external onlyAdmin {
  says: the admin removes a key immediately
  for:
  - action
- id: admin
  call: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  fn: admin()(address)
  is: '0xc6ef452b0de9e95ccb153c2a5a7a90154aab3419'
  says: the admin is fixed at deployment
  for:
  - evidence-2
- id: admin-eoa
  nonce: '0xc6ef452b0de9e95ccb153c2a5a7a90154aab3419'
  min: 562
  says: the admin is an account that sends transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-nocode
  code: '0xc6ef452b0de9e95ccb153c2a5a7a90154aab3419'
  is: empty
  says: the admin has no code
  for:
  - action
  - evidence-2
- id: signers
  call: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  fn: signers()(address[])
  is:
  - '0x02272dca41a0f1d6870c04ce56a4446ef8925894'
  says: one key is active
  for:
  - evidence-2
- id: key-eoa
  nonce: '0x02272dca41a0f1d6870c04ce56a4446ef8925894'
  is: 0
  says: the active key's account has sent nothing
  for:
  - evidence-2
  - what
- id: key-nocode
  code: '0x02272dca41a0f1d6870c04ce56a4446ef8925894'
  is: empty
  says: the active key's account has no code
  for:
  - evidence-2
- id: tx
  tx: '0x33dfef03ab3f9d96868b77d7fe1ae13fb5ee38e3478153cbb26ce5e8df5bf174'
  to: '0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5'
  ok: true
  says: the admin's call to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0413afc3, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Frax co-signer key must be rotated before its account takes real code. FraxSigner co-signs for Safe
    wallets through ERC-1271: it approves when a stored key signed the approval with ECDSA. If that key''s account
    takes real code, its approvals stop counting until the admin adds another key; an EIP-7702 delegation keeps
    working. Add a new key with addSigner and remove the old one before the co-signer service moves its key''s account
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set
    to null (no check shows whose money it is).'
related: []
---

## What happens

FraxSigner co-signs for Safe wallets through ERC-1271: it approves when a stored key signed the approval with ECDSA. If that key's account takes real code, its approvals stop counting until the admin adds another key; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0413afc3b8fad45ef61dff0273737f6c58f1ddf5#code) accepts an approval only if the recovered address is in the stored key set.
- One key is active, held by an account with no code; the admin, also a plain account, added it in [this transaction](https://etherscan.io/tx/0x33dfef03ab3f9d96868b77d7fe1ae13fb5ee38e3478153cbb26ce5e8df5bf174).

## Reviewer notes

### Mechanism

isValidSignature (FraxSigner.sol 80-87) calls _isValidApproval (98-108): it decodes a 103-byte approval, checks its time window, recovers the signer with ECDSA.tryRecover and returns true only if the recovered address is in the stored set _signers. There is no ERC-1271 branch for a key with real code. addSigner and removeSigner (116-126) change the set and are callable only by the immutable admin (50, 65-68). The admin is an ordinary account with 562 transactions; the one active key is an ordinary account with no transactions. If that key's account took real code, ecrecover would return nothing under EIP-8151 and the key would stop counting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with real code: _isValidApproval has none (lines 98-108).
- Ruled out: a fixed gas amount on the recovery: tryRecover uses the plain ecrecover call, no gas constant (line 105-106).
- Ruled out: admin unable to act: it is an account with code size 0 and 562 transactions, the latest to this contract in the last 90 days.
- Ruled out: which Safes use FraxSigner as an owner is not read here (needs logs of the Safes); whose is taken from the source's description of customers' hybrid Safes.
- Ruled out: a second path: the admin has no function that skips the key; with no key active the normal path stops and the source says customers keep a recovery module.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
