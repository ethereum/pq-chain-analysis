---
id: prdctrbridge-7a47cf8f-signer-quorum
format: 2
title: "Bridge pays out on three of five authors' forgeable ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Three forged author keys release the tokens held; the owner account can upgrade the contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228"
  name: "PRDCTRBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228#code
  proxy_of: "0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
value:
  usd: 10
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge so that a payout also needs a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 884
  has: "t1AddressToId[ecrecover(msgHash, v, r, s)]"
  says: "each confirmation is recovered with ECDSA and looked up in the stored author list"
  for:
  - evidence-1
  - what
- id: "quorum"
  source: "0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 889
  has: "required = (numActiveAuthors / 2) + 1;"
  says: "half the active authors plus one must confirm"
  for:
  - evidence-1
  - what
- id: "lower-verify"
  source: "0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 863
  has: "_verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);"
  says: "every lower is checked against the author confirmations in its proof"
  for:
  - evidence-1
- id: "lower-signed"
  source: "0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 956
  has: "authorId = _recoverAuthorId(msgHash, confirmationsOffset, confirmationsIndex);"
  says: "for a lower even the first confirmation is a recovered signature, not the caller"
  for:
  - evidence-1
- id: "pause-guard"
  source: "0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 214
  has: "external whenNotPaused nonReentrant"
  says: "claimLower runs only while the bridge is not paused"
  for:
  - evidence-2
- id: "pause-fn"
  source: "0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 295
  has: "function pause() external onlyOwner whenNotPaused {"
  says: "the owner pauses the bridge"
  for:
  - evidence-2
- id: "upgrade"
  source: "0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 775
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: "the owner can upgrade the bridge"
  for:
  - evidence-2
  - justification
  - action
- id: "paused"
  call: "0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228"
  fn: "paused()(bool)"
  args: []
  is: "false"
  says: "the bridge is not paused at the block"
  for:
  - evidence-2
- id: "claim"
  source: "0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf"
  file: "project/contracts/PRDCTRBridge.sol"
  lines: [214, 219]
  has: "IERC20(token).safeTransfer(recipient, amount);"
  says: "claimLower pays the lower's recipient after _processLower checks the proof"
  for:
  - what
- id: "numactive"
  call: "0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228"
  fn: "numActiveAuthors()(uint256)"
  args: []
  is: "5"
  says: "5 authors are active, so a payout needs 3 confirmations"
  for:
  - what
- id: "owner"
  call: "0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228"
  fn: "owner()(address)"
  args: []
  is: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  says: "the owner who can pause, unpause and upgrade the bridge"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- prdctrbridge-7a47cf8f-rotate-signer-before-migrating
---

## What happens

This bridge pays tokens sent back from its other network when more than half of its active authors, three of five, sign the payout with ECDSA. A quantum attacker who derives three keys can pay itself what the bridge holds.

## Evidence

- [_recoverAuthorId](https://etherscan.io/address/0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf#code) matches each ECDSA-recovered address with the authors; a payout needs half the active ones plus one.
- [At the block](https://etherscan.io/address/0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228#readProxyContract) the bridge is not paused and has 5 active authors; its owner can pause it or upgrade it.

## Reviewer notes

### Mechanism

claimLower (lines 214-221), relayerLower and revertLower go through _processLower, which calls _verifyConfirmations(true, ...) (863). For a lower every confirmation is a 65-byte signature (954-957); _recoverAuthorId (866-885) runs ecrecover and looks the result up in t1AddressToId. The payout needs numActiveAuthors / 2 + 1 distinct active authors (889). addAuthor (186-205) and removeAuthor (507-534) change the set under the same majority, where the sending author counts without a signature (960); removeAuthor refuses at 4 or fewer active authors (521). The owner can pause, unpause and upgrade (295, 555, 775) but cannot change authors otherwise. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner.

### Checks

- eth_getCode at block 26,700,000: 141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xe7bb721a15a75dbf144445c96651c95fcee3dc2b
- Sourcify for 0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228: verified, name UUPSProxy
- Sourcify for 0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf: verified, name PRDCTRBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $10
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

### Questions

- Is the implementation 0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf upgradeable? The tool did not follow its upgrade path (cannot tell which _authorizeUpgrade is the most derived); upgradeable says yes until a person reads it.
