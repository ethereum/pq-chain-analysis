---
id: hypersnapbridge-49b5a631-owner-key
format: 2
title: Hypersnap bridge mints its token on roots signed by one ECDSA owner key
status: confirmed
severity: MEDIUM
justification: One forged owner key signs a root that mints any amount; the same key's upgrade path can move it to another scheme.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x49b5a631f54927c0007232844f06fe18cbf69786"
  name: "HypersnapBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x49b5a631f54927c0007232844f06fe18cbf69786#code
  proxy_of: "0xe9a747d64790d3ed0b647455b2f7503636f5e98a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x32d1550efcf63edd8f570b8418ac7c21fc6785e8"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to verify claim roots and upgrades with a post-quantum scheme.
evidence_level: source
checks:
- id: recover
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  line: 194
  has: if (digest.recover(ownerSig) != ownerAddress) revert BadOwnerSignature();
  says: claim recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  line: 229
  has: function rotateOwner
  says: rotateOwner changes the signer
  for:
  - notes
- id: signer
  call: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  fn: ownerAddress()(address)
  is: '0x32d1550efcf63edd8f570b8418ac7c21fc6785e8'
  says: The signer it keeps in storage is 0x32d1550efcf63edd8f570b8418ac7c21fc6785e8 at the block
  for:
  - what
  - notes
  - admin
- id: notpaused
  call: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  fn: pauseExpiry()(uint64)
  is: '0'
  says: no pause is in force at the block, so claim runs
  for:
  - notes
- id: mint
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  line: 218
  has: _mint(recipient, amount);
  says: a claim proven against the signed root mints the token to the leaf's recipient
  for:
  - what
  - evidence-2
  - justification
- id: proof
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  line: 213
  has: if (!MerkleProof.verifyCalldata(merkleProof, latestRoot, leaf)) {
  says: the claim is checked against the root the owner key signed
  for:
  - what
  - evidence-2
- id: upgrade
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  line: 286
  has: if (digest.recover(ownerSig) != ownerAddress) revert BadOwnerSignature();
  says: an upgrade is proposed with the same owner key's signature
  for:
  - evidence-3
  - justification
  - action
- id: delay
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  line: 71
  has: uint64 public constant UPGRADE_DELAY  = 48 hours;
  says: a proposed upgrade waits 48 hours
  for:
  - evidence-3
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim mints only on a root advanced by digest.recover(ownerSig)==ownerAddress (line 194) and proposeUpgrade takes the same key (286); pauseExpiry=0, so the signed path is live"
  claims: "b9f240b32e0016b6fb7525e09e237f8977aaedbae713732b90c4606a82073263"
related: []
---

## What happens

This bridge's token is minted to a recipient on proof of a lock against a Merkle root that one owner key signs with ECDSA; the same key signs upgrades. A quantum attacker who derives the owner key can sign a root of its own and mint any amount of the token, or propose its own upgrade.

## Evidence

- [claim](https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code) accepts a new root only if ECDSA recovers the stored owner address from its signature.
- It then [mints the token](https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code) to the recipient of a leaf proven against that root.
- [proposeUpgrade](https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code) takes the same owner signature and starts a 48-hour delay.

## Reviewer notes

### Mechanism

Proxy 0x49b5a631 runs HypersnapBridge 0xe9a747d6, an upgradeable ERC-20. claim (173-220, any caller, whenNotPaused) accepts a newer root when digest.recover(ownerSig) equals ownerAddress (194), checks the lock leaf against latestRoot (213) and mints amount to recipient (218). rotateOwner, proposeUpgrade (271-), cancelUpgrade and pause are all authorised by the same owner key's signature; an upgrade executes after UPGRADE_DELAY (48 hours), and a pause lasts 72 hours. pauseExpiry is 0 at the block, so no pause is in force and claim is live. The owner key is described as threshold-derived, one secp256k1 key to the contract. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade, which the owner key itself proposes.

### Checks

- eth_getCode at block 26,600,000: 176 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xe9a747d64790d3ed0b647455b2f7503636f5e98a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: no answer
- the verified source of 0xe9a747d64790d3ed0b647455b2f7503636f5e98a can upgrade: proposeUpgrade in HypersnapBridge writes the implementation without _authorizeUpgrade
- Sourcify/Blockscout for 0x49b5a631f54927c0007232844f06fe18cbf69786: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xe9a747d64790d3ed0b647455b2f7503636f5e98a: verified, name HypersnapBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): admin set to the owner key that authorises upgrades, pause state read; MEDIUM kept, confirmed.
