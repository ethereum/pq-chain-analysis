---
id: dynamicerc20feehandlerevm-5573ae97-rotate-signer-before-migrating
format: 2
title: Fee handler oracle key must not move to real code once set
status: candidate
severity: INFORMATIONAL
justification: The oracle address reads zero; once an admin sets one, its signatures are recovered with ECDSA.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5573ae978a10b724705624c620e6a7977935c721'
  name: DynamicERC20FeeHandlerEVM
  code: verified
  code_url: https://etherscan.io/address/0x5573ae978a10b724705624c620e6a7977935c721#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: oracle
  call: '0x5573ae978a10b724705624c620e6a7977935c721'
  fn: _oracleAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored oracle address reads the zero address
  for:
  - justification
  - what
- id: setter
  source: '0x5573ae978a10b724705624c620e6a7977935c721'
  file: contracts/handlers/fee/DynamicFeeHandler.sol
  line: 105
  has: function setFeeOracle(address oracleAddress) external onlyAdmin {
  says: setFeeOracle carries the onlyAdmin modifier
  for:
  - justification
  - what
- id: guard
  source: '0x5573ae978a10b724705624c620e6a7977935c721'
  file: contracts/handlers/fee/DynamicFeeHandler.sol
  line: 61
  has: require(hasRole(DEFAULT_ADMIN_ROLE, msg.sender)
  says: onlyAdmin requires the default admin role
  for:
  - justification
  - what
- id: verify
  source: '0x5573ae978a10b724705624c620e6a7977935c721'
  file: contracts/handlers/fee/DynamicFeeHandler.sol
  lines:
  - 177
  - 180
  has: ECDSA.recover(message, signature)
  says: verifySig recovers with ECDSA and compares with the signer address passed in
  for:
  - evidence-1
  - justification
  - what
- id: use
  source: '0x5573ae978a10b724705624c620e6a7977935c721'
  file: contracts/handlers/fee/DynamicERC20FeeHandlerEVM.sol
  line: 84
  has: verifySig(messageHash, feeDataDecoded.sig, _oracleAddress);
  says: the fee quote signature is checked against the stored oracle address
  for:
  - evidence-1
  - justification
  - what
- id: name
  source: '0x5573ae978a10b724705624c620e6a7977935c721'
  file: contracts/handlers/fee/DynamicERC20FeeHandlerEVM.sol
  line: 12
  has: contract DynamicERC20FeeHandlerEVM is DynamicFeeHandler
  says: the contract's declaration line
  for:
  - name
- id: grant
  logs: '0x5573ae978a10b724705624c620e6a7977935c721'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 17471033
  to: 17471033
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  has: de79695d5ceff7c324552b3ecbe6165f77fcdf53
  says: the admin role was granted to this account in that block
  for:
  - notes
- id: hasrole
  call: '0x5573ae978a10b724705624c620e6a7977935c721'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xde79695d5ceff7c324552b3ecbe6165f77fcdf53'
  is: true
  says: that account holds the admin role at the block
  for:
  - what
- id: admin-code
  code: '0xde79695d5ceff7c324552b3ecbe6165f77fcdf53'
  is: contract
  says: that account has real code at the block
  for:
  - notes
- id: admin-nonce
  nonce: '0xde79695d5ceff7c324552b3ecbe6165f77fcdf53'
  is: 1
  says: that account has sent one transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5573ae97, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The oracle address reads zero; once an admin sets one, its signatures are
    recovered with ECDSA. (candidate); the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (DynamicFeeHandler.sol:177-179) ECDSA-recovers and compares; _oracleAddress reads zero, setFeeOracle is onlyAdmin (105, 61); the zero oracle states the path is dormant."
  claims: "ba4966771bf087bbbc049d50dd574e46506bb8498e0c2f7cf730f33aaaef0519"
related: []
---

## What happens

Fee quotes are checked by recovering the signature with ECDSA and comparing it with a stored oracle address. That address reads the zero address. An admin-role holder can set it.

## Evidence

- [verifySig](https://etherscan.io/address/0x5573ae978a10b724705624c620e6a7977935c721#code) recovers with ECDSA and compares the result with the signer address passed in.

## Reviewer notes

### Mechanism

use passes the stored oracle address to verifySig; verify recovers and compares. setter is guarded by guard. grant, hasrole, admin-code and admin-nonce read the admin-role holder. oracle reads zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Who can act for the admin-role holder, whose account has code (admin-code), is not read: see Questions.

### Questions

- The admin-role holder (checks grant, hasrole) is an account with code (admin-code); how it reaches setFeeOracle is not read, and whether the contract is in use as a fee handler is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
