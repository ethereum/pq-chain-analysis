---
id: quotation-00000ddb-rotate-signer-before-migrating
format: 2
title: Quote signature check compares an ECDSA signer with a stored signer
status: candidate
severity: INFORMATIONAL
justification: The signed check recovers its signer with ECDSA and compares it with a stored signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  name: Quotation
  code: verified
  code_url: https://etherscan.io/address/0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884#code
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
- id: name
  source: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  file: Quotation.sol
  line: 6240
  has: contract Quotation is Iupgradable {
  says: the contract is declared as Quotation
  for:
  - name
- id: header
  source: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  file: Quotation.sol
  line: 6437
  has: function isValidSignature(bytes32 hash, uint8 v, bytes32 r, bytes32 s) public view returns(bool) {
  says: the signed function isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  file: Quotation.sol
  line: 6440
  has: address a = ecrecover(prefixedHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  file: Quotation.sol
  line: 6441
  has: return (a == qd.getAuthQuoteEngine());
  says: the recovered address is compared with the data contract's getAuthQuoteEngine
  for:
  - evidence-1
  - justification
  - what
- id: whole
  source: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  file: Quotation.sol
  lines:
  - 6437
  - 6442
  has: return (a == qd.getAuthQuoteEngine());
  says: the whole function body is the prefix hash, the recovery and the comparison
  for:
  - notes
- id: verify-sign
  source: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  file: Quotation.sol
  line: 6397
  has: return isValidSignature(hash, _v, _r, _s);
  says: verifySign passes its signature to isValidSignature
  for:
  - notes
- id: getter-header
  source: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  file: Quotation.sol
  line: 411
  has: function getAuthQuoteEngine() external view returns(address _add) {
  says: getAuthQuoteEngine is declared in the data contract text
  for:
  - evidence-2
  - what
- id: getter-body
  source: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  file: Quotation.sol
  line: 412
  has: _add = authQuoteEngine;
  says: it returns the stored authQuoteEngine
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: ms
  call: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  fn: ms()(address)
  is: '0x01bfd82675dbcc7762c84019ca518e701c0cd07e'
  says: the master this contract reads
  for:
  - notes
- id: signer
  call: '0x1776651f58a17a50098d31ba3c3cd259c1903f7a'
  fn: getAuthQuoteEngine()(address)
  is: '0x176c27973e0229501d049de626d50918dda24656'
  says: the quote signer the data contract returns
  for:
  - what
- id: signer-code
  code: '0x176c27973e0229501d049de626d50918dda24656'
  is: empty
  says: the quote signer has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x176c27973e0229501d049de626d50918dda24656'
  min: 1
  says: the quote signer has sent transactions
  for:
  - what
- id: diff-real
  call: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  fn: isValidSignature(bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '28'
  - '0xb6e7b0f906fff1481d06f9e12547043c971c3eacd30cc3e9ced64c207c85d4ab'
  - '0x54f7a32213bab1a50ec0a7da673cc9622fefdd753b12173ff9e4af1c55c405a8'
  is: false
  says: a signature by a throwaway key is refused
  for:
  - what
- id: diff-stub
  call: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  fn: isValidSignature(bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '28'
  - '0xb6e7b0f906fff1481d06f9e12547043c971c3eacd30cc3e9ced64c207c85d4ab'
  - '0x54f7a32213bab1a50ec0a7da673cc9622fefdd753b12173ff9e4af1c55c405a8'
  override:
    '0x1776651f58a17a50098d31ba3c3cd259c1903f7a':
      code: '0x73ea00bd6fb31c87059ac0f06bfe5ca2f336e1805960005260206000f3'
  is: true
  says: the same call is accepted when the data contract's address answers with the throwaway key's address
  for:
  - what
- id: active
  call: '0x01bfd82675dbcc7762c84019ca518e701c0cd07e'
  fn: contractsActive(address)(bool)
  args:
  - '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  is: false
  says: the master's contractsActive reads false for this address
  for:
  - what
- id: ts-header
  source: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  file: Quotation.sol
  line: 280
  has: function setTimestampRepeated(uint _timestamp) external onlyInternal {
  says: setTimestampRepeated on the data contract is declared with the onlyInternal modifier
  for:
  - what
- id: ts-reverts
  call: '0x1776651f58a17a50098d31ba3c3cd259c1903f7a'
  fn: setTimestampRepeated(uint256)
  args:
  - '1'
  from: '0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884'
  reverts: true
  says: a call from this address to setTimestampRepeated on the data contract reverts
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
- who: r-0x00000ddb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: the card says nothing on who can replace the signer or re-activate the contract; it already leaves
    action empty, so this restates a limit it has'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed check recovers its signer with ECDSA and compares it with a stored
    signer. (candidate); the refuter was agree, with these remarks the reader accepted as wording or stated limits:
    the card says nothing on who can replace the signer or re-activate the contract; it already leaves action empty,
    so this restates a limit it has.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 6437-6441 for recovery and comparison, getter-body for the stored signer, signer/code/nonce reads, active and ts-reverts reads; diff-real/diff-stub show the data contract is the one at 0x1776.... Rule 6: card is a candidate and states plainly that who can replace the signer and whether entry paths complete were not read."
  claims: "23b15b6c8f52cce4e9ef2571cb3e937047110f7e2de3cff6186e677135b260f7"
related: []
---

## What happens

isValidSignature recovers a signer with ECDSA and compares it with the data contract's quote signer. That quote signer is an account with no code that has sent transactions. contractsActive reads false for this address, and a call from it to setTimestampRepeated on the data contract reverts.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884#code) recovers the signer with ECDSA and compares the address with the one the data contract returns.
- [getAuthQuoteEngine](https://etherscan.io/address/0x00000ddbc92c9501c6b48fc9a9e0ef8a97ca1884#code) is the function that returns the quote signer.

## Reviewer notes

### Mechanism

Check header is the signed function, ecdsa recovers and compare tests the recovered address against what the data contract returns (getter-body); diff-real and diff-stub change only the code at the data contract's address, so the comparison target is what that contract returns. signer, signer-code and signer-nonce read the current signer. Check verify-sign shows verifySign passes its signature to isValidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271 shows the final ERC-1271 selector is not in the runtime code; whole shows the function body is the prefix hash, the recovery and the comparison.

### Questions

- Who can replace the signer is not read: changeAuthQuoteEngine's guard was not checked here.
- Who can replace the quote signer was not read: no setter or its guard is checked here.
- Whether the entry functions that call verifySign can complete was not read: the cap and the caller guards on the data contract were not read through this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
