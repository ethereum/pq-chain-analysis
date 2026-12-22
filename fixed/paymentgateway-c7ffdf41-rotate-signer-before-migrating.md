---
id: paymentgateway-c7ffdf41-rotate-signer-before-migrating
format: 2
title: Withdrawal validator key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from the stored validator key stop counting if its account takes real code; the owner
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7ffdf4185a7924732a647b4296b37a05acf9a5b'
  name: PaymentGateway
  code: verified
  code_url: https://etherscan.io/address/0xc7ffdf4185a7924732a647b4296b37a05acf9a5b#code
  copies: 1
  admin: '0x43352a79e06074cee76526854152949d188e3f77'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the validator key with updateValidators before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xc7ffdf4185a7924732a647b4296b37a05acf9a5b'
  file: contracts/contractsv0.8/PaymentGateway.sol
  line: 14
  has: contract PaymentGateway is Ownable, Pausable {
  says: the contract is named PaymentGateway
  for:
  - name
- id: ecdsa
  source: '0xc7ffdf4185a7924732a647b4296b37a05acf9a5b'
  file: contracts/contractsv0.8/PaymentGateway.sol
  lines:
  - 36
  - 41
  has: address _validator = _hash.recover(_signature);
  says: the signature is recovered with ECDSA and the result must be in the validator set
  for:
  - evidence-1
  - justification
  - what
- id: wfn
  source: '0xc7ffdf4185a7924732a647b4296b37a05acf9a5b'
  file: contracts/contractsv0.8/PaymentGateway.sol
  line: 120
  has: function withdraw(
  says: withdraw runs the signer check
  for:
  - what
- id: setter
  source: '0xc7ffdf4185a7924732a647b4296b37a05acf9a5b'
  file: contracts/contractsv0.8/PaymentGateway.sol
  line: 162
  has: function updateValidators(address[] memory _validators, bool _action) external onlyOwner {
  says: the owner can add or remove validators
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc7ffdf4185a7924732a647b4296b37a05acf9a5b'
  fn: owner()(address)
  is: '0x43352a79e06074cee76526854152949d188e3f77'
  says: the owner address
  for:
  - action
  - justification
- id: ownercode
  code: '0x43352a79e06074cee76526854152949d188e3f77'
  is: empty
  says: the owner's account holds no code
  for:
  - action
  - justification
- id: paused
  call: '0xc7ffdf4185a7924732a647b4296b37a05acf9a5b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: validators
  call: '0xc7ffdf4185a7924732a647b4296b37a05acf9a5b'
  fn: validator()(address[])
  is:
  - '0x3afff8e83857e0de9a588cc3f7d04d8602d3f017'
  says: the validator set holds this one key
  for:
  - what
- id: vcode
  code: '0x3afff8e83857e0de9a588cc3f7d04d8602d3f017'
  is: empty
  says: the key's account holds no code
  for:
  - what
- id: vnonce
  nonce: '0x3afff8e83857e0de9a588cc3f7d04d8602d3f017'
  is: 0
  says: the key's account has sent no transaction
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
- who: r-0xc7ffdf41, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored validator key stop counting if its account takes
    real code; the owner can replace it. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim is backed: checkSigner recovers via ECDSA against validators (36-41), withdraw calls it (120), updateValidators is onlyOwner (162), owner/ownercode/paused/validators/vcode/vnonce all read"
  claims: "d9bb3951838f5ab46e735a488d7c549cf3c8ac04958f6c8cd5332db3f5ea54b3"
related: []
---

## What happens

withdraw recovers the signature with ECDSA and requires the result to be in the validator set. paused() reads false. The set holds one key; its account holds no code and has sent no transaction.

## Evidence

- [The signer check](https://etherscan.io/address/0xc7ffdf4185a7924732a647b4296b37a05acf9a5b#code) recovers the signature with ECDSA and requires the result in the validator set.
- [updateValidators](https://etherscan.io/address/0xc7ffdf4185a7924732a647b4296b37a05acf9a5b#code) lets the owner add or remove validators.

## Reviewer notes

### Mechanism

ecdsa: the signature is recovered with ECDSA and the result must be in the validator set. setter: updateValidators is onlyOwner; owner reads an address (owner) whose account holds no code (ownercode). validators, vcode, vnonce: the set read at the block and the key's account state. paused: not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: ecdsa shows the recovered address is looked up in the validator set (lines 36-41).

### Questions

- Whether the refund contract at 0xa4ceaead5b22984c7c2d5dcc6aa8899a8cf1d34 allows withdraw to pay out is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
