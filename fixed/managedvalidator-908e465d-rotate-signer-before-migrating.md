---
id: managedvalidator-908e465d-rotate-signer-before-migrating
format: 2
title: Validators installed here must be replaced before taking real code
status: candidate
severity: INFORMATIONAL
justification: Dormant with no validators; once a set is installed, a new set can replace a key before it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  name: ManagedValidator
  code: verified
  code_url: https://etherscan.io/address/0x908e465d2b084ab7d746298acc3588f9f9feac15#code
  copies: 2
  family: d9daf09641a3cf68cfe2d4bc8ae8853c
  upgradeable: 'no'
  admin: '0xff92fcd841206f074e94fe550fdfbdcc1428063e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new set with updateValidators before any validator installed here moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 158
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered with ECDSA and compared with the named validator
  for:
  - evidence-1
  - what
- id: recover
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which forwards all gas
  for:
  - notes
- id: zero
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 61
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns nothing reverts the call
  for:
  - what
- id: member
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 107
  has: 'require(isValidator(signers[i]), "Validator: signer is not validator");'
  says: each named signer must be in the stored validator set
  for:
  - notes
- id: quorum
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 152
  has: return (total - (total - 1) / 3);
  says: the matches needed are total less a third of total minus one
  for:
  - what
- id: required0
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 104
  has: if (_requiredSignature == 0) return false;
  says: with no stored validators the check returns false before any recovery
  for:
  - evidence-1
  - what
- id: count
  call: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  fn: getValidatorCount()(uint256)
  is: 0
  says: no validators are stored at the block
  for:
  - evidence-1
  - justification
  - what
