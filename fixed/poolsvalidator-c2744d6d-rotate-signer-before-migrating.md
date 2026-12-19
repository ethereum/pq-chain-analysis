---
id: poolsvalidator-c2744d6d-rotate-signer-before-migrating
format: 2
title: Soil's backend signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the backend signer's account takes real code, and an admin can set a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db'
  name: PoolsValidator
  project: soil
  code: verified
  code_url: https://etherscan.io/address/0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new backend signer with updateBackendSigner before moving that backend account to real code.
evidence_level: source
checks:
- id: linked
  call: '0xdd3fc071c8c9aa1818c3b5e86f6438f4bd5c4c05'
  fn: validator()(address)
  is: '0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db'
  says: the pools contract stores this validator as the checker of its user actions
  for:
  - evidence-2
  - what
- id: caller
  call: '0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db'
  fn: allowedCaller(address)(bool)
  args:
  - '0xdd3fc071c8c9aa1818c3b5e86f6438f4bd5c4c05'
  is: 'true'
  says: the pools contract is an allowed caller of the validation functions
  for:
  - evidence-2
  - what
- id: poolsvalidates
  source: '0xdd3fc071c8c9aa1818c3b5e86f6438f4bd5c4c05'
  file: .sol
  lines:
  - 3086
  - 3092
  has: validator.validateDeposit(
  says: the pools contract hands a deposit to this validator to check; the same file calls it for withdrawals, claims,
    unlocks and redeposits
  for:
  - evidence-2
  - what
- id: domain
  source: '0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db'
  file: .sol
  line: 1843
  has: EIP712("Soil", "2")
  says: the validator signs under the Soil domain
  for:
  - project
  - what
- id: onlyallowed
  source: '0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db'
  file: .sol
  lines:
  - 1864
  - 1866
  has: require(allowedCaller[msg.sender], "Restricted to allowed contract.");
  says: only callers the admin allowed may run the validation functions
  for:
  - evidence-1
- id: ecdsa
  source: '0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db'
  file: .sol
  lines:
  - 1741
  - 1744
  has: protocolSettings.backendSigner() == ECDSA.recover(_hash, _signature)
  says: every signed validation requires the signature to recover, by ECDSA, to the stored backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x6be92b4de9588e4014bbdeeaa531794f4fc59f9a'
  fn: backendSigner()(address)
  is: '0xde2675a45f8333adac06125f6216619654246831'
  says: the stored key every validation must recover to, read in the settings contract at the block
  for:
  - what
- id: signercode
  code: '0xde2675a45f8333adac06125f6216619654246831'
  is: empty
  says: the backend signer is an externally owned account
  for:
  - notes
- id: signernonce
  nonce: '0xde2675a45f8333adac06125f6216619654246831'
  is: 0
  says: the backend signer has never sent a transaction and is presumed live
  for:
  - notes
- id: rotate
  source: '0x6be92b4de9588e4014bbdeeaa531794f4fc59f9a'
  file: .sol
  lines:
  - 941
  - 943
  has: function updateBackendSigner(address newBackendSigner) external onlyRole(ADMIN_ROLE) {
  says: updateBackendSigner writes a new backendSigner; only an ADMIN_ROLE holder may call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: roleadmin
  call: '0x6be92b4de9588e4014bbdeeaa531794f4fc59f9a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xaaf9df5b108cc4253a4b5767d5d11e261b215ce3'
  is: 'true'
  says: the deployment's super admin holds the role that calls updateBackendSigner at the block
  for:
  - action
  - evidence-3
  - what
- id: admincode
  code: '0xaaf9df5b108cc4253a4b5767d5d11e261b215ce3'
  is: empty
  says: that super admin is an externally owned account that can send the transaction
  for:
  - what
- id: no1271
  bytecode: '0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db'
  has: 1626ba7e
  absent: true
  says: 'no final ERC-1271 selector in the code: a signer with code is not asked another way'
  for:
  - notes
- id: no1271l
  bytecode: '0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector in the code either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c2744d6d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Soil''s PoolsValidator (called by the Soil pools contract inside user deposits, withdrawals, claims,
    unlocks and redeposits): every signed check must recover to the stored backendSigner in the linked settings
    contract, writable only by updateBackendSigner under ADMIN_ROLE, held at the block by a live super-admin EOA.
    Moved from the row''s PQ-19 signed-shortcut claim to PQ-17 rotate-signer-before-migrating, INFORMATIONAL: the
    signature checked is the backend''s, never the user''s (the user address only indexes the nonce), so there is
    no user-signed shortcut beside a direct call; once the backend signer''s account takes real code, all five signed
    validations revert until an admin sets a new key. Fix: set a new backendSigner before moving that signer''s
    account to real code. No corrections: author and refuter both agreed on the move; the stored key is a nonce-0
    EOA, both ERC-1271 selectors are absent, and the card does not claim the super admin is the only role holder.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all 14 checks re-ran ok: each signed check requires backendSigner() == ECDSA.recover, the key is a live EOA, and updateBackendSigner under ADMIN_ROLE is the rotation path, so PQ-17 fits"
  claims: "c1f7df737bdc462af94ee0154a5d56dc2aa61d7ee32aebb0ca9ea35816ff7315"
related: []
---

## What happens

The Soil pools contract validates deposits, withdrawals, claims, unlocks and redeposits through this contract. Every signed check must recover to the stored backendSigner key. When that account takes real code, every signed validation reverts until an admin sets a new signer.

## Evidence

- The [verified source](https://etherscan.io/address/0xc2744d6dbc84f6412e4aad2fae16b89b7a90e2db#code) requires every signed validation to recover to the stored backendSigner key.
- The [pools contract](https://etherscan.io/address/0xdd3fc071c8c9aa1818c3b5e86f6438f4bd5c4c05#code) is the allowed caller, and stores this validator as the checker of its user actions.
- [updateBackendSigner](https://etherscan.io/address/0x6be92b4de9588e4014bbdeea531794f4fc59f9a#code) replaces the key; the deployment's super admin holds the role that calls it.

## Reviewer notes

### Mechanism

The Soil pools contract (0xdd3fc071c8c9aa1818c3b5e86f6438f4bd5c4c05) stores this validator and is the caller the validator allows; its user-action flows pass the user's parameters plus a signature to a validate function here. The five signed validate functions hash EIP-712 typed data built from the user's current nonce, then verifyEIP712Signature requires protocolSettings.backendSigner() == ECDSA.recover(digest, signature) and bumps the user's nonce. The signature checked is the backend's, never the user's; the user's address only indexes the nonce. The key lives in the settings contract the validator links immutably (0x6be92b4de9588e4014bbdeea531794f4fc59f9a): address public backendSigner, set in its constructor and writable only by the ADMIN_ROLE-only updateBackendSigner. The constructor granted that role to a super admin (0xaaf9df5b108cc4253a4b5767d5d11e261b215ce3), which holds the role at the block and is an externally owned account; the card does not claim it is the only role holder (only logs could show). At the block the stored key is 0xde2675a45f8333adac06125f6216619654246831, an externally owned account that has never sent a transaction and is presumed live. Under EIP-8151, once that signer account takes real code, ecrecover returns nothing, ECDSA.recover reverts, and all five signed validations revert: user actions on the pools contract stop until an admin sets a new backendSigner. An EIP-7702 delegation on the signer account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The row's old claim, a user-signed shortcut beside a direct call: the user never signs here; the recovered address is compared with a stored key, so this is a rotation notice, not a lost shortcut.
- Ruled out: No ERC-1271 path for a signer with code: the final and legacy selectors are absent from the runtime code, and the only comparison is ECDSA.recover against the stored key.
- Ruled out: No second path into the signed checks: all five signed validate functions end in the same verifyEIP712Signature; the remaining validate functions check pool parameters and take no signature.
- Ruled out: The signed path is open at the block: the stored key is a live externally owned account, and the pools contract is wired in as the allowed caller.
- Ruled out: This address has never been called at top level and holds nothing; the pools contract calls it inside user transactions, so the zero activity count does not mean the code is unused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
