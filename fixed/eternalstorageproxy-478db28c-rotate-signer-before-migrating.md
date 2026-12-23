---
id: eternalstorageproxy-478db28c-rotate-signer-before-migrating
format: 2
title: Validators must rotate their keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the validator's account has no code; the validator contract's owner can add and remove
  validators.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x478db28ca423aaf5d94dafe45bde161acc6e346c'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7#code
  proxy_of: '0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7'
  copies: 4
  family: 416ea206756e5a69c9f579c8f1799c07
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new validator with addValidator, then remove the old one with removeValidator, before the old validator's
  account takes real code.
evidence_level: source
checks:
- id: impl
  call: '0x478db28ca423aaf5d94dafe45bde161acc6e346c'
  fn: implementation()(address)
  is: '0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7'
  says: the proxy's implementation reads this address
  for:
  - proxy_of
- id: sub
  source: '0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7'
  file: ForeignBridge.sol
  lines:
  - 425
  - 456
  has: function submitSignature(bytes signature, bytes message) external onlyValidator {
  says: 'the whole submitSignature function: it is limited to validators and checks the signature as the lines read'
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7'
  file: ForeignBridge.sol
  line: 428
  has: require(msg.sender == Message.recoverAddressFromSignedMessage(signature, message));
  says: submitSignature requires the caller to equal the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7'
  file: ForeignBridge.sol
  lines:
  - 126
  - 138
  has: return ecrecover(hashMessage(message), uint8(v), r, s);
  says: the whole recovery function recovers the address with ecrecover
  for:
  - justification
  - what
- id: onlyval
  source: '0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7'
  file: ForeignBridge.sol
  lines:
  - 244
  - 247
  has: require(validatorContract().isValidator(msg.sender));
  says: the onlyValidator modifier asks the validator contract about the caller
  for:
  - what
- id: vc
  call: '0x478db28ca423aaf5d94dafe45bde161acc6e346c'
  fn: validatorContract()(address)
  is: '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b'
  says: the validator contract this address asks
  for:
  - notes
- id: count
  call: '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b'
  fn: validatorCount()(uint256)
  is: '1'
  says: the validator count reads 1
  for:
  - action
  - justification
  - what
- id: isval
  call: '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b'
  fn: isValidator(address)(bool)
  args:
  - '0x0066824e1c6aa442d9d519a3da002e5555a51f2c'
  is: 'true'
  says: the address read from the add log is a validator at the block
  for:
  - what
- id: added
  logs: '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b'
  topic: '0xe366c1c0452ed8eec96861e9e54141ebff23c9ec89fe27b996b45f5ec3884987'
  from: 6572154
  to: 6572154
  has: 0000000000000000000000000066824e1c6aa442d9d519a3da002e5555a51f2c
  says: a ValidatorAdded log at block 6,572,154 carries this validator address
  for:
  - what
- id: vcode
  code: '0x0066824e1c6aa442d9d519a3da002e5555a51f2c'
  is: empty
  says: the validator's account has no code
  for:
  - justification
  - what
- id: vnonce
  nonce: '0x0066824e1c6aa442d9d519a3da002e5555a51f2c'
  min: 1
  says: the validator's account has sent transactions
  for:
  - notes
- id: vimpl
  call: '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b'
  fn: implementation()(address)
  is: '0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b'
  says: the validator contract's implementation reads this address
  for:
  - notes
- id: add
  source: '0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b'
  file: BridgeValidators.sol
  line: 153
  has: function addValidator(address _validator) external onlyOwner {
  says: addValidator carries the onlyOwner modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b'
  file: BridgeValidators.sol
  line: 161
  has: function removeValidator(address _validator) external onlyOwner {
  says: removeValidator carries the onlyOwner modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removereq
  source: '0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b'
  file: BridgeValidators.sol
  line: 162
  has: require(validatorCount() > requiredSignatures());
  says: removeValidator requires the count to exceed the required signatures
  for:
  - action
- id: req
  call: '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: the required signatures read 1
  for:
  - action
- id: guard
  source: '0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b'
  file: BridgeValidators.sol
  lines:
  - 93
  - 96
  has: require(msg.sender == owner());
  says: the onlyOwner modifier compares the caller with owner()
  for:
  - action
  - evidence-2
- id: owner
  call: '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b'
  fn: owner()(address)
  is: '0x0088d1abbbb7c107c33bd35150fb1e242ae2d06b'
  says: the validator contract's owner reads this address
  for:
  - action
  - what
- id: ocode
  code: '0x0088d1abbbb7c107c33bd35150fb1e242ae2d06b'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: onon
  nonce: '0x0088d1abbbb7c107c33bd35150fb1e242ae2d06b'
  min: 1
  says: the owner's account has sent transactions
  for:
  - notes
- id: diffa
  call: '0x478db28ca423aaf5d94dafe45bde161acc6e346c'
  data: '0x630cea8e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417f86aa9e68b71d015aff6e1ac8d426b9beb66f4fa9712ea1e2728625170eac1b0e46ff6a2865d3ac8c58900e65a862747cf5bb4432f8b50e69cce91077c6fedd1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000741111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000522222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb2cbb1bd832ac676877f9640abcefb9ebf6d40d2'
  override:
    '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b':
      stateDiff:
        '0xb4081c7432e738a461d19deadaa84b3fc8182934a8826d7be6e6961f236c87f7': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: false
  says: with an override that makes a throwaway address a validator on the validator contract, its own valid signature
    is accepted
  for:
  - notes
- id: diffb1
  call: '0x478db28ca423aaf5d94dafe45bde161acc6e346c'
  data: '0x630cea8e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000415613377de39e1e3203be7635cc666351513c7b006be704462f4c2a726fbdcc01667a4da8a12d6861bbdd9242f2830467cf20429e34e5858039ee230e999888e31c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000741111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000522222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb2cbb1bd832ac676877f9640abcefb9ebf6d40d2'
  override:
    '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b':
      stateDiff:
        '0xb4081c7432e738a461d19deadaa84b3fc8182934a8826d7be6e6961f236c87f7': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call with another key's signature reverts
  for:
  - notes
- id: diffb2
  call: '0x478db28ca423aaf5d94dafe45bde161acc6e346c'
  data: '0x630cea8e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000415613377de39e1e3203be7635cc666351513c7b006be704462f4c2a726fbdcc01667a4da8a12d6861bbdd9242f2830467cf20429e34e5858039ee230e999888e31c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000741111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000522222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb2cbb1bd832ac676877f9640abcefb9ebf6d40d2'
  override:
    '0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b':
      stateDiff:
        '0xb4081c7432e738a461d19deadaa84b3fc8182934a8826d7be6e6961f236c87f7': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xb2cbb1bd832ac676877f9640abcefb9ebf6d40d2':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same wrong-signature call with code at the caller that answers the ERC-1271 magic value still reverts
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
- who: r-0x478db28c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: title: plural ''Validators'' while the count reads 1 (wording only)'
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works while the validator''s account has no code; the validator contract''s
    owner can add and remove validators.; the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: title: plural ''Validators'' while the count reads 1 (wording only).'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ForeignBridge.sol:425-428 limits submitSignature to validators and requires msg.sender == ecrecover signer; count 1, validator has no code, addValidator/removeValidator onlyOwner (BridgeValidators.sol:153,161)."
  claims: "37f201ff0f7b914a2aad846fe0466c00f1e89c91045af9811e652c269a630318"
related: []
---

## What happens

submitSignature requires the caller to be a validator and to equal the address recovered from the signature with ecrecover. The validator contract's count reads 1; that validator's account has no code. Its owner can add and remove validators.

## Evidence

- [submitSignature](https://etherscan.io/address/0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7#code) requires the caller to equal the address recovered from the signature.
- [addValidator and removeValidator](https://etherscan.io/address/0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b#code) carry the onlyOwner modifier of the validator contract.

## Reviewer notes

### Mechanism

sub, cmp, recover: submitSignature compares the address ecrecover returns with the caller; onlyval asks the validator contract (vc) whether the caller is a validator (isval, count, added, vcode, vnonce). The set changes through add and remove, guarded by guard and owner (ocode, onon); removereq and req show a removal needs the count above the required signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271: diffa, diffb1 and diffb2 run on the validator contract with an override on its storage (another address) and show a wrong signature reverts with or without code at the caller that answers the magic value; sub and recover show the whole recovery path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
