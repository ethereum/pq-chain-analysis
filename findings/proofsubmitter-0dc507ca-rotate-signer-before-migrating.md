---
id: proofsubmitter-0dc507ca-rotate-signer-before-migrating
format: 2
title: Account signing keys must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from the owner or an operator stop counting once that key's account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dc507caaad59446719f56a9a65623fd9e549414'
  name: ProofSubmitter
  code: verified
  code_url: https://etherscan.io/address/0xdd0cf5f4f98e564bc5a1ee8cc3a5a06eb5332783#code
  proxy_of: '0xdd0cf5f4f98e564bc5a1ee8cc3a5a06eb5332783'
  copies: 2
  family: a93489d5988288066c118638c853e5ee
  upgradeable: 'no'
  admin: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new operator with setOperator before moving an operator's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xdd0cf5f4f98e564bc5a1ee8cc3a5a06eb5332783'
  file: src/proofSubmitter/ProofSubmitter.sol
  line: 22
  has: contract ProofSubmitter is
  says: the contract is named ProofSubmitter
  for:
  - name
- id: clone
  bytecode: '0x0dc507caaad59446719f56a9a65623fd9e549414'
  has: 363d3d373d3d3d363d73dd0cf5f4f98e564bc5a1ee8cc3a5a06eb53327835af43d82803e903d91602b57fd5bf3
  says: the code fixes its implementation, with no way to change it
  for:
  - notes
- id: ecdsa
  source: '0xdd0cf5f4f98e564bc5a1ee8cc3a5a06eb5332783'
  file: src/proofSubmitter/Erc4337Account.sol
  lines:
  - 81
  - 92
  has: if (isOperator(signer) || signer == owner()) {
  says: the signature is recovered with ECDSA and matched against the operator mapping and the owner
  for:
  - evidence-1
  - justification
  - what
- id: setop
  source: '0xdd0cf5f4f98e564bc5a1ee8cc3a5a06eb5332783'
  file: src/proofSubmitter/ProofSubmitter.sol
  line: 107
  has: function setOperator(address _newOperator) external onlyOperatorOrOwner {
  says: an operator or the owner can mark a new operator
  for:
  - action
  - evidence-2
- id: guard
  source: '0xdd0cf5f4f98e564bc5a1ee8cc3a5a06eb5332783'
  file: src/proofSubmitter/ProofSubmitter.sol
  lines:
  - 49
  - 53
  has: if (!isOperator(msg.sender) && msg.sender != owner()) {
  says: the modifier lets only an operator or the owner through
  for:
  - evidence-2
- id: owner
  call: '0x0dc507caaad59446719f56a9a65623fd9e549414'
  fn: owner()(address)
  is: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
  says: the owner
  for:
  - admin
  - what
- id: ocode
  code: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
  is: empty
  says: the owner's account holds no code
  for:
  - what
- id: onon
  nonce: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
  min: 1
  says: the owner's account has sent transactions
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
- who: r-0x0dc507ca, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the owner or an operator stop counting once that key''s
    account takes real code.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (Erc4337Account.sol:81-92) recovers ECDSA and compares with isOperator/owner(); setOperator guard, owner, code and nonce checks all match; no pause guard."
  claims: "50c661ba5140c201dff42965e470d076c841c47e2b32f640f353779ea29a6d7e"
related: []
---

## What happens

This account accepts a user operation when its signature recovers with ECDSA to the owner or to an address marked as operator. A key whose account takes real code stops counting. The owner reads as an address with no code that has sent transactions.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xdd0cf5f4f98e564bc5a1ee8cc3a5a06eb5332783#code) recovers the signature with ECDSA and compares it with the operator mapping and the owner.
- [setOperator](https://etherscan.io/address/0xdd0cf5f4f98e564bc5a1ee8cc3a5a06eb5332783#code) lets an operator or the owner mark a new operator.

## Reviewer notes

### Mechanism

ecdsa shows the recovery of the signature and the comparison with the operator mapping and owner(). setop and guard show who can add an operator. owner, ocode and onon read the owner and its account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ecdsa covers the whole signature function and shows no ERC-1271 call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
