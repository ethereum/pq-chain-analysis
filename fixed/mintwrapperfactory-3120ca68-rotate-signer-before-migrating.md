---
id: mintwrapperfactory-3120ca68-rotate-signer-before-migrating
format: 2
title: Wrapper attestations stop if the attester key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the attester's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  name: MintWrapperFactory
  code: verified
  code_url: https://etherscan.io/address/0x3120ca68758a380ad74487e7a84066680e063c3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the attester key with setCreatorCoreAttester, using an account without code, before that key's account
  takes real code.
evidence_level: source
checks:
- id: entry
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 117
  - 154
  has: function createWrapperWithCoreAttestation(
  says: the attestation entry point checks the attestation and then creates the wrapper
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  line: 373
  has: recovered = ecrecover(digest, v, r, s);
  says: the attestation signer is recovered by ecrecover alone
  for:
  - evidence-1
  - what
- id: compare
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  line: 332
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored attester key
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  line: 38
  has: address public creatorCoreAttester;
  says: the attester is one address kept in storage
  for:
  - what
- id: sig65
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  line: 320
  has: if (signature.length != 65) return false;
  says: only a 65-byte ECDSA signature is accepted; no contract is asked to sign
  for:
  - evidence-1
  - what
- id: revert
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  line: 303
  has: revert CreatorAttestationInvalid();
  says: a failed attestation reverts the whole call
  for:
  - what
- id: setter
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 162
  - 166
  has: function setCreatorCoreAttester(address attester_) external onlyOwner
  says: the owner replaces the attester key, with no delay
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deploy
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  line: 254
  has: MintWrapper wrapper = new MintWrapper(
  says: the factory deploys a MintWrapper contract
  for:
  - what
- id: manifold
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 384
  - 396
  has: function _isManifoldERC721Creator(address creator) private view returns (bool)
  says: a creator must answer as a Manifold ERC721 creator core
  for:
  - what
- id: unsigned
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 94
  - 103
  has: function createWrapper(
  says: createWrapper takes no signature argument
  for:
  - notes
- id: approved-check
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  line: 226
  has: if (!isApprovedCreatorCore(creator)) revert CreatorCoreNotApproved();
  says: the unsigned path requires the creator's own codehash to be approved
  for:
  - notes
- id: approve-creator
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 168
  - 172
  has: function setCreatorCodehashApproval(bytes32 codehash, bool approved) external onlyOwner
  says: the owner can approve a creator's codehash directly, without an attestation
  for:
  - notes
- id: withdraw
  source: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 205
  - 213
  has: function withdrawFees() external {
  says: withdrawFees sends the whole ETH balance to feeRecipient
  for:
  - notes
- id: attester
  call: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  fn: creatorCoreAttester()(address)
  is: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  says: the attester key at the block
  for:
  - notes
- id: attester-code
  code: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: empty
  says: the attester is an account without code at the block
  for:
  - action
  - evidence-2
  - justification
- id: attester-nonce
  nonce: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: 0
  says: the attester key has never sent a transaction
  for:
  - notes
- id: owner
  call: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  fn: owner()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the owner that can replace the attester key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner carries an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  min: 1
  says: the owner has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-tx
  tx: '0x2fc7d2696d7bc59180e965936d171dfb63fe478716316ce5414e33fa63d0f9ea'
  to: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  ok: true
  says: the owner's transaction to this factory at block 25,849,615 succeeded
  for:
  - notes
- id: lineage-tx
  tx: '0xe111665e86990596cb15cf06c5fde58c159fda9585b40f38967b8d0651aad59d'
  to: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  ok: true
  says: the owner's transaction to this factory at block 25,840,779 succeeded
  for:
  - notes
- id: impl-approved
  call: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  fn: approvedCreatorCodehashes(bytes32)(bool)
  args:
  - '0x97c86b3f6fac4e44d862bc80bfa532710b786e164e87a965beda2c5080bc79e8'
  is: true
  says: an implementation codehash is approved at the block
  for:
  - notes
- id: proxy-approved
  call: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  fn: approvedCreatorProxyCodehashes(bytes32)(bool)
  args:
  - '0xb5a3306017e00c3a08511be280ddda1b1682d2130ea37483c91316f84537b41a'
  is: true
  says: a creator proxy codehash is approved at the block
  for:
  - notes
- id: wrappers
  call: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  fn: allWrappersLength()(uint256)
  is: 0
  says: no wrapper has been created through this factory yet
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3120ca68758a380ad74487e7a84066680e063c3e'
  is: 0
  says: the factory holds no ETH at the block
  for:
  - notes
- id: no-1271
  selector: '0x3120ca68758a380ad74487e7a84066680e063c3e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector is in the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3120ca68, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MintWrapperFactory''s attestation path recovers the signer with ecrecover and compares it with the
    stored creatorCoreAttester (0xc8c0..., no code, nonce 0); setCreatorCoreAttester is owner-only (owner 0x0f94...,
    a live account with an EIP-7702 delegation) and has no delay. INFORMATIONAL, PQ-17: nothing fails unless the
    attester''s account takes real code, and the owner can replace it first. The path is armed but unused: no wrapper
    exists yet and createWrapper needs no signature, so only the attested path stops. Candidate: the card says the
    attester is presumed live from its empty nonce and names no project. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The attestation path recovers the signer and compares it with the stored creatorCoreAttester, which setCreatorCoreAttester replaces for the owner alone; the owner is a live account and the attester has no code. PQ-17 and INFORMATIONAL fit. No wrapper exists yet and createWrapper needs no signature, which the card states."
  claims: "84d93b26f124f3f9fe527813687cd788b3bb1c0f13f984cd062e1a4f073996d1"
related: []
---

## What happens

This factory creates wrapper contracts for Manifold creator cores. One path needs a 65-byte ECDSA signature that must recover to a single stored attester key. If that key's account takes real code, the signature stops recovering and that path reverts for everyone until the owner sets a new key.

## Evidence

- The [verified source](https://etherscan.io/address/0x3120ca68758a380ad74487e7a84066680e063c3e#code) recovers the attestation with ECDSA and creates the wrapper only when the recovered address is the stored attester.
- The [owner](https://etherscan.io/address/0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f) can replace the key: the setter is owner-only and the owner is a live account without real code.
- No wrapper has been created through it yet: the [wrapper list](https://etherscan.io/address/0x3120ca68758a380ad74487e7a84066680e063c3e#readContract) is empty at this block.

## Reviewer notes

### Mechanism

createWrapperWithCoreAttestation (lines 117-154) calls _requireCreatorCoreAttestation (lines 273-304), then deploys the wrapper. That check rebuilds the digest and, at lines 306-333, requires an approved implementation codehash, an approved creator proxy codehash, an unexpired deadline, a 65-byte signature, and a recovery by _recover (line 373) equal to the stored creatorCoreAttester (line 332); anything else reverts CreatorAttestationInvalid (line 303). The key is one address in storage (line 38), written only by setCreatorCoreAttester (lines 162-166), onlyOwner and with no delay. createWrapper (lines 94-115) needs no signature: it requires the creator's own codehash to be approved (line 226), and setCreatorCodehashApproval (lines 168-172) approves one. At the block the attester is 0xc8C0...6D2E (no code, nonce 0) and the owner is 0x0f94...B58f (a 7702 delegation, nonce 7,043); the owner's transaction at block 25,849,615 (0x2fc7d269...) set the attester and its transaction at 25,840,779 (0xe111665e...) approved a lineage. No wrapper exists yet: allWrappersLength is 0 and the factory nonce is 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature checked again after another party relied on it: the attestation is checked in the same call that creates the wrapper (lines 133-143); nothing is held between steps.
- Ruled out: An ERC-1271 path: _recover (lines 361-374) calls ecrecover only, only 65-byte signatures are accepted (line 320), and no isValidSignature selector is in the code.
- Ruled out: A fixed or capped gas amount: _recover uses Solidity's ecrecover builtin and passes it no literal gas.
- Ruled out: A key nobody can replace: setCreatorCoreAttester (lines 162-166) is onlyOwner and the owner is a live key (nonce 7,043) that called this factory three times in 90 days.
- Ruled out: A path closed for good: the attester is set and an implementation and creator proxy codehash are approved, all in the 90 days before the block.
- Ruled out: The attester already holding real code: it holds none and has never sent a transaction (nonce 0); a key that never sent is presumed live.
- Ruled out: Wrapper creation stopping altogether: createWrapper (lines 94-115) needs no signature, only an approved creator codehash, which setCreatorCodehashApproval adds.
- Ruled out: The act staying open to the attester by a direct call: it cannot create a wrapper itself without the same signature, so this is a stored-key notice, not a lost signed shortcut.
- Ruled out: The owner's 7702 delegation: not real code; a delegation still recovers, and its onlyOwner calls do not use ecrecover.
- Ruled out: Funds: the factory holds no ETH and the signed path moves no money; withdrawFees (lines 205-213) sends any balance to feeRecipient.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
