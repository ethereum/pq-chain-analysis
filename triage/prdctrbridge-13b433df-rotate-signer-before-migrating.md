---
id: prdctrbridge-13b433df-rotate-signer-before-migrating
format: 2
title: Bridge authors must replace their keys before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until an author's account takes real code; a majority of the authors can replace that key.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26681991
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
impact: liveness
action: Replace an author's key with addAuthor and removeAuthor before that author's account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: project/contracts/PRDCTRBridge.sol
  line: 884
  has: "t1AddressToId[ecrecover(msgHash, v, r, s)]"
  says: each confirmation is recovered with ECDSA and looked up in the stored author list
  for: [what, evidence-1, justification]
- id: quorum
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: project/contracts/PRDCTRBridge.sol
  line: 889
  has: "required = (numActiveAuthors / 2) + 1;"
  says: half the active authors plus one must confirm
  for: [what, evidence-1]
- id: lower-verify
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: project/contracts/PRDCTRBridge.sol
  line: 863
  has: "_verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);"
  says: every payout is checked against the author confirmations in its proof
  for: [what, evidence-1]
- id: claim
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: project/contracts/PRDCTRBridge.sol
  lines: [214, 219]
  has: "IERC20(token).safeTransfer(recipient, amount);"
  says: claimLower pays the recipient after the proof is checked
  for: [what]
- id: add
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: project/contracts/PRDCTRBridge.sol
  line: 194
  has: "_verifyConfirmations(false, _toAddAuthorProofHash(t1PubKey, t2PubKey, expiry, t2TxId), confirmations);"
  says: addAuthor needs the author majority
  for: [what, evidence-2, justification, action]
- id: remove
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: project/contracts/PRDCTRBridge.sol
  line: 519
  has: "_verifyConfirmations(false, _toRemoveAuthorProofHash(t2PubKey, t1PubKey, expiry, t2TxId), confirmations);"
  says: removeAuthor needs the author majority
  for: [what, evidence-2, justification, action]
- id: upgrade
  source: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  file: project/contracts/PRDCTRBridge.sol
  line: 775
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: only the owner can upgrade the bridge
  for: [upgradeable, admin, evidence-3]
- id: owner
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: owner()(address)
  is: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  says: the owner that can upgrade the bridge
  for: [admin, evidence-3]
- id: authors
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: numActiveAuthors()(uint256)
  is: "5"
  says: five authors are active, so a payout needs three confirmations
  for: [evidence-3]
- id: paused
  call: "0x13b433df4627e684acbedbb93175cbfd13c7ee59"
  fn: paused()(bool)
  is: "false"
  says: the bridge is not paused at the block
  for: [evidence-3]
- id: no-1271
  bytecode: "0xbb4770a8cc859303a02e94149f356f3cfa345094"
  has: "1626ba7e"
  absent: true
  says: the bridge code holds no ERC-1271 selector
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge pays out tokens sent back from its other network only when more than half of its active authors sign the payout with ECDSA. An author whose account takes real code stops counting until the authors replace its key; an EIP-7702 delegation keeps working.

## Evidence

- [_recoverAuthorId](https://etherscan.io/address/0xbb4770a8cc859303a02e94149f356f3cfa345094#code) matches each ECDSA-recovered address with the authors; a payout needs half the active ones plus one.
- [addAuthor and removeAuthor](https://etherscan.io/address/0xbb4770a8cc859303a02e94149f356f3cfa345094#code) change the authors when the same majority confirms.
- [At the block](https://etherscan.io/address/0x13b433df4627e684acbedbb93175cbfd13c7ee59#readProxyContract) the bridge is not paused and has five active authors; its owner can upgrade it.

## Reviewer notes

### Mechanism

claimLower (214-221) goes through _processLower, which calls _verifyConfirmations(true, ...) (863). _recoverAuthorId runs ecrecover and looks the result up in t1AddressToId (884); a payout needs numActiveAuthors / 2 + 1 authors (889). An author with real code recovers nothing and maps to id 0, which is no author. addAuthor (194) and removeAuthor (519) change the set under the same majority.

### Checks

- eth_getCode at block 26,681,991: 141 bytes
- EIP-1967 implementation slot at block 26,681,991: 0xbb4770a8cc859303a02e94149f356f3cfa345094
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,681,991: 0xe7bb721a15a75dbf144445c96651c95fcee3dc2b
- Sourcify for 0x13b433df4627e684acbedbb93175cbfd13c7ee59: verified, name ParkERC1967Proxy
- Sourcify for 0xbb4770a8cc859303a02e94149f356f3cfa345094: verified, name PRDCTRBridge
- value at block 26,681,991: 0.00 ETH + 0 priced tokens = $0
- The same contract and lines as the bridge 0x7a47cf8f, whose card is prdctrbridge-7a47cf8f; that proxy runs another deployment of the code.
- The proxy had code at block 26,660,000 and none at 26,650,000, so it is newer than the study's block. #3909 removed the entry of its implementation, 0xbb4770a8, as not used on its own.
- Covered by the amended EIP-8151, like the sibling card: the authors replace the key.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26681991; found by #4340, a live contract running code that had been removed as not used on its own.
