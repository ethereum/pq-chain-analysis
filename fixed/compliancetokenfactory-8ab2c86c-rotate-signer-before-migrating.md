---
id: compliancetokenfactory-8ab2c86c-rotate-signer-before-migrating
format: 2
title: Factory signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The stored signer is an account without code and the owner can replace it with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ab2c86c8e7669ef7f510a34235d50c6fdd17eb5'
  name: ComplianceTokenFactory
  code: verified
  code_url: https://etherscan.io/address/0x5efedd99d1547938a99cb70fcbfd87310d96077b#code
  proxy_of: '0x5efedd99d1547938a99cb70fcbfd87310d96077b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xae5574dfaad40917517098c9aa70a42e465716bf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x5efedd99d1547938a99cb70fcbfd87310d96077b'
  file: src/ComplianceTokenFactory.sol
  line: 12
  has: contract ComplianceTokenFactory is OwnableUpgradeable {
  says: the implementation's contract declaration
  for:
  - name
- id: impl-slot
  storage: '0x8ab2c86c8e7669ef7f510a34235d50c6fdd17eb5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005efedd99d1547938a99cb70fcbfd87310d96077b'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: admin-slot
  storage: '0x8ab2c86c8e7669ef7f510a34235d50c6fdd17eb5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ae5574dfaad40917517098c9aa70a42e465716bf'
  says: the EIP-1967 admin slot holds the admin address
  for:
  - admin
  - upgradeable
- id: create
  source: '0x5efedd99d1547938a99cb70fcbfd87310d96077b'
  file: src/ComplianceTokenFactory.sol
  line: 41
  has: function createComplianceToken(
  says: the signed function's header
  for:
  - what
- id: validate-call
  source: '0x5efedd99d1547938a99cb70fcbfd87310d96077b'
  file: src/ComplianceTokenFactory.sol
  lines:
  - 63
  - 66
  has: _validate(requestHash, signature, signer)
  says: the function passes the stored signer to the signature validation
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5efedd99d1547938a99cb70fcbfd87310d96077b'
  file: src/ComplianceTokenFactory.sol
  line: 162
  has: return ecrecover(message, v, r, s) == expectedSigner;
  says: the validation compares the recovered address with the signer argument
  for:
  - evidence-1
  - what
- id: signer
  call: '0x8ab2c86c8e7669ef7f510a34235d50c6fdd17eb5'
  fn: signer()(address)
  is: '0x5663adbeaba1c35419f06d274fe66ed8c63e8578'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x5663adbeaba1c35419f06d274fe66ed8c63e8578'
  is: empty
  says: the signer account holds no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x5663adbeaba1c35419f06d274fe66ed8c63e8578'
  is: 12
  says: the signer account has sent 12 transactions
  for:
  - what
- id: setter
  source: '0x5efedd99d1547938a99cb70fcbfd87310d96077b'
  file: src/ComplianceTokenFactory.sol
  line: 99
  has: function setSigner(address newSigner) external onlyOwner {
  says: setSigner is declared onlyOwner
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8ab2c86c8e7669ef7f510a34235d50c6fdd17eb5'
  fn: owner()(address)
  is: '0xc16a55de09b0999b13e73dd93aeb6c443f1f6f7a'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-code
  code: '0xc16a55de09b0999b13e73dd93aeb6c443f1f6f7a'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: length
  source: '0x5efedd99d1547938a99cb70fcbfd87310d96077b'
  file: src/ComplianceTokenFactory.sol
  line: 154
  has: signature.length == 65
  says: the validation requires a signature length of 65
  for:
  - what
- id: setter-body
  source: '0x5efedd99d1547938a99cb70fcbfd87310d96077b'
  file: src/ComplianceTokenFactory.sol
  line: 100
  has: signer = newSigner;
  says: setSigner assigns the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: signer-decl
  source: '0x5efedd99d1547938a99cb70fcbfd87310d96077b'
  file: src/ComplianceTokenFactory.sol
  line: 24
  has: address public signer;
  says: the stored signer's declaration
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8ab2c86c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is an account without code and the owner can replace it
    with setSigner. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing source/call check (lines 41,63-66,154,162,99-100,24; signer/owner/code/nonce), and the card states its expiry/used-request guards are unread, not run."
  claims: "148ceb63fc24c6e111cf691391c71f3e236d1b76ad19cadb4db7306888536149"
related: []
---

## What happens

createComplianceToken recovers a 65-byte signature with ecrecover and compares the recovered address with the stored signer. The signer reads an address with no code that has sent 12 transactions; the owner can replace it with setSigner.

## Evidence

- [The recovery](https://etherscan.io/address/0x5efedd99d1547938a99cb70fcbfd87310d96077b#code) compares the recovered address with the signer argument.
- [setSigner](https://etherscan.io/address/0x5efedd99d1547938a99cb70fcbfd87310d96077b#code) is declared onlyOwner.

## Reviewer notes

### Mechanism

Checks create and validate-call show createComplianceToken passing the stored signer to _validate; check recover shows the recovered address compared with that signer argument; checks signer, signer-code and signer-nonce read the stored signer; checks setter and owner show setSigner declared onlyOwner and the owner read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The request's expiry time and used-request mapping depend on the caller's arguments and are not read here (see questions).

### Questions

- createComplianceToken requires a caller-chosen expiry time and an unused request hash; neither can be read at the block, so whether a given request would pass is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
