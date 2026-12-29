---
id: eternalstorageproxy-7a677ed8-rotate-signer-before-migrating
format: 2
title: Unset validator contract; recovered signers are checked against it
status: candidate
severity: INFORMATIONAL
justification: The validator contract reads zero; signers are recovered by ecrecover and checked with isValidator
  on it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a677ed8fddbe75d67737aa437c39f0d4d371ee5'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x7a677ed8fddbe75d67737aa437c39f0d4d371ee5#code
  copies: 2
  family: 175b9d859f024d3c9596070f9c018d05
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: vc
  call: '0x7a677ed8fddbe75d67737aa437c39f0d4d371ee5'
  fn: validatorContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the validator contract address reads zero
  for:
  - justification
  - what
- id: isinit
  call: '0x7a677ed8fddbe75d67737aa437c39f0d4d371ee5'
  fn: isInitialized()(bool)
  is: 'false'
  says: isInitialized reads false
  for:
  - what
- id: vcsrc
  source: '0xeee4f8db4410bebd74a76cb711d096c5e66d0473'
  file: XDaiForeignBridge.sol
  line: 119
  has: function validatorContract() public view returns (IBridgeValidators) {
  says: validatorContract returns the stored address as an IBridgeValidators
  for:
  - notes
- id: exec
  source: '0xeee4f8db4410bebd74a76cb711d096c5e66d0473'
  file: XDaiForeignBridge.sol
  line: 934
  has: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
  says: executeSignatures passes validatorContract() to hasEnoughValidSignatures
  for:
  - what
- id: recover
  source: '0xeee4f8db4410bebd74a76cb711d096c5e66d0473'
  file: XDaiForeignBridge.sol
  line: 259
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isval
  source: '0xeee4f8db4410bebd74a76cb711d096c5e66d0473'
  file: XDaiForeignBridge.sol
  line: 260
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must satisfy isValidator on the validator contract
  for:
  - evidence-1
  - justification
  - what
- id: initsrc
  source: '0xeee4f8db4410bebd74a76cb711d096c5e66d0473'
  file: XDaiForeignBridge.sol
  line: 1707
  has: function initialize(
  says: the bridge declares initialize
  for:
  - what
- id: setvc
  source: '0xeee4f8db4410bebd74a76cb711d096c5e66d0473'
  file: XDaiForeignBridge.sol
  line: 1723
  has: addressStorage[VALIDATOR_CONTRACT] = _validatorContract;
  says: initialize writes the validator contract
  for:
  - notes
- id: guard
  source: '0xeee4f8db4410bebd74a76cb711d096c5e66d0473'
  file: XDaiForeignBridge.sol
  line: 387
  has: msg.sender == IUpgradeabilityOwnerStorage(this).upgradeabilityOwner()
  says: onlyRelevantSender, the guard of initialize, compares the caller with the proxy owner
  for:
  - what
- id: owner
  call: '0x7a677ed8fddbe75d67737aa437c39f0d4d371ee5'
  fn: upgradeabilityOwner()(address)
  is: '0x220b42da5bae996deb550d7b3f25a9d3dda09245'
  says: the proxy owner reads this address
  for:
  - what
- id: ownercode
  code: '0x220b42da5bae996deb550d7b3f25a9d3dda09245'
  is: empty
  says: the proxy owner has no code
  for:
  - what
- id: ownernonce
  nonce: '0x220b42da5bae996deb550d7b3f25a9d3dda09245'
  min: 1
  says: the proxy owner has sent transactions
  for:
  - notes
- id: guardself
  source: '0xeee4f8db4410bebd74a76cb711d096c5e66d0473'
  file: XDaiForeignBridge.sol
  lines:
  - 383
  - 390
  has: msg.sender == address(this)
  says: the guard of initialize also passes when the caller is the contract itself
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
- who: Re128BJ7a677ed8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: key-state: no validator or signer is set and the address holds 0, so the card''s ''trusts one
    signing key... refuses it until the key is replaced'' is false; this should be a removal (unset state, nothing
    in use) rather than a notice'
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL (candidate): The validator contract reads zero; signers are recovered by
    ecrecover and checked with isValidator on it.; a refuter disagreed (no validator set, so no key); the reader
    keeps it a dormant card by the lead''s 2026-12-15 ruling: the proxy owner, a code-less account, can initialize
    it.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatorContract() and isInitialized() read zero/false; ecrecover (l.259), isValidator (l.260), executeSignatures (l.934) and onlyRelevantSender (l.383-390) lines match the card."
  claims: "9c408253c878c8348ff5eb5ee6e8a52fbd729b48dd8e2011b85b4e2f6e685057"
related: []
---

## What happens

The validator contract address reads zero and isInitialized reads false. Each signature is recovered with ecrecover and the address asked of that contract's isValidator. initialize's guard passes for the proxy owner, an account with no code, and for the contract itself.

## Evidence

- [hasEnoughValidSignatures](https://etherscan.io/address/0xeee4f8db4410bebd74a76cb711d096c5e66d0473#code) recovers each signer with ecrecover and requires isValidator on the recovered address.

## Reviewer notes

### Mechanism

executeSignatures (check exec) passes validatorContract() (check vcsrc, reads zero in check vc) to hasEnoughValidSignatures, which recovers each signer (check recover) and asks isValidator (check isval). initialize (check initsrc) writes the validator contract (check setvc) after the guard of check guard; the proxy owner reads as in check owner, with no code (ownercode) and a transaction count (ownernonce).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### Questions

- How the validator set of the validator contract is replaced once it is set is not read here: the contract is unset at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: initialize is genuinely open only to the proxy owner (a live, code-less account) or a self-call, exactly as this card already documents; the mechanical pass's probed caller was neither. Holds (dormant: the validator contract is unset).
