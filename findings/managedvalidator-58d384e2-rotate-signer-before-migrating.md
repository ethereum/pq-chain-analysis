---
id: managedvalidator-58d384e2-rotate-signer-before-migrating
format: 2
title: "Chromia bridge withdrawals stay locked if four of its validators take real code"
status: confirmed
severity: HIGH
justification: "Users' withdrawals would be locked for good; only the bridge's owner prevents it, by upgrading the bridge."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  name: ManagedValidator
  code: verified
  code_url: https://etherscan.io/address/0x58d384e2b43779b85c70b4c15a36b7051384149e#code
  copies: 4
  family: 'b18535c7cb904fbc04557a781d897812'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Install a new validator set, or upgrade the bridge to a check the keys can't void, before a validator takes real code."
evidence_level: source
checks:
- id: member
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 93
  has: 'require(isValidator(signers[i]), "Validator: signer is not validator");'
  says: each named signer must be in the stored validator set
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered with ECDSA and compared with the named validator, with no other way to count
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover
  for:
  - evidence-1
  - what
- id: zero
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 61
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns nothing reverts the whole call
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 89
  - 105
  has: return (total - (total - 1) / 3);
  says: the matches needed are the stored validator count less a third of the count minus one
  for:
  - evidence-1
  - justification
  - what
- id: count
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: getValidatorCount()(uint256)
  is: 12
  says: this validator stores 12 validators at the block, so 9 valid signatures are needed
  for:
  - evidence-2
  - justification
  - what
