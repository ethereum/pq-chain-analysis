---
id: ppf-d0d008d9-rotate-signer-before-migrating
format: 2
title: PPF operator must rotate its signing key before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signing key is stored and the operator can replace it itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  name: PPF
  code: verified
  code_url: https://etherscan.io/address/0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7#code
  copies: 2
  family: 2659de78f5964444697f328d753dfe54
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the operator with setOperator before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  file: PPF.sol
  line: 154
  has: contract PPF is IFeed, TimeHelpers {
  says: the contract is named PPF
  for:
  - name
- id: update-cmp
  source: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  file: PPF.sol
  line: 214
  has: require(h.personalRecover(sig) == operator, ERROR_BAD_SIGNATURE);
  says: update requires the recovered signer to equal the stored operator
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  file: PPF.sol
  line: 57
  has: return ecrecover(hash, v, r, s);
  says: the recovery helper calls ecrecover
  for:
  - what
- id: operator
  call: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  fn: operator()(address)
  is: '0x4cb3fd420555a09ba98845f0b816e45cfb230983'
  says: the operator the contract stores at the block
  for:
  - justification
  - what
- id: operator-owner
  call: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  fn: operatorOwner()(address)
  is: '0x4cb3fd420555a09ba98845f0b816e45cfb230983'
  says: the operator owner is the same account
  for:
  - what
- id: operator-eoa
  code: '0x4cb3fd420555a09ba98845f0b816e45cfb230983'
  is: empty
  says: the operator account holds no code at the block
  for:
  - what
- id: operator-nonce
  nonce: '0x4cb3fd420555a09ba98845f0b816e45cfb230983'
  min: 1
  says: the operator account has sent transactions
  for:
  - what
- id: rotate-guard
  source: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  file: PPF.sol
  line: 281
  has: require(msg.sender == operator || msg.sender == operatorOwner, ERROR_CAN_NOT_SET_OPERATOR);
  says: setOperator accepts the operator or the operator owner as caller
  for:
  - action
  - justification
  - what
- id: rotate-op-ok
  call: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  from: '0x4cb3fd420555a09ba98845f0b816e45cfb230983'
  reverts: false
  says: setOperator simulated from the operator passes
  data: '0xb3ab15fb0000000000000000000000004cb3fd420555a09ba98845f0b816e45cfb230983'
  for:
  - action
  - justification
- id: rotate-denied
  call: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: PPF_CAN_NOT_SET_OPERATOR
  says: the same call from an unrelated address reverts with the contract's own message
  data: '0xb3ab15fb0000000000000000000000004cb3fd420555a09ba98845f0b816e45cfb230983'
  for:
  - notes
- id: setter
  source: '0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7'
  file: PPF.sol
  line: 278
  has: function setOperator(address _operator) external {
  says: the function setOperator is declared here
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xd0d008d9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signing key is stored and the operator can replace it itself.; the refuter
    was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: update-cmp, recover, operator, operator-owner, operator-eoa, operator-nonce and rotate-guard read what the card states; update is public with only the signature guard."
  claims: "d4a22950ffc4740873aba6324ca7778b0dd2c64afe3d5c6fec349abc6388ec1a"
related: []
---

## What happens

PPF's update recovers a signature and requires the result to equal the stored operator. The operator reads an account with no code that has sent transactions; the operator or the operator owner can replace it, and both read the same account.

## Evidence

- [update](https://etherscan.io/address/0xd0d008d9470b6b9824a4e29dcc57cef930a02cd7#code) requires the recovered signature to equal the operator.

## Reviewer notes

### Mechanism

update-cmp: update recovers the signature of its hash and compares the result with the stored operator. recover: the recovery helper calls ecrecover. operator and operator-owner read one account; operator-eoa and operator-nonce read that account's code and transaction count. rotate-guard shows the setOperator guard; rotate-op-ok simulates the call from the operator.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: rotate-denied: setOperator from an unrelated address reverts with the contract's own message.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
