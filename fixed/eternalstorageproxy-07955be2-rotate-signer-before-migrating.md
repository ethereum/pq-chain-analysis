---
id: eternalstorageproxy-07955be2-rotate-signer-before-migrating
format: 2
title: Validator signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Validator signatures count until that account moves to real code; the validators contract has onlyOwner
  add and remove.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07955be2967b655cf52751fce7ccc8c61ea594e2'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x5f1e78f12025d8d05920134f4a64ddbddaa924be#code
  proxy_of: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  copies: 2
  family: a477fc6b699bdb19825525570badf1ac
  upgradeable: 'yes'
  admin: '0x5493ba4c287d0e7e3ff32d9c29bf1da778e56ead'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: impl
  call: '0x07955be2967b655cf52751fce7ccc8c61ea594e2'
  fn: implementation()(address)
  is: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  says: the address in use runs the code of this implementation
  for:
  - proxy_of
- id: up-owner
  call: '0x07955be2967b655cf52751fce7ccc8c61ea594e2'
  fn: upgradeabilityOwner()(address)
  is: '0x5493ba4c287d0e7e3ff32d9c29bf1da778e56ead'
  says: the upgrade owner of the address in use
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  source: '0x07955be2967b655cf52751fce7ccc8c61ea594e2'
  file: EternalStorageProxy.sol
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: upgradeTo is guarded by onlyUpgradeabilityOwner
  line: 300
  for:
  - upgradeable
- id: exec-hdr
  source: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  file: ForeignAMB.sol
  has: function executeSignatures(bytes _data, bytes _signatures) public {
  says: header of the entry that takes signatures
  line: 1511
  for:
  - notes
- id: exec-fn
  source: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  file: ForeignAMB.sol
  has: _allowMessageExecution(_data, _signatures);
  says: 'the whole entry: signatures are checked first, then the message is unpacked and executed'
  lines:
  - 1511
  - 1525
  for:
  - what
- id: allow-fn
  source: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  file: ForeignAMB.sol
  has: Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);
  says: the pre-execution check reads messageId and calls the signature check with the validators contract
  lines:
  - 1574
  - 1582
  for:
  - notes
- id: msgid-line
  source: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  file: ForeignAMB.sol
  has: require(messageId() == bytes32(0));
  says: the signed entry requires messageId to read zero
  line: 1579
  for:
  - what
- id: exec-msg
  source: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  file: ForeignAMB.sol
  has: require(!relayedMessages(msgId));
  says: the execution step requires the message id not to be relayed yet and marks it relayed
  lines:
  - 1594
  - 1608
  for:
  - notes