- id: open
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 26
  - 33
  has: bytes memory proofData ) public {
  says: updateValidators is public and has no caller check
  for:
  - action
  - evidence-2
- id: ridguard
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 41
  has: 'if (blockchainRid != validatorUpdate.blockchainRid) revert("Update validators: update is not for this chain");'
  says: an update must name this contract's blockchain RID
  for:
  - notes
- id: ridonce
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/ManagedValidator.sol
  lines:
  - 14
  - 19
  has: if (blockchainRid != bytes32(0)) { revert("Blockchain RID is already set"); }
  says: setBlockchainRid works only while the RID is unset
  for:
  - notes
- id: ridset
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: blockchainRid()(bytes32)
  is: '0x15c0ca99bee60a3b23829968771c50e491bd00d2e3ae448580cd48a8d71e7bba'
  says: this validator's blockchain RID is set at the block, so setBlockchainRid is closed
  for:
  - justification
- id: serialguard
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 47
  has: 'if (validatorUpdate.serial <= previousUpdateSerial) revert("Update validators: proof is older or same as
    previous update");'
  says: each update needs a serial above the last one applied
  for:
  - notes
- id: serial
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: previousUpdateSerial()(uint256)
  is: 301
  says: the last applied update has serial 301 at the block, so an update has been installed here before
  for:
  - notes
- id: dirblock
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 45
  has: (uint height, bytes32 blockRid) = Postchain.verifyBlockHeader(_directoryBlockchainRid(), blockHeader, extraProof);
  says: the update must be proven in a block header that carries the directory chain's RID
  for:
  - action
  - evidence-2
- id: dirrid
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/ManagedValidator.sol
  line: 26
  has: return directoryChainValidator.blockchainRid();
  says: the directory chain's RID is the one the directory validator contract holds
  for:
  - action
  - evidence-2
- id: updsig
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 51
  - 53
  has: 'if (!_validateUpdateSignatures(blockRid, signatures, signers)) revert("Update validators: block signature
    is invalid");'
  says: unless this set is empty, an update's block signatures must be accepted before anything changes
  for:
  - action
  - evidence-2
  - justification
- id: install
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 55
  - 58
  has: _updateValidators(validatorUpdate.validators);
  says: updateValidators then installs the validator set the update carries
  for:
  - action
  - evidence-2
  - justification
- id: store
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 67
  - 76
  has: validators = _validators;
  says: the old set is cleared and the new one stored
  for:
  - evidence-2
- id: dirsig
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/ManagedValidator.sol
  line: 22
  has: return directoryChainValidator.isValidSignatures(hash, signatures, signers);
  says: an update's signatures are checked by the directory validator contract
  for:
  - action
  - evidence-2
  - justification
- id: dirset
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/ManagedValidator.sol
  lines:
  - 10
  - 12
  has: directoryChainValidator = _directoryChainValidator;
  says: the directory validator contract is set in the constructor
  for:
  - notes
- id: dir
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: directoryChainValidator()(address)
  is: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  says: the directory validator contract this validator asks at the block is 0xc7559275
  for:
  - action
  - evidence-2
  - justification
- id: dirname
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/DirectoryChainValidator.sol
  line: 6
  has: contract DirectoryChainValidator is BaseManagedValidator {
  says: the directory validator's verified source is DirectoryChainValidator, on the same base code
  for:
  - evidence-2
- id: dirown
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/DirectoryChainValidator.sol
  line: 13
  has: return _isValidSignatures(hash, signatures, signers);
  says: the directory validator accepts an update on signatures of its own stored set
  for:
  - evidence-2
- id: dircmp
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: the directory validator also recovers each signature with ECDSA
  for:
  - evidence-2
- id: dircount
  call: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  fn: getValidatorCount()(uint256)
  is: 12
  says: the directory validator stores 12 validators of its own at the block
  for:
  - action
  - evidence-2
  - justification
- id: bridge-validator
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: validator()(address)
  is: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  says: the bridge proxy 0xb1632e7d names this address as its validator
  for:
  - evidence-3
  - what
- id: impl
  storage: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  says: the bridge proxy runs the implementation 0xf4cffc5c
  for:
  - evidence-3
  - what
- id: bridge-name
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/ChromiaTokenBridge.sol
  line: 29
  has: contract ChromiaTokenBridge is TokenBridge {
  says: the bridge's verified implementation is ChromiaTokenBridge
  for:
  - what
- id: entry
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/TokenBridge.sol
  lines:
  - 226
  - 235
  has: ) external whenNotPaused nonReentrant { (uint height, bytes32 blockRid) = _withdrawRequest(eventProof, blockHeader,
    sigs, signers, extraProof);
  says: withdrawRequest, open to any caller while not paused, runs the signature check before it records the request
  for:
  - evidence-3
- id: bridge-call
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/TokenBridge.sol
  line: 254
  has: 'if (!validator.isValidSignatures(blockRid, sigs, signers)) revert("TokenBridge: block signature is invalid");'
  says: a withdrawal request fails unless the validator accepts the block signatures
  for:
  - evidence-3
  - what
- id: bridge-init
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/TokenBridge.sol
  line: 114
  has: validator = _validator;
  says: the bridge takes its validator in initialize
  for:
  - notes
- id: notpaused
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: noexit
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: isMassExit()(bool)
  is: false
  says: no mass exit is set at the block, so no height limit applies to requests
  for:
  - notes
- id: rid
  storage: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  slot: '0x9'
  is: '0x15c0ca99bee60a3b23829968771c50e491bd00d2e3ae448580cd48a8d71e7bba'
  says: the bridge's blockchain RID is set at the block
  for:
  - what
- id: token
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: _allowedToken(address)(bool)
  args:
  - '0x8a2279d4a90b6fe1c4b30fa660cc9f926797baa2'
  is: true
  says: a token is allowed on the bridge at the block
  for:
  - notes
- id: no1271
  bytecode: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in this validator's runtime code
  for:
  - what
- id: no1271s
  bytecode: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  has: 0b135d3f
  absent: true
  says: nor is the shifted form of that selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - what
- id: "exit-start"
  call: "0xb1632e7de8b3d18277cc3c99b6819795bbde8654"
  data: "0x00be16e400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x734eedad58606eff1aaf6ff3699fa4ae4f36e8c1"
  is: "0x"
  says: "the bridge's owner can trigger the mass exit at the block"
  for:
  - what
  - justification
  - notes
- id: "exit-pay"
  source: "0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5"
  file: "contracts/TokenBridge.sol"
  lines: [317, 325]
  has: "token.safeTransfer(beneficiary, tokenBalance);"
  says: "once a mass exit has run 90 days, the owner can take the tokens out"
  for:
  - what
  - justification
  - notes
- id: "owner-safe"
  call: "0x734eedad58606eff1aaf6ff3699fa4ae4f36e8c1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that acts on three signatures"
  for:
  - notes
- id: bridge-admin
  storage: "0xb1632e7de8b3d18277cc3c99b6819795bbde8654"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000006e8187435d5140214552ef3989ddb1457f4a663a"
  says: "the bridge's proxy admin is 0x6e81…663a"
  for: [justification, action, notes, what]
- id: bridge-admin-owner
  call: "0x6e8187435d5140214552ef3989ddb1457f4a663a"
  fn: "owner()(address)"
  is: "0x734eedad58606eff1aaf6ff3699fa4ae4f36e8c1"
  says: "the Safe that owns the proxy admin can upgrade the bridge"
  for: [justification, action, notes, what]
- id: users-deposit
  source: "0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5"
  file: "contracts/TokenBridge.sol"
  line: 187
  has: "function deposit(IERC20 token, uint256 amount) public isAllowToken(token) whenNotPaused"
  says: "any user can deposit an allowed token into the bridge"
  for: [what, justification, notes]
- id: owner-safe-owners
  call: "0x734eedad58606eff1aaf6ff3699fa4ae4f36e8c1"
  fn: "getOwners()(address[])"
  is: ["0x0035139522f34c8e160d29c01c3da530bcb1a149", "0xc724229e4ac9831d1c9d2ba119189fbfa2d6b690", "0x12a6a20ff20d08a6145b57d24f7fa5db0c0ce45f", "0x3cb9d331272fa64f109dadeed808bab25fe68390", "0xc27bd738197d76976c235cbc1773260da90ec300"]
  says: "the Safe has 5 owners"
  for: [justification, action, notes]
- id: withdraw-recorded
  source: "0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5"
  file: contracts/TokenBridge.sol
  line: 279
  has: "function withdraw(bytes32 _hash, address payable beneficiary) external whenNotPaused nonReentrant {"
  says: "a withdrawal recorded before is paid without a new signature"
  for: [what, notes]
- id: set-hash
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000058d384e2b43779b85c70b4c15a36b7051384149e"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x5f5b80600c14602f576335aa2e4460e01b5f528060045260208160051b6101000160245f5f355afa506001016001565b610180610100205f5260205ff3"
  is: "0x49e0ef1a9917bcc5a3d3ccbd77a8d7d7378dd0c564503a224c0de925331172ef"
  says: "the hash of the 12 validators this contract stores, read one after another with validators(i)"
  for: [what, evidence-2, justification, action, notes]
- id: dir-set-hash
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000c755927508b7ac3f7b31c9ed396f3be91c723d00"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x5f5b80600c14602f576335aa2e4460e01b5f528060045260208160051b6101000160245f5f355afa506001016001565b610180610100205f5260205ff3"
  is: "0x49e0ef1a9917bcc5a3d3ccbd77a8d7d7378dd0c564503a224c0de925331172ef"
  says: "the directory validator stores the same 12 validators: the hash is the same"
  for: [what, evidence-2, justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-58d384e2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ManagedValidator used by the ChromiaTokenBridge proxy 0xb1632e7d: nine of its twelve stored validator
    keys must sign a withdrawal request''s block with ECDSA (no ERC-1271 path, no owner, no upgrade); the bridge
    is not paused at the block. Only updateValidators replaces the set, on signatures a directory validator contract
    accepts with its own ECDSA keys. PQ-17 INFORMATIONAL: install a new set before any validator''s account takes
    real code. The gas limit of a real request is the bridge''s own card. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignatures needs nine of twelve stored keys by ECDSA and reverts on an empty recovery; only updateValidators replaces the set, via the directory validator; the bridge is stated not paused"
  claims: "70e5e09b88a92f160e2ba82a0546dfba57ce9ed8ce4b9c34423fefe34b3d74c3"
- who: "skylenet:T-01a2bffe-51b3-7155-9cbc-e7830a824901, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks confirm 9 of 12 stored validators must sign by ECDSA, the directory validator holds the same 12 keys, and the 3-of-5 Safe owns the bridge proxy admin."
  claims: "b4b35307e4e6e7309267e34379aa9a8186e5595bbccc03fd660efc7b7248e65d"
related: [managedvalidator-58d384e2-sender-gas-limits, chromiatokenbridge-b1632e7d-sender-gas-limits]
---

## What happens

Users of ChromiaTokenBridge withdraw only when 9 of this contract's 12 validators signed with ECDSA. If four take real code, no new withdrawal starts, and a new set needs signatures by the same 12 keys. Only the bridge owner's Safe can help, by upgrading the bridge; no user can force that.

## Evidence

- [isValidSignatures](https://etherscan.io/address/0x58d384e2b43779b85c70b4c15a36b7051384149e#code) recovers each signature with ECDSA, reverts on an empty recovery and needs n - (n-1)/3 of its n validators.
- [updateValidators](https://etherscan.io/address/0x58d384e2b43779b85c70b4c15a36b7051384149e#code) installs a new set only on signatures that a [directory validator contract](https://etherscan.io/address/0xc755927508b7ac3f7b31c9ed396f3be91c723d00#code) accepts, and that contract stores the same 12 keys.
- [The bridge's withdrawRequest](https://etherscan.io/address/0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5#code) asks this validator to check the block signatures before it records a request.

## Reviewer notes

### Mechanism

The bridge proxy 0xb1632e7d (ChromiaTokenBridge, 0xf4cffc5c) calls isValidSignatures here from withdrawRequest (TokenBridge.sol line 254). _isValidSignatures (BaseManagedValidator.sol lines 86-101) requires each named signer to be in the stored set (line 93), recovers its signature (line 111) and needs total - (total-1)/3 matches (line 105): 9 of the 12 stored at the block. ECDSA.sol line 61 reverts when ecrecover returns zero, so under EIP-8151 a signature of a validator with real code reverts the call; left out, it is one match fewer. Three of 12 can be missing; a fourth puts 9 out of reach. The set changes only in updateValidators (lines 26-60, any caller): the update names this contract's blockchainRid (line 41; set, so setBlockchainRid is closed), has a serial above previousUpdateSerial (line 47; 301 at the block) and is proven in a directory-chain block that directoryChainValidator accepts (line 52; ManagedValidator.sol line 22). That contract, 0xc7559275 (DirectoryChainValidator, same base code), counts ECDSA signatures of its own stored set: at the block the same 12 keys (`set-hash`, `dir-set-hash`), so once four have code no replacement passes either. withdrawRequest is open to any caller, who brings the signatures; what it recorded is later paid without them (line 279). They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Money behind the signatures: users deposit into the bridge and leave only through withdrawRequest. The owner's mass exit pays the bridge's tokens to an address the owner names after 90 days: an owner's or guardian's own choice to pay is no way out for users (the census on #6055). An update exists: the Safe 0x734e…e8c1 (3 signatures) owns the bridge's proxy admin and can upgrade the bridge that trusts this contract. A live owner's upgrade: HIGH.

### Checks

- Ruled out: An ERC-1271 or code-size branch for a validator with code: none in the source (lines 86-112); 1626ba7e and 0b135d3f are absent from the runtime code.
- Ruled out: An owner, admin or upgrade path to the set: no owner, no proxy; only _updateValidators writes it.
- Ruled out: Unused code or a closed path: the bridge returns this address from validator(); paused() and isMassExit() are false, its RID is set and a token is allowed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: rewritten from re-run checks.
- 2026-12-28: moved from fixed/ to triage/: someone else loses and can't make the signer vouch (#6011).
- 2026-12-28: INFORMATIONAL to HIGH: only an upgrade by the bridge's owner frees users' money (#6055).
- 2026-12-28: the owner Safe's owners are now read (#6034).
- 2026-12-29: "no withdrawal passes" now says no new one starts (batch 24, #6034).
- 2026-12-29: the directory's keys are the same 12, so updateValidators is no way out; HIGH stands (batch 30, #6034).
- 2026-12-30: the bridge 0xb1632e7d is paused since block 26,631,956 (#6541).
