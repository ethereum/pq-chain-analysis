---
id: managedvalidator-988414f2-rotate-signer-before-migrating
format: 2
title: A validator whose account takes real code stops counting in this check
status: candidate
severity: INFORMATIONAL
justification: 'If four of 12 take real code, anchoring stops and its readers can''t make one vouch; only signed sets replace them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  name: ManagedValidator
  code: verified
  code_url: https://etherscan.io/address/0x988414f24040429e0c0a595fc62ce5eabcdf767f#code
  copies: 4
  family: 'b18535c7cb904fbc04557a781d897812'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Install a new validator set with updateValidators before any validator moves its account to real code.
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x988414f24040429e0c0a595fc62ce5eabcdf767f']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: cmp
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered with ECDSA and compared with the signer named beside it
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 93
  has: 'require(isValidator(signers[i]), "Validator: signer is not validator");'
  says: each named signer must be in the stored validator set
  for:
  - justification
  - what
- id: need
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 89
  has: uint _requiredSignature = _calculateBFTRequiredNum(getValidatorCount());
  says: the number of signatures required is computed from the stored validator count
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 105
  has: return (total - (total - 1) / 3);
  says: the check needs total - (total-1)/3 valid validator signatures, nine of twelve
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover
  for:
  - evidence-1
  - what
- id: zero
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 61
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that gives address zero reverts the call
  for:
  - evidence-1
  - justification
  - what
- id: zeroed
  bytecode: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  has: 6040805160008082526020820180845288905260ff871692820192909252606081018590526080810184905260019060a0016020604051602081039080840390855afa
  says: the recovery's output word is zeroed before the call to address 1, so an empty answer reads as address zero
  for:
  - what
- id: no1271
  bytecode: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector
  for:
  - notes
- id: no1271s
  bytecode: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  has: 0b135d3f
  absent: true
  says: the runtime code does not hold the shifted form of the ERC-1271 selector either
  for:
  - notes
- id: count
  call: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  fn: getValidatorCount()(uint256)
  is: 12
  says: the validator set has twelve members at the block
  for:
  - what