- id: sig-hdr
  source: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  file: ForeignAMB.sol
  has: function hasEnoughValidSignatures(
  says: header of the signature check
  line: 107
  for:
  - notes
- id: sig-fn
  source: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  file: ForeignAMB.sol
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the whole signature check recovers each signature with ecrecover and requires the recovered address to be
    a validator
  lines:
  - 107
  - 140
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  file: ForeignAMB.sol
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  line: 135
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5f1e78f12025d8d05920134f4a64ddbddaa924be'
  file: ForeignAMB.sol
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a validator of the validators contract
  line: 136
  for:
  - evidence-1
  - justification
  - what
- id: vc
  call: '0x07955be2967b655cf52751fce7ccc8c61ea594e2'
  fn: validatorContract()(address)
  is: '0x72748535e7fdbf564d0ac4cd18c3ebd96f81e8e6'
  says: the validators contract the address in use asks
  for:
  - notes
- id: req
  call: '0x07955be2967b655cf52751fce7ccc8c61ea594e2'
  fn: requiredSignatures()(uint256)
  is: 2
  says: two signatures are required
  for:
  - what
- id: mid
  call: '0x07955be2967b655cf52751fce7ccc8c61ea594e2'
  fn: messageId()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: messageId reads zero
  for:
  - what
- id: vcount
  call: '0x72748535e7fdbf564d0ac4cd18c3ebd96f81e8e6'
  fn: validatorCount()(uint256)
  is: 6
  says: the validators contract counts six validators
  for:
  - what
- id: vlist
  call: '0x72748535e7fdbf564d0ac4cd18c3ebd96f81e8e6'
  fn: validatorList()(address[])
  is:
  - '0x4ae4c3d31fb9617c9980e1cf5b27b74db21c9721'
  - '0x51e855ebaeab4b9482161b010c685743c6c125f8'
  - '0x9dcad0b17947fc6b17bf21017752cbcf0ca9136d'
  - '0x0190f5c02746a03b14c99c1809bf88c46a77552b'
  - '0xc27903b9f42822a6183eb6b235ea79f5af8f3f7d'
  - '0xb224029743f20b1126cceb29dc15dd30139eb3c1'
  says: the six listed validators
  for:
  - what
- id: vimpl
  call: '0x72748535e7fdbf564d0ac4cd18c3ebd96f81e8e6'
  fn: implementation()(address)
  is: '0x4f386c4dae45a94619aee4852d92780fbd34ed56'
  says: the validators contract runs this implementation
  for:
  - notes
- id: add-hdr
  source: '0x4f386c4dae45a94619aee4852d92780fbd34ed56'
  file: BridgeValidators.sol
  has: function addValidator(address _validator) external onlyOwner {
  says: addValidator is guarded by onlyOwner
  line: 355
  for:
  - justification
  - what
- id: rem-hdr
  source: '0x4f386c4dae45a94619aee4852d92780fbd34ed56'
  file: BridgeValidators.sol
  has: function removeValidator(address _validator) external onlyOwner {
  says: removeValidator is guarded by onlyOwner
  line: 360
  for:
  - justification
  - what
- id: guard
  source: '0x4f386c4dae45a94619aee4852d92780fbd34ed56'
  file: BridgeValidators.sol
  has: require(msg.sender == owner());
  says: the onlyOwner modifier requires the caller to be owner()
  line: 52
  for:
  - justification
  - what
- id: v-owner
  call: '0x72748535e7fdbf564d0ac4cd18c3ebd96f81e8e6'
  fn: owner()(address)
  is: '0x5493ba4c287d0e7e3ff32d9c29bf1da778e56ead'
  says: the owner of the validators contract
  for:
  - notes
- id: owner-code
  code: '0x5493ba4c287d0e7e3ff32d9c29bf1da778e56ead'
  is: contract
  says: the owner account has code
  for:
  - notes
- id: v0-code
  code: '0x4ae4c3d31fb9617c9980e1cf5b27b74db21c9721'
  is: empty
  says: this validator has no code
  for:
  - what
- id: v0-nonce
  nonce: '0x4ae4c3d31fb9617c9980e1cf5b27b74db21c9721'
  is: 0
  says: this validator has sent no transaction
  for:
  - what
- id: v1-code
  code: '0x51e855ebaeab4b9482161b010c685743c6c125f8'
  is: empty
  says: this validator has no code
  for:
  - what
- id: v1-nonce
  nonce: '0x51e855ebaeab4b9482161b010c685743c6c125f8'
  is: 0
  says: this validator has sent no transaction
  for:
  - what
- id: v2-code
  code: '0x9dcad0b17947fc6b17bf21017752cbcf0ca9136d'
  is: empty
  says: this validator has no code
  for:
  - what
- id: v2-nonce
  nonce: '0x9dcad0b17947fc6b17bf21017752cbcf0ca9136d'
  is: 0
  says: this validator has sent no transaction
  for:
  - what
- id: v3-code
  code: '0x0190f5c02746a03b14c99c1809bf88c46a77552b'
  is: empty
  says: this validator has no code
  for:
  - what
- id: v3-nonce
  nonce: '0x0190f5c02746a03b14c99c1809bf88c46a77552b'
  is: 0
  says: this validator has sent no transaction
  for:
  - what
- id: v4-code
  code: '0xc27903b9f42822a6183eb6b235ea79f5af8f3f7d'
  is: empty
  says: this validator has no code
  for:
  - what
- id: v4-nonce
  nonce: '0xc27903b9f42822a6183eb6b235ea79f5af8f3f7d'
  is: 0
  says: this validator has sent no transaction
  for:
  - what
- id: v5-code
  code: '0xb224029743f20b1126cceb29dc15dd30139eb3c1'
  is: empty
  says: this validator has no code
  for:
  - what
- id: v5-nonce
  nonce: '0xb224029743f20b1126cceb29dc15dd30139eb3c1'
  is: 0
  says: this validator has sent no transaction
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
- who: r-0x07955be2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Validator signatures count until that account moves to real code; the validators
    contract has onlyOwner add and remove. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: two signatures (req=2, source lines 107-140), ecrecover then isValidator (135-136), six validators with empty code and nonce 0, messageId zero (mid, line 1579), onlyOwner on add/remove (355, 360, 52). Source lines match. Rule 6: the card states what it reads (messageId zero, signed entry reachable) and leaves per-message guards and the owner contract's reach as stated open questions of a candidate."
  claims: "45a5f18c2f8fb13cfe78c278f133494c5a3d134aacfc2908e1dfeaceac92afa9"
related: []
---

## What happens

Executing a message needs two signatures, each recovered with ecrecover and required to be a validator. The validators contract lists six accounts with no code that have sent no transaction. messageId reads zero; addValidator and removeValidator are guarded by onlyOwner.

## Evidence

- [The signature check](https://etherscan.io/address/0x5f1e78f12025d8d05920134f4a64ddbddaa924be#code) recovers each signature with ecrecover and requires the recovered address to be a validator.

## Reviewer notes

### Mechanism

exec-fn and allow-fn show the signed entry calls the signature check with the validators contract; sig-fn, recover and compare show each recovered address must be a validator. vlist lists six validators, each with empty code and zero nonce (v0-code to v5-nonce). add-hdr, rem-hdr and guard show the onlyOwner guard of the add and remove functions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: sig-fn covers the whole signature check, which recovers with ecrecover and requires the recovered address to be a validator.

### Questions

- How the validators contract's owner (a contract, owner-code) reaches addValidator and removeValidator is not read here.
- Per-message guards in exec-msg depend on the message passed in and are not read for any message.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass's probed caller was the bridge's own address, not the validators contract's owner (a live contract, check v-owner/owner-code) that gates addValidator/removeValidator (checks add-hdr, rem-hdr); properly gated, as this card already documents. Holds.
