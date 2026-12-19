---
id: keyminterv1-cee8e76d-rotate-signer-before-migrating
format: 2
title: Mint signing key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signer is a replaceable stored key, recovered with ECDSA.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcee8e76d7c791a2b03f37e8aac86bb8e7ad04b1b'
  name: KeyMinterV1
  code: verified
  code_url: https://etherscan.io/address/0xe79677b94995f056464ef7db2b3ea006378bbe33#code
  proxy_of: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  copies: 4
  family: 61929a66d7daa0a6c5f0f273fad62e6b
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the service admin with setServiceAdmin before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 17
  has: contract KeyMinterV1 is
  says: the implementation's contract line
  for:
  - name
- id: impl
  storage: '0xcee8e76d7c791a2b03f37e8aac86bb8e7ad04b1b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e79677b94995f056464ef7db2b3ea006378bbe33'
  says: the EIP-1967 implementation slot holds the implementation
  for:
  - proxy_of
- id: mint
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 216
  has: function mintKey(
  says: mintKey header
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 234
  has: if (signer != serviceAdmin) {
  says: mintKey compares the recovered address with serviceAdmin
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 450
  has: (address signer, ) = ECDSAUpgradeable.tryRecover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - justification
  - what
- id: setter
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 175
  has: function setServiceAdmin(
  says: setServiceAdmin header
  for:
  - action
  - justification
  - what
- id: guard
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 177
  has: onlyRole(OPERATOR_ROLE)
  says: setServiceAdmin is guarded by OPERATOR_ROLE
  for:
  - action
  - justification
  - what
- id: body
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 178
  has: serviceAdmin = _serviceAdmin;
  says: it stores the new serviceAdmin
  for:
  - action
  - justification
- id: signer
  call: '0xcee8e76d7c791a2b03f37e8aac86bb8e7ad04b1b'
  fn: serviceAdmin()(address)
  args: []
  is: '0x65562898A57f04656101e8353b171126DEf33042'
  says: the stored signer
  for:
  - what
- id: scode
  code: '0x65562898a57f04656101e8353b171126def33042'
  is: empty
  says: the signer has no code
  for:
  - what
- id: snonce
  nonce: '0x65562898a57f04656101e8353b171126def33042'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: refund
  call: '0xcee8e76d7c791a2b03f37e8aac86bb8e7ad04b1b'
  fn: isRefundEnabled()(bool)
  args: []
  is: false
  says: isRefundEnabled reads false
  for:
  - what
- id: mod
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 126
  has: modifier notDuringRefundPeriod() {
  says: modifier header
  for:
  - what
- id: modbody
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 127
  has: if (isRefundEnabled && msg.value > 0) {
  says: the modifier reverts when refund is enabled and value is sent
  for:
  - what
- id: modused
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 222
  has: notDuringRefundPeriod sendFundToVault
  says: mintKey carries the modifier
  for:
  - what
- id: capline
  source: '0xe79677b94995f056464ef7db2b3ea006378bbe33'
  file: contracts/KeyMinterV1.sol
  line: 263
  has: if (currentTotalContribution > maxTotalContribution) {
  says: mintKey reverts above the total cap
  for:
  - what
- id: cur
  call: '0xcee8e76d7c791a2b03f37e8aac86bb8e7ad04b1b'
  fn: currentTotalContribution()(uint256)
  args: []
  is: 9000000000000000
  says: total contributed reads 9e15
  for:
  - what
- id: cap
  call: '0xcee8e76d7c791a2b03f37e8aac86bb8e7ad04b1b'
  fn: maxTotalContribution()(uint256)
  args: []
  is: 10000000000000000
  says: total cap reads 1e16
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
- who: r-0xcee8e76d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is a replaceable stored key, recovered with ECDSA. (candidate);
    the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintKey (KeyMinterV1.sol:234,450) compares an ECDSA-recovered signer with serviceAdmin, an EOA (no code, nonce 0) replaceable via OPERATOR_ROLE setServiceAdmin (:175-178)."
  claims: "6cf6684d5cbe7b2a09d1796f85922555508f9e483062b1f670f440867fee286f"
related: []
---

## What happens

mintKey recovers a signature with ECDSA and compares it with serviceAdmin. serviceAdmin reads an address with no code and no sent transactions; setServiceAdmin is guarded by OPERATOR_ROLE. isRefundEnabled reads false; total contributed reads 9000000000000000 and the total cap 10000000000000000.

## Evidence

- [mintKey](https://etherscan.io/address/0xe79677b94995f056464ef7db2b3ea006378bbe33#code) compares the recovered address with serviceAdmin.

## Reviewer notes

### Mechanism

mint, cmp and rec show the signature recovered with ECDSA and compared with the stored signer; setter, guard and body show the replacement; signer, scode and snonce read the current signer; refund reads the refund flag. mod, modbody and modused show the refund guard; capline, cur and cap show the total cap and what it is read against.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: refund: the refund flag read.

### Questions

- Per-caller guards of mintKey (the caller's own contribution against its cap, NFT ownership) depend on the caller and were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