- id: upd-open
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 32
  - 33
  has: bytes memory proofData ) public {
  says: updateValidators is public, with no owner or caller check in its header
  for:
  - action
- id: updsig
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 51
  - 53
  has: 'if (!_validateUpdateSignatures(blockRid, signatures, signers)) revert("Update validators: block signature
    is invalid");'
  says: an update to a set that is not empty reverts unless the update block's signatures are accepted
  for:
  - action
  - evidence-2
  - justification
- id: rotate
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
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
- id: install
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 67
  - 76
  has: validators = _validators;
  says: _updateValidators clears the old keys and stores the new list
  for:
  - evidence-2
- id: serialguard
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 47
  has: 'if (validatorUpdate.serial <= previousUpdateSerial) revert("Update validators: proof is older or same as
    previous update");'
  says: an update needs a serial above the last one stored
  for:
  - notes
- id: serial
  call: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  fn: previousUpdateSerial()(uint256)
  is: 298
  says: the serial of the last update stored here is 298, so updateValidators has installed sets before
  for:
  - action
- id: ridonce
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/ManagedValidator.sol
  lines:
  - 14
  - 19
  has: if (blockchainRid != bytes32(0)) { revert("Blockchain RID is already set"); }
  says: setBlockchainRid reverts once the RID is set
  for:
  - notes
- id: rid
  call: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  fn: blockchainRid()(bytes32)
  is: '0xb497391373bb74944193205eb37c84b0520d474f491e2ef4743f16f670db289b'
  says: the chain RID stored here, which setBlockchainRid refuses to change once it is not zero
  for:
  - notes
- id: dirsig
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/ManagedValidator.sol
  line: 22
  has: return directoryChainValidator.isValidSignatures(hash, signatures, signers);
  says: update signatures are checked by the directory validator contract
  for:
  - action
  - evidence-2
  - justification
- id: dirset
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/ManagedValidator.sol
  lines:
  - 10
  - 12
  has: directoryChainValidator = _directoryChainValidator;
  says: the directory validator contract is stored by the constructor
  for:
  - notes
- id: dir
  call: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  fn: directoryChainValidator()(address)
  is: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  says: the directory validator contract this address asks is 0xc755…3d00
  for:
  - action
  - evidence-2
  - justification
- id: dircount
  call: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  fn: getValidatorCount()(uint256)
  is: 12
  says: the directory validator contract stores twelve validators of its own
  for:
  - action
  - evidence-2
  - justification
- id: dircmp
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: the directory validator contract checks signatures with the same ECDSA comparison
  for:
  - evidence-2
- id: dirself
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/DirectoryChainValidator.sol
  line: 13
  has: return _isValidSignatures(hash, signatures, signers);
  says: the directory validator contract approves its own updates with its own validators' signatures
  for:
  - notes
- id: anchor-validator
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: validator()(address)
  is: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  says: the Anchoring contract 0xeb6915f7 names this address as its validator
  for:
  - evidence-3
  - what
- id: anchor-call
  source: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  file: contracts/anchoring/Anchoring.sol
  line: 27
  has: 'if (!validator.isValidSignatures(blockHeaderData.blockRid, signatures, signers)) revert("Anchoring: block
    signature is invalid");'
  says: anchorBlock reverts unless this validator accepts the block's signatures
  for:
  - evidence-3
  - what
- id: anchor-set
  source: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  file: contracts/anchoring/Anchoring.sol
  lines:
  - 17
  - 20
  has: validator = _validator;
  says: Anchoring stores its validator in the constructor
  for:
  - notes
- id: height-then
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: lastAnchoredHeight()(uint256)
  is: 32203601
  at: 26408232
  says: the height Anchoring had recorded at block 26,408,232
  for:
  - what
- id: height-now
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: lastAnchoredHeight()(uint256)
  is: 32377150
  says: the anchored height at the review block is higher, so anchoring went on up to it
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns the address for empty code or a 7702 delegation, and empty output otherwise
  for:
  - what
- id: "who-sends"
  source: "0xeb6915f71bb18bcd8a6763187fcb004ff91e8695"
  file: "contracts/anchoring/Anchoring.sol"
  line: 22
  has: "function anchorBlock(bytes memory blockHeaderRawData, bytes[] memory signatures, address[] memory signers) public {"
  says: "anchorBlock is open to any sender"
  for:
  - what
  - justification
  - notes
- id: set-hash
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000988414f24040429e0c0a595fc62ce5eabcdf767f"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x5f5b80600c14602f576335aa2e4460e01b5f528060045260208160051b6101000160245f5f355afa506001016001565b610180610100205f5260205ff3"
  is: "0x49e0ef1a9917bcc5a3d3ccbd77a8d7d7378dd0c564503a224c0de925331172ef"
  says: "the hash of the 12 validators this contract stores, read one after another with validators(i)"
  for: [justification, action, evidence-2, notes]
- id: dir-set-hash
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000c755927508b7ac3f7b31c9ed396f3be91c723d00"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x5f5b80600c14602f576335aa2e4460e01b5f528060045260208160051b6101000160245f5f355afa506001016001565b610180610100205f5260205ff3"
  is: "0x49e0ef1a9917bcc5a3d3ccbd77a8d7d7378dd0c564503a224c0de925331172ef"
  says: "the directory validator stores the same 12 validators: the hash is the same"
  for: [justification, action, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-988414f2-rot, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ManagedValidator used by the Anchoring contract 0xeb6915f7: nine of its twelve stored validator
    keys must sign a block with ECDSA (no ERC-1271 path, no owner, no upgrade); anchoring is live at the block.
    Only updateValidators replaces the set, on signatures a directory validator contract accepts; the refuter read
    that this directory stores the same twelve keys, so a new set must be installed before validators take real
    code, as the action says. PQ-17 INFORMATIONAL. The gas limit of a real anchoring call is the Anchoring contract''s
    own card. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignatures needs nine of twelve stored keys by ECDSA and reverts on an empty recovery; only updateValidators replaces the set, via the directory validator; anchoring stated live at the block"
  claims: "d1f20f95c0bc85ca51037847ff385af09d4c2a6a1151fb7d447566e0a3e8bb87"
related: [managedvalidator-988414f2-sender-gas-limits, anchoring-eb6915f7-sender-gas-limits]
---

## What happens

Anchoring contract 0xeb69…8695 has this contract check block signatures; nine of its twelve stored validator keys must sign with ECDSA. If four take real code, anchoring stops, and whoever relies on the anchored blocks can't make a validator vouch. It holds no money; a 7702 delegation keeps working.

## Evidence

- [isValidSignatures](https://etherscan.io/address/0x988414f24040429e0c0a595fc62ce5eabcdf767f#code) recovers each signature with ECDSA, reverts on an empty recovery, and needs n - (n-1)/3 of its n stored validators.
- [updateValidators](https://etherscan.io/address/0x988414f24040429e0c0a595fc62ce5eabcdf767f#code) installs a new set once directory validator contract [0xc755…3d00](https://etherscan.io/address/0xc755927508b7ac3f7b31c9ed396f3be91c723d00#code) accepts the update block's signatures; that contract stores the same 12 keys.
- [Anchoring](https://etherscan.io/address/0xeb6915f71bb18bcd8a6763187fcb004ff91e8695#code) names this contract as its validator and reverts anchorBlock when the check does not pass.

## Reviewer notes

### Mechanism

Anchoring 0xeb6915f7 names this address as validator; anchorBlock reverts unless validator.isValidSignatures passes (Anchoring.sol line 27). isValidSignatures (BaseManagedValidator.sol lines 82-101) requires each named signer in the stored set (line 93), recovers its signature on the prefixed hash and, if that is not the signer, on the plain hash (line 111), and needs total - (total-1)/3 matches (lines 89, 105): 9 of 12 at the block. EC._ecrecover reverts when ecrecover gives zero (ECDSA.sol lines 60-61), so under EIP-8151 a signature of a validator with real code reverts the call, and leaving it out uses one of three spare places. Only _updateValidators writes the set (lines 67-76), called only from updateValidators (lines 26-60, public, no owner). It needs a directory-chain block header that commits to the update (lines 38-49), a serial above the last (line 47; 298 at the block) and, as the set is not empty (line 51), signatures that directoryChainValidator accepts (ManagedValidator.sol line 22). That contract, 0xc7559275 (DirectoryChainValidator, set in the constructor, no setter), checks them with the same code against its own 12 stored validators, and approves its own updates the same way (its line 13). The RID is set, so setBlockchainRid reverts. lastAnchoredHeight rose from 32,203,601 (block 26,408,232) to 32,377,150 at the block: live. anchorBlock has no gate on its sender. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Holds at the block: no ETH; no token was ever sent to it.
- Ruled out: An ERC-1271 or code-size branch for a validator with code: line 111 compares only recovered addresses.
- Ruled out: A way past the signatures: isValidSignatures has no caller check; Anchoring.sol (lines 8-40) has no owner, no validator setter and no other way to record a block.
- Ruled out: An owner, admin or upgrade path: none; not a proxy.
- Ruled out: A closed or unused state: twelve keys are stored, Anchoring names this address and its height rose in the 30,767 blocks before the block.
- Ruled out: A signature another party holds and has acted on: anchorBlock records only a height and a block RID (lines 29-31).
- Readers: searched, none holds funds. Every internal call to this validator since block 20,275,335 comes from Anchoring 0xeb6915f7 (12,256 transactions). Anchoring itself is called by one account and by no contract, and no function of it holds or pays money.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: says who reads the validator, from a search of its callers (#6055).
- 2026-12-28: #6034: a check reads what it holds.
- 2026-12-29: screened for a reader: the directory contract holds the same 12 keys, so it is no other way out (#209).
