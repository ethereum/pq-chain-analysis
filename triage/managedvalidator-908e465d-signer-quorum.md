---
id: managedvalidator-908e465d-signer-quorum
format: 2
title: "Validator list takes any set that seven of nine forgeable keys sign"
status: candidate
severity: MEDIUM
justification: "Seven forged keys install any validator set; the contracts that ask can turn to another checker."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  name: "ManagedValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x908e465d2b084ab7d746298acc3588f9f9feac15#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xff92fcd841206f074e94fe550fdfbdcc1428063e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the contracts that ask this one to a checker of post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  file: "contracts/validatorupdate/BaseManagedValidator.sol"
  line: 158
  has: "return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);"
  says: "each signature is recovered with ECDSA and compared with the named validator"
  for: [evidence-1, what, justification, action]
- id: "zero"
  source: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  file: "contracts/utils/cryptography/ECDSA.sol"
  line: 61
  has: "require(signer != address(0), \"ECDSA: invalid signature\");"
  says: "a recovery that returns nothing reverts the call"
  for: [what, justification, action]
- id: "quorum"
  source: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  file: "contracts/validatorupdate/BaseManagedValidator.sol"
  line: 152
  has: "return (total - (total - 1) / 3);"
  says: "the matches needed are total less a third of total minus one"
  for: [what]
- id: "required0"
  source: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  file: "contracts/validatorupdate/BaseManagedValidator.sol"
  line: 104
  has: "if (_requiredSignature == 0) return false;"
  says: "with no stored validators the check returns false before any recovery"
  for: [evidence-1, what]
- id: "count"
  call: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  fn: "getValidatorCount()(uint256)"
  is: 0
  says: "no validators are stored at the block"
  for: [evidence-1, what]
- id: "novalid"
  call: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  fn: "isValidSignatures(bytes32,bytes[],address[])(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001", ["0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b"], ["0x0000000000000000000000000000000000000001"]]
  is: false
  says: "a signature check returns false at the block"
  for: [evidence-1, what]
- id: "hist"
  call: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  fn: "isValidSignaturesWithHistoricalValidators(bytes32,bytes[],address[],address[],uint256)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001", [], [], [], 0]
  reverts_with: "Validator: Invalid historical validators"
  says: "the historical-set check reverts at the block for an empty set"
  for: [what]
- id: "open"
  source: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  file: "contracts/validatorupdate/BaseManagedValidator.sol"
  lines: [34, 41]
  has: "function updateValidators("
  says: "updateValidators is public and has no caller check"
  for: [evidence-2, what, justification]
- id: "skip"
  source: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  file: "contracts/validatorupdate/BaseManagedValidator.sol"
  line: 59
  has: "if (blockchainRid != _directoryBlockchainRid() || validators.length > 0) {"
  says: "signatures are checked unless this is the directory chain's own first update"
  for: [what]
- id: "updsig"
  source: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  file: "contracts/validatorupdate/BaseManagedValidator.sol"
  line: 60
  has: "if (!_validateUpdateSignatures(blockRid, signatures, signers)) revert(\"Update validators: block signature is invalid\");"
  says: "an update reverts unless its block signatures are accepted"
  for: [evidence-2, what, justification]
- id: "install"
  source: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  file: "contracts/validatorupdate/BaseManagedValidator.sol"
  line: 66
  has: "_updateValidators(validatorUpdate.validators);"
  says: "updateValidators then installs the set the update carries"
  for: [evidence-2, what, justification]
- id: "dirsig"
  source: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  file: "contracts/validatorupdate/ManagedValidator.sol"
  line: 27
  has: "return directoryChainValidator.isValidSignatures(hash, signatures, signers);"
  says: "an update's signatures are checked by the directory validator contract"
  for: [evidence-2, what, justification]
- id: "dir"
  call: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  fn: "directoryChainValidator()(address)"
  is: "0xc755927508b7ac3f7b31c9ed396f3be91c723d00"
  says: "the directory validator contract at the block is 0xc755…3d00"
  for: [evidence-2, what]