- id: novalid
  call: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  fn: isValidSignatures(bytes32,bytes[],address[])(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - - '0x0000000000000000000000000000000000000001'
  is: false
  says: a signature check returns false at the block
  for:
  - evidence-1
  - justification
  - what
- id: hist
  call: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  fn: isValidSignaturesWithHistoricalValidators(bytes32,bytes[],address[],address[],uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - []
  - []
  - []
  - 0
  reverts_with: 'Validator: Invalid historical validators'
  says: the historical-set check reverts at the block for an empty set
  for:
  - what
- id: serial
  call: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  fn: previousUpdateSerial()(uint256)
  is: 0
  says: no validator update has been applied here at the block
  for:
  - notes
- id: open
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 34
  - 41
  has: function updateValidators(
  says: updateValidators is public and has no caller check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: skip
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 59
  has: if (blockchainRid != _directoryBlockchainRid() || validators.length > 0) {
  says: signatures are checked unless this is the directory chain's own first update
  for:
  - what
- id: updsig
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 60
  has: 'if (!_validateUpdateSignatures(blockRid, signatures, signers)) revert("Update validators: block signature
    is invalid");'
  says: an update reverts unless its block signatures are accepted
  for:
  - action
  - evidence-2
  - justification
  - what
- id: install
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 66
  has: _updateValidators(validatorUpdate.validators);
  says: updateValidators then installs the set the update carries
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dirsig
  source: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  file: contracts/validatorupdate/ManagedValidator.sol
  line: 27
  has: return directoryChainValidator.isValidSignatures(hash, signatures, signers);
  says: an update's signatures are checked by the directory validator contract
  for:
  - action
  - evidence-2
  - what
- id: dir
  call: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  fn: directoryChainValidator()(address)
  is: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  says: the directory validator contract at the block is 0xc755…3d00
  for:
  - evidence-2
  - what
- id: ridours
  call: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  fn: blockchainRid()(bytes32)
  is: '0x8035ebf322d0057b00e1d596431a78d535db45035faf2045b76942034c0fc507'
  says: this contract's blockchain RID is set at the block
  for:
  - what
- id: dirrid
  call: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  fn: blockchainRid()(bytes32)
  is: '0x7e5be539ef62e48dda7035867e67734a70833a69d2f162c457282c319aa58ae4'
  says: the directory's RID differs from this one, so signatures are checked
  for:
  - what
- id: dirname
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/DirectoryChainValidator.sol
  line: 6
  has: contract DirectoryChainValidator is BaseManagedValidator {
  says: the directory validator's verified source is DirectoryChainValidator
  for:
  - evidence-2
- id: dirown
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/DirectoryChainValidator.sol
  line: 13
  has: return _isValidSignatures(hash, signatures, signers);
  says: the directory validator accepts signatures of its own stored set
  for:
  - evidence-2
  - what
- id: dircount
  call: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  fn: getValidatorCount()(uint256)
  is: 12
  says: the directory validator stores 12 validators at the block
  for:
  - what
- id: dirserial
  call: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  fn: previousUpdateSerial()(uint256)
  is: 297
  says: the directory validator has applied updates, up to serial 297
  for:
  - notes
- id: owner
  call: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  fn: owner()(address)
  is: '0xff92fcd841206f074e94fe550fdfbdcc1428063e'
  says: the owner at the block is 0xff92…063e
  for:
  - notes
- id: ridonce
  call: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  fn: setBlockchainRid(bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xff92fcd841206f074e94fe550fdfbdcc1428063e'
  reverts_with: Blockchain RID is already set
  says: 'the owner''s setBlockchainRid reverts at the block: the RID is already set'
  for:
  - notes
- id: no1271
  bytecode: '0x908e465d2b084ab7d746298acc3588f9f9feac15'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in this contract's runtime code
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - what
- id: dirquorum
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 105
  has: return (total - (total - 1) / 3);
  says: 'the directory validator needs total less a third of total minus one: 9 of 12'
  for:
  - what
- id: m-dirreq
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 89
  has: uint _requiredSignature = _calculateBFTRequiredNum(getValidatorCount());
  says: the directory's quorum is computed from its stored count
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
- who: r-908e465d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: dormant (no validators stored), anyone can install a set signed by 9 of the directory''s
    12 keys (quorum now backed by the source line that counts them); the owner has no other way in. PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dormant path settled: getValidatorCount 0 and isValidSignatures false at the block (line 104); updateValidators lines 34-68 installs a set once directory 0xc755 (9 of 12) accepts"
  claims: "b279fd7ca282f3727b1ad7f958acd92a85b3d9ae7863bb84587004f28619974b"
related: []
---

## What happens

It checks validators' ECDSA signatures but stores no validators, so every check fails: it is dormant. updateValidators, open to anyone, installs a set once 9 of the 12 directory validator keys sign the update. A validator that then takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [isValidSignatures](https://etherscan.io/address/0x908e465d2b084ab7d746298acc3588f9f9feac15#code) recovers each signature with ECDSA and returns false while no validator is stored.
- [updateValidators](https://etherscan.io/address/0x908e465d2b084ab7d746298acc3588f9f9feac15#code) installs a set from an update whose signatures the [directory validator](https://etherscan.io/address/0xc755927508b7ac3f7b31c9ed396f3be91c723d00#code) accepts.

## Reviewer notes

### Mechanism

isValidSignatures (BaseManagedValidator.sol lines 96-115) needs total - (total-1)/3 matches of the stored set (line 152) and returns false when that is zero (line 104), before any recovery; at the block the set is empty, so it returns false. With a set, each named signer must be stored (line 107) and its signature is recovered with ECDSA over the eth-signed and the plain hash (line 158); ECDSA.sol line 61 reverts on an empty recovery. isValidSignaturesWithHistoricalValidators reverts at the block. updateValidators (lines 34-68, any caller) installs the update's set (line 66) once directoryChainValidator 0xc755…3d00 accepts its block signatures (lines 59-60; ManagedValidator.sol line 27). The skip at line 59 does not apply: this RID differs from the directory's. The directory validator counts ECDSA signatures of its 12 stored keys and has applied updates before (serial 297).

### Checks

- Readers: none. No contract's storage or code holds this address (every storage change and all code created on mainnet from its creation to block 26,500,000, searched for its address), and in the call record only its owner has called it (skylenet on #6782). Nobody's money waits on it.
- Its set comes from the directory validator's keys, which are not its own: another key set replaces a migrated one.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: line 158 only compares ecrecover results, and 1626ba7e is absent from the runtime code.
- Ruled out: an owner path to the set: setBlockchainRid, called by the owner 0xff92…063e, reverts because the RID is set.
- Ruled out: an update already applied here: previousUpdateSerial is 0 at the block.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover (ECDSA.sol line 60).
- Ruled out: the directory validator 0xc755…3d00 runs its own ECDSA check over its own keys; its notice is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: only the directory validators' signatures install a set; the rating waits on a search for its readers.
- 2026-12-31: question closed: no reader; back to fixed/ (#6053 step 2, #6858; skylenet’s reading on #6782, searched again here).
