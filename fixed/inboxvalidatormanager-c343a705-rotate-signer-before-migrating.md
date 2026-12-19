---
id: inboxvalidatormanager-c343a705-rotate-signer-before-migrating
format: 2
title: Checkpoint validators must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a validator's account takes real code; the owner-only setters replace validators.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  name: InboxValidatorManager
  code: verified
  code_url: https://etherscan.io/address/0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8#code
  copies: 6
  family: 21c10681712fa7f9abb18d831da7ebfa
  upgradeable: 'no'
  admin: '0x12c5ab61fe17df9c65739dba73df294708f78d23'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Enroll a replacement and unenroll the old validator before that validator's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  file: InboxValidatorManager.sol
  has: contract InboxValidatorManager is MultisigValidatorManager {
  says: the contract declaration
  line: 3902
  for:
  - name
- id: recover
  source: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  file: InboxValidatorManager.sol
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(_digest), _signature);
  says: the whole function that recovers a checkpoint signer ends in ECDSA.recover over the digest and the signature
  lines:
  - 3322
  - 3331
  for:
  - justification
  - what
- id: quorum-fn
  source: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  file: InboxValidatorManager.sol
  has: function isQuorum(
  says: isQuorum header
  line: 3263
  for:
  - evidence-1
- id: quorum-count
  source: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  file: InboxValidatorManager.sol
  has: if (isValidator(_signer)) {
  says: isQuorum recovers each signer, counts the ones that are validators and compares the count with the threshold
  lines:
  - 3263
  - 3294
  for:
  - evidence-1
  - justification
  - what
- id: process-q
  source: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  file: InboxValidatorManager.sol
  has: require(isQuorum(_root, _index, _signatures), "!quorum");
  says: process requires isQuorum before it submits the message to the inbox
  lines:
  - 3935
  - 3946
  for:
  - what
- id: enroll-fn
  source: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  file: InboxValidatorManager.sol
  has: function enrollValidator(address _validator) external onlyOwner {
  says: enrollValidator header with its owner guard
  line: 3213
  for:
  - action
  - evidence-2
  - justification
- id: unenroll-fn
  source: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  file: InboxValidatorManager.sol
  has: function unenrollValidator(address _validator) external onlyOwner {
  says: unenrollValidator header with its owner guard
  line: 3222
  for:
  - action
  - evidence-2
  - justification
- id: enroll-guard
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: enrollValidator(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner caller is refused by enrollValidator
  for:
  - action
  - evidence-2
  - justification
- id: unenroll-guard
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: unenrollValidator(address)
  args:
  - '0x013d01a570b5cfa19032c5176488b5824e225a6b'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner caller is refused by unenrollValidator
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: owner()(address)
  is: '0x12c5ab61fe17df9c65739dba73df294708f78d23'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x12c5ab61fe17df9c65739dba73df294708f78d23'
  is: contract
  says: the owner account holds contract code at the block
  for:
  - notes
- id: threshold
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: threshold()(uint256)
  is: 4
  says: the threshold reads 4
  for:
  - what
- id: count
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: validatorCount()(uint256)
  is: 6
  says: six validators are enrolled
  for:
  - what
- id: isval0
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: isValidator(address)(bool)
  args:
  - '0x013d01a570b5cfa19032c5176488b5824e225a6b'
  is: true
  says: validator 1 is enrolled
  for:
  - what
- id: code0
  code: '0x013d01a570b5cfa19032c5176488b5824e225a6b'
  is: empty
  says: validator 1 holds no code
  for:
  - what
- id: nonce0
  nonce: '0x013d01a570b5cfa19032c5176488b5824e225a6b'
  is: 0
  says: validator 1 has sent no transaction
  for:
  - what
- id: isval1
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: isValidator(address)(bool)
  args:
  - '0x15328b90afd81f27799808fe33c6c7245163e74b'
  is: true
  says: validator 2 is enrolled
  for:
  - what
- id: code1
  code: '0x15328b90afd81f27799808fe33c6c7245163e74b'
  is: empty
  says: validator 2 holds no code
  for:
  - what
- id: nonce1
  nonce: '0x15328b90afd81f27799808fe33c6c7245163e74b'
  is: 0
  says: validator 2 has sent no transaction
  for:
  - what
- id: isval2
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: isValidator(address)(bool)
  args:
  - '0x417fe403198c7d817a4fcd8cd59d8d7421626296'
  is: true
  says: validator 3 is enrolled
  for:
  - what
- id: code2
  code: '0x417fe403198c7d817a4fcd8cd59d8d7421626296'
  is: empty
  says: validator 3 holds no code
  for:
  - what
- id: nonce2
  nonce: '0x417fe403198c7d817a4fcd8cd59d8d7421626296'
  is: 0
  says: validator 3 has sent no transaction
  for:
  - what
- id: isval3
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: isValidator(address)(bool)
  args:
  - '0x24f9004c3e02c8c354881685b221cad8faf4d9b0'
  is: true
  says: validator 4 is enrolled
  for:
  - what
- id: code3
  code: '0x24f9004c3e02c8c354881685b221cad8faf4d9b0'
  is: empty
  says: validator 4 holds no code
  for:
  - what
- id: nonce3
  nonce: '0x24f9004c3e02c8c354881685b221cad8faf4d9b0'
  is: 0
  says: validator 4 has sent no transaction
  for:
  - what
- id: isval4
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: isValidator(address)(bool)
  args:
  - '0x7e303dac8b6b24cac10b6f032e0ef373a1d80299'
  is: true
  says: validator 5 is enrolled
  for:
  - what
- id: code4
  code: '0x7e303dac8b6b24cac10b6f032e0ef373a1d80299'
  is: empty
  says: validator 5 holds no code
  for:
  - what
- id: nonce4
  nonce: '0x7e303dac8b6b24cac10b6f032e0ef373a1d80299'
  is: 0
  says: validator 5 has sent no transaction
  for:
  - what
- id: isval5
  call: '0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8'
  fn: isValidator(address)(bool)
  args:
  - '0x73c7d898546a6c595ca7c32d52aa45d75f428a7d'
  is: true
  says: validator 6 is enrolled
  for:
  - what
- id: code5
  code: '0x73c7d898546a6c595ca7c32d52aa45d75f428a7d'
  is: empty
  says: validator 6 holds no code
  for:
  - what
- id: nonce5
  nonce: '0x73c7d898546a6c595ca7c32d52aa45d75f428a7d'
  is: 0
  says: validator 6 has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc343a705, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until a validator''s account takes real code; the owner-only setters
    replace validators. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: threshold 4, 6 enrolled validators with no code/nonce, isQuorum ECDSA count and process require !quorum, onlyOwner setters all read at the block"
  claims: "42902eae631c9eb45a71b937ae9ed14e371be46bc8bcee95b1dac0693c659544"
related: []
---

## What happens

The contract submits a message once at least 4 signatures recover, with ECDSA, to enrolled validators. Six validators are enrolled; none holds code or has sent a transaction. A validator whose account takes real code stops counting.

## Evidence

- [isQuorum](https://etherscan.io/address/0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8#code) counts the signers that recover to enrolled validators and compares the count with the threshold.
- [enrollValidator](https://etherscan.io/address/0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8#code) and unenrollValidator replace validators, and a non-owner caller is refused.

## Reviewer notes

### Mechanism

recover: the function that recovers a checkpoint signer ends in ECDSA.recover. quorum-count: isQuorum recovers each signature, counts the signers that are enrolled and compares the count with the threshold. process-q: process requires isQuorum. enroll-fn, unenroll-fn: owner-only functions that change the validator set; enroll-guard, unenroll-guard: a non-owner caller is refused. owner, owner-code: the owner is an account with contract code.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 branch for a validator with code: recover shows the whole signer-recovery function, which ends in ECDSA.recover, and quorum-count shows the count comes from those recovered signers.

### Questions

- The owner is an account with contract code (owner-code); whether and how it can call enrollValidator and unenrollValidator is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
