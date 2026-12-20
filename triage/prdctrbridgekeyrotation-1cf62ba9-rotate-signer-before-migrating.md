---
id: prdctrbridgekeyrotation-1cf62ba9-rotate-signer-before-migrating
format: 2
title: PRDCTRBridgeKeyRotation helper waits unused with author-signed payouts
status: candidate
severity: INFORMATIONAL
justification: A key-rotation helper for the bridge, deployed unused; the author notice begins when it is activated.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6"
  name: "PRDCTRBridgeKeyRotation"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Rotate affected T2 keys with this helper before activating, and plan the authors' key rotation.
evidence_level: source
checks:
- id: rotate
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridgeKeyRotation.sol
  line: 44
  has: function rotateAuthorT2Keys(bytes32[] calldata oldT2PubKeys, bytes32[] calldata newT2PubKeys) external onlyOwner {
  says: the helper rewrites authors' T2 public keys in one owner-only transaction
  for: [evidence-1, action]
- id: temporary
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridgeKeyRotation.sol
  line: 7
  has: '* @dev TEMPORARY implementation. Remove once the affected authors'' T2 keys have been rotated.'
  says: the code calls itself a temporary implementation, to be used through a proxy upgrade and removed
  for: [evidence-1, notes]
- id: recover
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridge.sol
  line: 884
  has: t1AddressToId[ecrecover(msgHash, v, r, s)]
  says: each confirmation is recovered with ECDSA and looked up among the stored author addresses
  for: [evidence-2, what]
- id: no1271
  bytecode: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 (no 0x1626ba7e)
  for: [evidence-2, what]
- id: quorum
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridge.sol
  line: 889
  has: required = (numActiveAuthors / 2) + 1;
  says: a majority of the active authors must confirm
  for: [what]
- id: lower
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridge.sol
  line: 863
  has: _verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);
  says: every lower claim is checked against the author confirmations in its proof
  for: [what]
- id: open-submit
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridge.sol
  line: 214
  has: function claimLower(bytes calldata lowerProof) external whenNotPaused nonReentrant {
  says: 'claimLower has no caller check: anyone can submit a proof'
  for: [what]
- id: claim-pay
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridge.sol
  line: 219
  has: IERC20(token).safeTransfer(recipient, amount);
  says: claimLower pays the recipient named in the proof
  for: [what]
- id: add
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridge.sol
  line: 194
  has: _verifyConfirmations(false, _toAddAuthorProofHash(t1PubKey, t2PubKey, expiry, t2TxId), confirmations);
  says: addAuthor adds an author once the current authors confirm it
  for: [evidence-2, action, justification]
- id: remove
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridge.sol
  line: 519
  has: _verifyConfirmations(false, _toRemoveAuthorProofHash(t2PubKey, t1PubKey, expiry, t2TxId), confirmations);
  says: removeAuthor revokes an author once the current authors confirm it
  for: [evidence-2, action, justification]
- id: upgrade
  source: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  file: project/contracts/PRDCTRBridge.sol
  line: 775
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can change the code
  for: [action]
- id: noauthors
  call: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  fn: numActiveAuthors()(uint256)
  is: 0
  says: 'no author is registered: initialize was never called on this deployment'
  for: [evidence-3, justification, what]
- id: noowner
  call: '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for: [evidence-3, what]
- id: nofunds
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6'
  is: 0
  says: the bridge holds no USDC; its ETH, PRD, USDT and WETH balances also read 0 at the block
  for: [evidence-3]
- id: deploy
  tx: '0xdf415b99451068e52f1a7826a36a0bafed95ff810cfc065c634b4895054f77e6'
  ok: true
  says: its creation transaction succeeded
  for: [notes]
- id: proxy-slot
  storage: '0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  says: the live bridge proxy still runs the older implementation, so this helper is not yet in use
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for: [what]
sources:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related:
- prdctrbridge-51368168-rotate-signer-before-migrating
- prdctrbridge-bb4770a8-rotate-signer-before-migrating
- prdctrbridge-7a47cf8f-rotate-signer-before-migrating
---

## What happens

This unused deployment is the bridge's code plus an owner-only helper that rewrites authors' T2 keys in one transaction. Payouts and roots wait on the authors' ECDSA signatures; as deployed nobody is an author, so nothing moves; once activated, an author's account taking real code stops payouts.

## Evidence

- [rotateAuthorT2Keys](https://etherscan.io/address/0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6#code) rewrites authors' T2 keys in one owner-only transaction; the code calls itself a temporary implementation.
- [_verifyConfirmations](https://etherscan.io/address/0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6#code) recovers each confirmation with ECDSA against the stored authors; the code has no ERC-1271 path.
- [numActiveAuthors() and owner()](https://etherscan.io/address/0x1cf62ba9672233b9b2f0a441f2b91bf7883a80a6#readContract) read 0 and the zero address at the block: initialize was never called.

## Reviewer notes

### Mechanism

The contract inherits PRDCTRBridge unchanged and adds rotateAuthorT2Keys, an owner-only batch that replaces authors' T2 public keys and releases the old ones; its own comment (line 7) calls it a temporary implementation to be set with upgradeToAndCall and removed after the rotation. The inherited bridge flow is the live bridge's: claimLower (any caller) takes a lower proof and _verifyConfirmations recovers every signature with ecrecover (line 884), mapping it through t1AddressToId; publishRoot, addAuthor and removeAuthor count the sending author without a signature (line 960); the call succeeds at numActiveAuthors/2 + 1 confirmations (line 889). The owner, set by initialize (Ownable2Step), can upgrade (UUPS, line 775). As deployed initialize was never called: numActiveAuthors 0, nextAuthorId 0, owner the zero address.

### Checks

- Header facts: this address alone, at block 26,660,000; the scaffold read its EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty, so it is not a proxy and nothing runs through it.
- Not in use: its one inbound transaction is its creation (Etherscan txlist for the address); it holds no ETH, PRD, USDC, USDT or WETH at the block, and the live bridge proxy 0x7a47cf8f still points at implementation 0xb0517f1f (proxy-slot).
- Ruled out: erc1271: no 0x1626ba7e in the code (no1271).
- Ruled out: signature-rechecked, as for the family's live cards: a lower is checked in the call that pays it and a failed claim leaves it unused, so a migrated author voids nothing the author set cannot redo.
- Code hash at the block: 0x9192711840f7b49356db963a4b0acb904c0f3e880b057de75d8ef7017c01e4e9; distinct from both bridge deployments of the same day.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: filed by parithosh:01a25f3a-cd7a from #3844's scan (#3866); read at the block and written from the family's settled cards.
