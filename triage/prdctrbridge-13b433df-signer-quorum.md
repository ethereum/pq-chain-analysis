---
id: prdctrbridge-13b433df-signer-quorum
format: 2
title: "Prediction bridge pays out on three of five authors' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Three forged author keys release the tokens held; the owner account can upgrade the contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  name: "PRDCTRBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x13b433df4627e684acbedbb93175cbfd13c7ee59#code
  proxy_of: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
value:
  usd: 0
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
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 884
  has: "t1AddressToId[ecrecover(msgHash, v, r, s)]"
  says: "each confirmation is recovered with ECDSA and looked up in the stored author list"
  for:
  - evidence-1
  - what
- id: "quorum"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 889
  has: "required = (numActiveAuthors / 2) + 1;"
  says: "half the active authors plus one must confirm"
  for:
  - evidence-1
  - what
- id: "lower-verify"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 863
  has: "_verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);"
  says: "every payout is checked against the author confirmations in its proof"
  for:
  - evidence-1
  - what
- id: "claim"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  lines: [214, 219]
  has: "IERC20(token).safeTransfer(recipient, amount);"
  says: "claimLower is open to any account and pays the recipient after the proof is checked, so a user submits the authors' signatures"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 194
  has: "_verifyConfirmations(false, _toAddAuthorProofHash(t1PubKey, t2PubKey, expiry, t2TxId), confirmations);"
  says: "addAuthor needs the author majority"
  for:
  - evidence-2
- id: "remove"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 519
  has: "_verifyConfirmations(false, _toRemoveAuthorProofHash(t2PubKey, t1PubKey, expiry, t2TxId), confirmations);"
  says: "removeAuthor needs the author majority"
  for:
  - evidence-2
- id: "upgrade"
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: "project/contracts/PRDCTRBridge.sol"
  line: 775
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: "only the owner can upgrade the bridge"
  for:
  - evidence-3
  - justification
  - action
- id: "owner"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: "owner()(address)"
  is: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  says: "the owner that can upgrade the bridge"
  for:
  - evidence-3
  - justification
  - action
- id: "authors"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: "numActiveAuthors()(uint256)"
  is: "5"
  says: "five authors are active, so a payout needs three confirmations"
  for:
  - evidence-3
- id: "paused"
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: "paused()(bool)"
  is: "false"
  says: "the bridge is not paused at the block"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- prdctrbridge-13b433df-rotate-signer-before-migrating
---

## What happens

This bridge pays tokens sent back from its other network when more than half of its active authors, three of five, sign the payout with ECDSA. A quantum attacker who derives three keys can pay itself what the bridge holds.

## Evidence

- [claimLower](https://etherscan.io/address/0xbb4770a8cc859303a02e94149f356f3cfa345094#code) is open to any account; it pays when ECDSA-recovered authors reach half the active set plus one.
- [addAuthor and removeAuthor](https://etherscan.io/address/0xbb4770a8cc859303a02e94149f356f3cfa345094#code) replace authors only when the current author majority signs.
- [At the block](https://etherscan.io/address/0x13b433df4627e684acbedbb93175cbfd13c7ee59#readProxyContract) five authors are active and the bridge is not paused; its owner can upgrade it.

## Reviewer notes

### Mechanism

claimLower (214-221) is open to any account: a user or relayer submits the lower proof, and _processLower calls _verifyConfirmations(true, ...) (863), so every confirmation is an explicit author signature. _recoverAuthorId runs ecrecover and looks the result up in t1AddressToId (884); a payout needs numActiveAuthors / 2 + 1 authors (889). addAuthor (194) and removeAuthor (519) change the set only under the same majority, where the sending author counts as one confirmation (960). With five active authors, three migrated authors stop both payouts and replacement. The owner can pause, unpause and upgrade (295, 555, 775), but cannot change authors directly. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner.

### Checks

- eth_getCode at block 26,700,000: 141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xbb4770a8cc859303a02e94149f356f3cfa345094
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xe7bb721a15a75dbf144445c96651c95fcee3dc2b
- Sourcify for 0x13b433df4627e684acbedbb93175cbfd13c7ee59: verified, name ParkERC1967Proxy
- Sourcify for 0xbb4770a8cc859303a02e94149f356f3cfa345094: verified, name PRDCTRBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

### Questions

- Is the implementation 0xbb4770a8cc859303a02e94149f356f3cfa345094 upgradeable? The tool did not follow its upgrade path (cannot tell which _authorizeUpgrade is the most derived); upgradeable says yes until a person reads it.
