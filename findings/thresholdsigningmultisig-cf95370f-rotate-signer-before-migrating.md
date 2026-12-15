---
id: thresholdsigningmultisig-cf95370f-rotate-signer-before-migrating
format: 2
title: Multisig signers must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until two of its three signers move to real code; the owner can replace a signer before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564'
  name: ThresholdSigningMultisig
  code: verified
  code_url: https://etherscan.io/address/0x27238199f8b9445989eb567fe91f721c4d2351a6#code
  proxy_of: '0x27238199f8b9445989eb567fe91f721c4d2351a6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd3ec14b5db7b004d69e91bb07dfd5a5845f5f3b3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer with replaceSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x27238199f8b9445989eb567fe91f721c4d2351a6'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  lines:
  - 139
  - 142
  has: address recovered = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover and must come from a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: execute
  source: '0x27238199f8b9445989eb567fe91f721c4d2351a6'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  lines:
  - 111
  - 115
  has: require(isValidSignature(_hash, signature) == MAGICVALUE, "Invalid Signature");
  says: execute runs a call only when the signers' signatures are valid
  for:
  - what
- id: no-zero
  source: '0x27238199f8b9445989eb567fe91f721c4d2351a6'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 187
  has: require(newSigner != address(0) && !isSigner[newSigner], "Invalid signer");
  says: the zero address, which a failed recovery returns, cannot be added as a signer
  for:
  - what
- id: replace
  source: '0x27238199f8b9445989eb567fe91f721c4d2351a6'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  lines:
  - 221
  - 226
  has: function replaceSigner(address oldSigner, address newSigner) public onlyOwner {
  says: the owner replaces a signer by removing it and adding a new one
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564'
  fn: owner()(address)
  is: '0x3b42d26e19ff860bc4debb920dd8caa53f93c600'
  says: the multisig's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  nonce: '0x3b42d26e19ff860bc4debb920dd8caa53f93c600'
  is: 6
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564'
  fn: threshold()(uint16)
  is: 2
  says: two signatures are required
  for:
  - justification
  - what
- id: signer0
  call: '0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x006199cb13fadf073039cf6ffa6a11a36b2949b9'
  says: first stored signer
  for:
  - justification
  - what
- id: signer1
  call: '0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x18f0e852fdcecc2081ae442b333d382a29f736cb'
  says: second stored signer
  for:
  - justification
  - what
- id: signer2
  call: '0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x721d12849c059b521a417354d5bcc4bb12857e70'
  says: third stored signer
  for:
  - justification
  - what
- id: signer-count
  call: '0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - justification
  - what
- id: s0-code
  code: '0x006199cb13fadf073039cf6ffa6a11a36b2949b9'
  is: empty
  says: the first signer holds no code
  for:
  - justification
- id: s1-code
  code: '0x18f0e852fdcecc2081ae442b333d382a29f736cb'
  is: empty
  says: the second signer holds no code
  for:
  - justification
- id: s2-code
  code: '0x721d12849c059b521a417354d5bcc4bb12857e70'
  is: empty
  says: the third signer holds no code
  for:
  - justification
- id: nonce
  call: '0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564'
  fn: nonce()(uint256)
  is: 1
  says: the nonce is still at its initial value
  for:
  - what
- id: nonce-init
  source: '0x27238199f8b9445989eb567fe91f721c4d2351a6'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 66
  has: nonce = 1;
  says: initialize sets the nonce to 1
  for:
  - what
- id: nonce-inc
  source: '0x27238199f8b9445989eb567fe91f721c4d2351a6'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 114
  has: nonce++;
  says: each execute raises the nonce
  for:
  - what
- id: erc1271
  source: '0x27238199f8b9445989eb567fe91f721c4d2351a6'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  lines:
  - 124
  - 127
  has: function isValidSignature(
  says: the signature check is a public ERC-1271 function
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
- who: r-cf95370f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ThresholdSigningMultisig proxy: execute needs ECDSA signatures from two of three stored signers,
    all accounts without code; PQ-17 migration notice, INFORMATIONAL, fixed by the live owner''s replaceSigner.
    The signed call has never run (nonce 1 since deployment). Refuter agreed with no objections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (lines 139-142) accepts only ecrecover results from stored signers; replaceSigner (line 221) is onlyOwner; node reads give 3 code-less signers, threshold 2, nonce 1."
  claims: "bdc6964af91e17ec8d8b96ba87d999ab6c09dcbd9a3312219e0830ab5b1fab68"
related: []
---

## What happens

This multisig runs a call when two of its three stored signers sign with ECDSA, and its public signature check uses the same rule. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its signed call has never run.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x27238199f8b9445989eb567fe91f721c4d2351a6#code) recovers each signature with ecrecover and accepts it only from a stored signer.
- [replaceSigner](https://etherscan.io/address/0x27238199f8b9445989eb567fe91f721c4d2351a6#code) lets the owner swap a signer without the signers' approval.

## Reviewer notes

### Mechanism

The proxy runs ThresholdSigningMultisig. execute (lines 105-117) hashes the call with the sender and nonce and requires isValidSignature to return the ERC-1271 magic value. isValidSignature (lines 124-151) first accepts a signature cached by saveSignature, else recovers threshold signatures with ecrecover, requires each recovered address to be a stored signer (isSigner) and the addresses to be strictly increasing. A signer with real code recovers nothing under EIP-8151, and the zero address can never be a signer (lines 63, 187, 270). At the block: three signers, threshold 2, owner an account without code. The owner alone can call addSigner, removeSigner, replaceSigner, changeThreshold and updateMultiSigParameters (lines 185-277); no signature is needed for them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: isValidSignature has none (lines 124-151).
- Ruled out: a key already unusable: the three signers hold no code at the block.
- Ruled out: a dead owner: the owner holds no code and has sent transactions (nonce 6).
- Ruled out: a rated issue: ecrecover is called with all gas, no fixed amount; signatures cached with saveSignature keep answering, so a signer migrating does not void a signature already cached. Whether other contracts rely later on uncached signatures from this multisig was not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
