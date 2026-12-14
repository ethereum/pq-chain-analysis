---
id: mintwrapperfactory-374c7383-rotate-signer-before-migrating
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
  address: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  name: MintWrapperFactory
  code: verified
  code_url: https://etherscan.io/address/0x374c73833da44d896b37832113afe1faa3b5c2cc#code
  copies: 2
  family: 6b7598ec142adf09c0272465d56e894f
  upgradeable: 'no'
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the attester key with setCreatorCoreAttester, using an account without real code, before that key's
  account takes real code.
evidence_level: source
checks:
- id: entry
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 117
  - 132
  has: bytes calldata attestationSignature
  says: the attested creation path takes a 65-byte signature as an argument
  for:
  - what
- id: require
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 133
  - 143
  has: _requireCreatorCoreAttestation(
  says: the signature is checked before the wrapper is created
  for:
  - what
- id: recover
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  line: 377
  has: recovered = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover alone
  for:
  - evidence-1
  - what
- id: compare
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  line: 336
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored attester key
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  line: 38
  has: address public creatorCoreAttester;
  says: the attester is one address kept in storage
  for:
  - evidence-1
  - what
- id: sig65
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  line: 324
  has: if (signature.length != 65) return false;
  says: only a 65-byte ECDSA signature is accepted; no contract is asked to sign
  for:
  - evidence-1
  - what
- id: revert
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  line: 307
  has: ) revert CreatorAttestationInvalid();
  says: a failed attestation reverts the whole call
  for:
  - justification
  - what
- id: setter
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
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
- id: unsigned
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 94
  - 103
  has: MintWrapper.PhaseInput[] calldata phases ) external returns (address wrapperAddress)
  says: createWrapper takes no signature argument
  for:
  - what
- id: approved-check
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  line: 230
  has: if (!isApprovedCreatorCore(creator)) revert CreatorCoreNotApproved();
  says: the unsigned path requires the creator's own codehash to be approved
  for:
  - what
- id: approve-creator
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 168
  - 172
  has: function setCreatorCodehashApproval(bytes32 codehash, bool approved) external onlyOwner
  says: the owner approves a creator codehash directly, without an attestation
  for:
  - notes
- id: impl-approved
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  line: 321
  has: '!approvedCreatorCodehashes[implementationCodehash]'
  says: the attested path also needs an implementation codehash the owner has approved
  for:
  - notes