- id: "ridours"
  call: "0x908e465d2b084ab7d746298acc3588f9f9feac15"
  fn: "blockchainRid()(bytes32)"
  is: "0x8035ebf322d0057b00e1d596431a78d535db45035faf2045b76942034c0fc507"
  says: "this contract's blockchain RID is set at the block"
  for: [what]
- id: "dirrid"
  call: "0xc755927508b7ac3f7b31c9ed396f3be91c723d00"
  fn: "blockchainRid()(bytes32)"
  is: "0x7e5be539ef62e48dda7035867e67734a70833a69d2f162c457282c319aa58ae4"
  says: "the directory's RID differs from this one, so signatures are checked"
  for: [what]
- id: "dirname"
  source: "0xc755927508b7ac3f7b31c9ed396f3be91c723d00"
  file: "contracts/validatorupdate/DirectoryChainValidator.sol"
  line: 6
  has: "contract DirectoryChainValidator is BaseManagedValidator {"
  says: "the directory validator's verified source is DirectoryChainValidator"
  for: [evidence-2]
- id: "dirown"
  source: "0xc755927508b7ac3f7b31c9ed396f3be91c723d00"
  file: "contracts/validatorupdate/DirectoryChainValidator.sol"
  line: 13
  has: "return _isValidSignatures(hash, signatures, signers);"
  says: "the directory validator accepts signatures of its own stored set"
  for: [evidence-2, what]
- id: "dircount"
  call: "0xc755927508b7ac3f7b31c9ed396f3be91c723d00"
  fn: "getValidatorCount()(uint256)"
  is: 9
  says: "the directory validator stores nine validators at the block"
  for: [what]
- id: "dirquorum"
  source: "0xc755927508b7ac3f7b31c9ed396f3be91c723d00"
  file: "contracts/validatorupdate/BaseManagedValidator.sol"
  line: 105
  has: "return (total - (total - 1) / 3);"
  says: "the directory validator needs its count less a third of the count minus one"
  for: [what]
- id: "m-dirreq"
  source: "0xc755927508b7ac3f7b31c9ed396f3be91c723d00"
  file: "contracts/validatorupdate/BaseManagedValidator.sol"
  line: 89
  has: "uint _requiredSignature = _calculateBFTRequiredNum(getValidatorCount());"
  says: "the directory's quorum is computed from its stored count"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- managedvalidator-908e465d-rotate-signer-before-migrating
---

## What happens

This contract checks validators' signatures for others. It stores no validator now; any account may install a set that seven of nine directory keys signed with ECDSA. A quantum attacker who derives seven keys can install itself and pass any message.

## Evidence

- [isValidSignatures](https://etherscan.io/address/0x908e465d2b084ab7d746298acc3588f9f9feac15#code) recovers each signature with ECDSA and returns false while no validator is stored.
- [updateValidators](https://etherscan.io/address/0x908e465d2b084ab7d746298acc3588f9f9feac15#code) installs a set from an update whose signatures the [directory validator](https://etherscan.io/address/0xc755927508b7ac3f7b31c9ed396f3be91c723d00#code) accepts.

## Reviewer notes

### Mechanism

isValidSignatures (BaseManagedValidator.sol 96-115) needs total - (total - 1) / 3 stored validators and returns false while none is stored. updateValidators reads no msg.sender and installs an update whose ECDSA signatures the directory validator accepts, seven of nine. No proxy. Rated MEDIUM (exposure rubric, step 3): a new checker.

### Checks

- eth_getCode at block 26,700,000: 10,762 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xff92fcd841206f074e94fe550fdfbdcc1428063e
- Sourcify for 0x908e465d2b084ab7d746298acc3588f9f9feac15: verified, name ManagedValidator
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged signatures of a stored validator passing today: none is stored.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### Questions

- Which contract asks this checker, and can it switch to another? Only the owner's setBlockchainRid (block 22,538,404) has ever called it, and the owner cannot change the directory validator. The rating rests on the answer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
