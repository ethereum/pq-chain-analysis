---
id: managedvalidator-d4228481-rotate-signer-before-migrating
format: 2
title: Validator signatures stop passing if its one validator takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the one validator takes real code, anchoring stops and its readers can''t make it vouch; only it signs a new one in.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  name: ManagedValidator
  code: verified
  code_url: https://etherscan.io/address/0xd42284814389978dc43c53f8807e8bc0ac6bd5fe#code
  copies: 4
  family: b18535c7cb904fbc04557a781d897812
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Install a new validator key with updateValidators before validator 0x7E87…2CA8 moves its account to real
  code.
evidence_level: source
checks:
- id: name
  source: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  file: contracts/validatorupdate/ManagedValidator.sol
  line: 7
  has: contract ManagedValidator is BaseManagedValidator {
  says: the verified contract is named ManagedValidator
  for:
  - name
- id: ecdsa
  source: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered with ECDSA and compared with the listed validator
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 61
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns nothing reverts the call
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 105
  has: return (total - (total - 1) / 3);
  says: the check needs total - (total-1)/3 valid validator signatures
  for:
  - evidence-1
  - what
- id: count
  call: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  fn: getValidatorCount()(uint256)
  is: 1
  says: the validator set has one member
  for:
  - what
- id: val0
  call: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  fn: validators(uint256)(address)
  args:
  - 0
  is: '0x7e8744866548eb8ce7f0c91ea6dbe44a4b6b2ca8'
  says: the one validator is 0x7E87...2CA8
  for:
  - action
  - what
- id: valeoa
  code: '0x7e8744866548eb8ce7f0c91ea6dbe44a4b6b2ca8'
  is: empty
  says: the validator's account has no code today
  for:
  - what
- id: rotate
  source: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 51
  - 58
  has: _updateValidators(validatorUpdate.validators);
  says: updateValidators checks the update's signatures, then installs the new validator set
  for:
  - action
  - evidence-2
  - justification
- id: dirsig
  source: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  file: contracts/validatorupdate/ManagedValidator.sol
  line: 22
  has: return directoryChainValidator.isValidSignatures(hash, signatures, signers);
  says: update signatures are checked by the directory validator contract
  for:
  - evidence-2
- id: dir
  call: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  fn: directoryChainValidator()(address)
  is: '0x18d808d6a604b1335e5a4759950902628d409122'
  says: the directory validator contract is 0x18d8...9122
  for:
  - evidence-2
- id: dircount
  call: '0x18d808d6a604b1335e5a4759950902628d409122'
  fn: getValidatorCount()(uint256)
  is: 1
  says: the directory validator set has one member
  for:
  - evidence-2
- id: dirval0
  call: '0x18d808d6a604b1335e5a4759950902628d409122'
  fn: validators(uint256)(address)
  args:
  - 0
  is: '0x7e8744866548eb8ce7f0c91ea6dbe44a4b6b2ca8'
  says: the directory's one validator is the same 0x7E87...2CA8
  for:
  - action
  - evidence-2
  - justification
- id: user
  call: '0x27925011c2b08ddef233dda44958876e8a4d8401'
  fn: validator()(address)
  is: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  says: contract 0x2792...8401 names this address as its validator
  for:
  - what
- id: "who-sends"
  source: "0x27925011c2b08ddef233dda44958876e8a4d8401"
  file: "contracts/anchoring/Anchoring.sol"
  line: 22
  has: "public {"
  says: "the contract that asks this one takes anchored blocks from any sender"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d4228481, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ManagedValidator with one EOA validator (ECDSA, empty recovery reverts); updateValidators installs
    a new key with the directory validator''s approval (same key today). PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source: one validator EOA checked by ECDSA, empty recovery reverts, no 1271; updateValidators (public, used before) installs a new key with the directory validator's approval. PQ-17 INFORMATIONAL fits."
  claims: "bfb91e4ea46ebc77ad2a2e485ceb777749c1598a053627d9ed4d9ab3a511a460"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One validator, codeless, quorum 1; updateValidators needs the directory validator's signatures (one validator, the same key); the anchoring contract holds no funds; unfixed third-party holds"
  claims: "099fcb2f45f060a7f35093fd170dd1c5eddff14ddc66d0e6a6361423f41613ca"
related: []
---

## What happens

Anchoring contract 0x2792…8401 uses this contract to check ECDSA signatures from a validator set, one validator at the block. Once that account takes real code, no check passes, no new set can be signed in, and whoever relies on it can't make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignatures](https://etherscan.io/address/0xd42284814389978dc43c53f8807e8bc0ac6bd5fe#code) recovers each signature with ECDSA, reverts on an empty recovery, and needs n - (n-1)/3 of n validators.
- [updateValidators](https://etherscan.io/address/0xd42284814389978dc43c53f8807e8bc0ac6bd5fe#code) installs a new set that a directory validator contract accepts; its one validator is the same 0x7E87…2CA8.

## Reviewer notes

### Mechanism

isValidSignatures (BaseManagedValidator, lines 86-101) requires each listed signer to be in the stored validator set, recovers its signature with ECDSA (line 111, both the eth-signed and the raw hash) and counts the matches; it needs total - (total-1)/3 of them (line 105). The EC library reverts when ecrecover returns zero (ECDSA.sol line 61), so under EIP-8151 a signature from a validator whose account has real code reverts the whole call, and leaving it out drops one from the count. At block 26,438,999 the set is one EOA, 0x7E87...2CA8 (nonce 57, no code), so the quorum is 1. updateValidators (lines 26-60) replaces the set from a directory-chain block header whose signatures are checked by directoryChainValidator 0x18d8...9122 (ManagedValidator.sol line 22); this contract's blockchainRid differs from the directory's, so that check is never skipped. The directory validator's set is also the single address 0x7E87...2CA8. There is no owner and no other setter; setBlockchainRid is one-shot. anchorBlock in 0x27925011 has no gate on its sender. No money depends on it. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for validators with code: _isValidSignature (line 108-112) only compares ecrecover results.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all available gas; the scan found no gas constant.
- Ruled out: the family's replays (0x2bc5...9c7f to 0xEB69...8695, 0x1ab9...173d to 0xb1632e...8654) fail under EIP-8151 alone, but they go to other contracts with other signers; they are not this address's and are not cited. A sender-gas-limit issue there belongs to those contracts.
- Ruled out: an owner or admin path to replace the validators: the source has none besides updateValidators.
- Ruled out: the directory validator contract 0x18d8...9122 runs other, unread code; its own notice is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