- id: deploy
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  line: 258
  has: MintWrapper wrapper = new MintWrapper(
  says: the factory deploys a MintWrapper contract
  for:
  - what
- id: manifold
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 388
  - 400
  has: function _isManifoldERC721Creator(address creator) private view returns (bool)
  says: a creator must answer as a Manifold ERC721 creator core
  for:
  - what
- id: withdraw
  source: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 209
  - 217
  has: function withdrawFees() external {
  says: withdrawFees sends the whole ETH balance to feeRecipient
  for:
  - notes
- id: owner
  call: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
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
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  is: 7043
  says: the owner has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
- id: not-owner
  call: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  data: '0x90ce507e000000000000000000000000c8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: an account that is not the owner cannot call the setter (OwnableUnauthorizedAccount)
  for:
  - action
  - evidence-2
- id: attester
  call: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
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
- id: attester-nonce
  nonce: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: 0
  says: the attester key has never sent a transaction
  for:
  - notes
- id: wrappers
  call: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  fn: allWrappersLength()(uint256)
  is: 0
  says: no wrapper has been created through this factory
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x374c73833da44d896b37832113afe1faa3b5c2cc'
  is: 0
  says: the factory holds no ETH at the block
  for:
  - notes
- id: no-1271
  selector: '0x374c73833da44d896b37832113afe1faa3b5c2cc'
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
- who: r-374c7383, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The MintWrapperFactory''s attested creation path recovers the signer with ecrecover and compares
    it with the stored creatorCoreAttester (0xc8c0..., no code, nonce 0); setCreatorCoreAttester is owner-only (owner
    0x0f94..., live, only a 7702 delegation) and writes that key. INFORMATIONAL, PQ-17: nothing fails unless the
    attester''s account takes real code, and the owner can replace it first. Dormant but armable: no wrapper exists
    and the path also needs an owner-approved codehash, which setCreatorCodehashApproval can add; createWrapper
    takes no signature, so only the attested path stops. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The attested creation path recovers the signer and compares it with the stored creatorCoreAttester; setCreatorCoreAttester is owner-only and the owner is a live account. PQ-17 and INFORMATIONAL fit. The path is dormant but armable, and createWrapper needs no signature, which the card states."
  claims: "ce61337eacda3701dece7e6aea3ff0f9ce183ee5852bef52ecddb12a6247413d"
related: []
---

## What happens

This factory deploys wrappers for Manifold ERC721 creator cores. One path needs an ECDSA signature that must recover to a stored attester key; if that account takes real code, the path reverts until the owner sets a new key. The other path needs no signature, and no wrapper has been created yet.

## Evidence

- The [verified source](https://etherscan.io/address/0x374c73833da44d896b37832113afe1faa3b5c2cc#code) recovers the attestation with ecrecover and requires the stored attester key.
- The [owner](https://etherscan.io/address/0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f) can replace the key: the setter is owner-only, and the owner is a live account without real code.
- No wrapper has been created through it yet: its [wrapper list](https://etherscan.io/address/0x374c73833da44d896b37832113afe1faa3b5c2cc#readContract) is empty at this block.

## Reviewer notes

### Mechanism

createWrapperWithCoreAttestation (lines 117-154) takes the attestation signature and calls _requireCreatorCoreAttestation (lines 277-308) before it deploys the wrapper. At lines 296-337 that check requires an approved implementation codehash, an unexpired deadline, a 65-byte signature, and a recovery by _recover (line 377) equal to the stored creatorCoreAttester (line 336); anything else reverts CreatorAttestationInvalid (line 307). The key is one address in storage (line 38), written by the constructor (line 68) and by setCreatorCoreAttester (lines 162-166), onlyOwner and with no delay. createWrapper (lines 94-115) needs no signature: it requires the creator's own codehash to be approved (line 230), which setCreatorCodehashApproval (lines 168-172) does. At the block the attester is 0xc8C0e35B7aecE482Fffc486FfD9A6067593c6D2E (no code, nonce 0) and the owner is 0x0f94325DCc0e118fb3454Bceff6bcd814aD2b58f, an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b, nonce 7,043. allWrappersLength is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A signature checked again after another party relied on it: the attestation is checked in the same call that creates the wrapper (lines 133-143); nothing is held between steps.
- Ruled out: An ERC-1271 path: only a 65-byte signature is accepted (line 324), _recover calls ecrecover alone (lines 365-378), and no isValidSignature selector is in the code.
- Ruled out: A fixed gas amount on the way to the recovery: _recover uses Solidity's ecrecover builtin and gives it no literal gas.
- Ruled out: A key nobody can replace: setCreatorCoreAttester (lines 162-166) is onlyOwner, the owner is live (nonce 7,043) with an EIP-7702 delegation, and a stranger's call to the setter reverts.
- Ruled out: The attester already holding real code: it holds none and has never sent a transaction (nonce 0); a key that never sent is presumed live.
- Ruled out: A path closed for good: the attested path also needs an implementation codehash the owner has approved (line 321), which setCreatorCodehashApproval (lines 168-172) adds at any time; the path is dormant, not closed.
- Ruled out: Wrapper creation stopping altogether: createWrapper (lines 94-115) needs no signature, only an approved creator codehash, which setCreatorCodehashApproval adds.
- Ruled out: The act staying open to the attester by a direct call: nothing lets the attester attest except this signature, so this is a stored-key notice, not a lost signed shortcut.
- Ruled out: Funds: the factory holds no ETH at the block, and withdrawFees (lines 209-217) sends any balance to feeRecipient.
- Ruled out: This address is not implementation code and no proxy points at it; the other address running this code is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
