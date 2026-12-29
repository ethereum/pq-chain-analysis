---
id: prdctrbridge-7a47cf8f-rotate-signer-before-migrating
format: 2
title: "A bridge's tokens lock if three of its five authors take real code"
status: confirmed
severity: HIGH
justification: "Holders can't make an author vouch; once three move, tokens sent back never pay out unless the live owner upgrades."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228'
  name: PRDCTRBridge
  code: verified
  code_url: https://etherscan.io/address/0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf#code
  proxy_of: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe7bb721a15a75dbf144445c96651c95fcee3dc2b'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Replace an author's key with addAuthor and removeAuthor before that author's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 884
  has: t1AddressToId[ecrecover(msgHash, v, r, s)]
  says: each confirmation is recovered with ECDSA and looked up in the stored author list
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 889
  has: required = (numActiveAuthors / 2) + 1;
  says: half the active authors plus one must confirm
  for:
  - evidence-1
  - what
- id: lower-verify
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 863
  has: _verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);
  says: every lower is checked against the author confirmations in its proof
  for:
  - evidence-1
  - what
- id: lower-signed
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 956
  has: authorId = _recoverAuthorId(msgHash, confirmationsOffset, confirmationsIndex);
  says: for a lower even the first confirmation is a recovered signature, not the caller
  for:
  - evidence-1
  - what
- id: claim
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  lines:
  - 214
  - 219
  has: IERC20(token).safeTransfer(recipient, amount);
  says: claimLower pays the lower's recipient after _processLower checks the proof
  for:
  - what
- id: add
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 194
  has: _verifyConfirmations(false, _toAddAuthorProofHash(t1PubKey, t2PubKey, expiry, t2TxId), confirmations);
  says: addAuthor needs the author majority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-new
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 198
  has: _addNewAuthor(t1Address, t2PubKey);
  says: addAuthor stores a new author key
  for:
  - action
  - evidence-2
- id: remove
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 519
  has: _verifyConfirmations(false, _toRemoveAuthorProofHash(t2PubKey, t1PubKey, expiry, t2TxId), confirmations);
  says: removeAuthor needs the author majority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-min
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 521
  has: if (numActiveAuthors <= MIN_AUTHORS) revert NotEnoughAuthors();
  says: removeAuthor refuses when 4 or fewer authors are active
  for:
  - notes
- id: sender
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 960
  has: authorId = t1AddressToId[msg.sender];
  says: outside lowers the sending author counts as the first confirmation
  for:
  - evidence-2
- id: owner-revert
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  lines:
  - 545
  - 548
  has: _processLower(token, amount, recipient, lowerId, t2Sender, t2Timestamp, lowerProof);
  says: the owner's revertLower still checks the author confirmations
  for:
  - notes
- id: pause-guard
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 214
  has: external whenNotPaused nonReentrant
  says: claimLower runs only while the bridge is not paused
  for:
  - evidence-3
- id: pause-fn
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 295
  has: function pause() external onlyOwner whenNotPaused {
  says: the owner pauses the bridge
  for:
  - evidence-3
- id: upgrade
  source: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  file: project/contracts/PRDCTRBridge.sol
  line: 775
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the bridge
  for:
  - evidence-3
- id: paused
  call: '0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - evidence-3
- id: numactive
  call: '0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228'
  fn: numActiveAuthors()(uint256)
  args: []
  is: '5'
  says: 5 authors are active, so a payout needs 3 confirmations
  for:
  - evidence-3
- id: owner
  call: '0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228'
  fn: owner()(address)
  args: []
  is: '0xe7bb721a15a75dbf144445c96651c95fcee3dc2b'
  says: the owner who can pause, unpause and upgrade the bridge
  for:
  - evidence-3
- id: owner-code
  code: '0xe7bb721a15a75dbf144445c96651c95fcee3dc2b'
  is: contract
  says: the owner is a contract account (a multisig proxy), not empty or zero
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  has: 1626ba7e
  absent: true
  says: the bridge code holds no ERC-1271 selector
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf'
  has: 630b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - notes
- id: "prd-held"
  call: "0xc84782858b7bef5d25182dbac956a6aa463aefe5"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228"]
  is: "5010005500000000000"
  says: "the bridge holds 501,000,550 PRD (10 decimals)"
  for: [what, evidence-2, notes]
- id: "upgrade-run"
  call: "0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228"
  data: "0x4f1ef286000000000000000000000000b0517f1fd9e439d5119e0fae1053c8b882ec36bf00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  is: "0x"
  says: "the owner Safe can change the bridge's code"
  for: [justification, action, evidence-3, notes]
- id: "upgrade-other"
  call: "0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228"
  data: "0x4f1ef286000000000000000000000000b0517f1fd9e439d5119e0fae1053c8b882ec36bf00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x118cdaa7"
  says: "another account cannot"
  for: [notes]
- id: "safe-threshold"
  call: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that needs two of its four owners"
  for: [justification, notes]
- id: safe-owners
  call: "0xe7bb721a15a75dbf144445c96651c95fcee3dc2b"
  fn: "getOwners()(address[])"
  is: ["0x15b53fda9f42305df64f9b7c94c2b1036b98a7a7", "0xabffa57dc3b4d6916fde1afc64ec1c8c181a8d5e", "0x1ab9be0ab65afc9584acf1e5dc2b57240c89a83c", "0x363ebc4861e477ecbd98855b842ebe391d287dc8"]
  says: "the Safe has 4 owners"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r7-7a47cf8f-r, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Confirmed PQ-17 (PRDCTRBridge): the author majority signs and is live; the refuter agreed and the
    card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source settles it: lowers need (active/2)+1 ecrecover'd authors (884, 889, 956), addAuthor/removeAuthor rotate keys under that majority (194, 519); node: not paused, 5 active."
  claims: "18e3428a3df69f7ac418c0e79099e45d8da43e7628d97692065bd434ad1296a0"
- who: "skylenet:T-01a2bf21-c5ae-76ea-aa91-eafe6e56c8b3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimLower recovers ECDSA author signatures and pays with no caller gate; rotation needs that majority and the owner Safe can upgrade, so three of five authors taking code locks 501M PRD."
  claims: "52cd452f4d8d30bc02a202ccb05bc2cf0f8beaec7f02de6c81d75a8c79e412df"
related:
- prdctrbridge-7a47cf8f-signer-quorum
---

## What happens

This bridge pays tokens sent back from its other network only when three of its five active authors sign with ECDSA. If three take real code first, the 501 million PRD it holds stay until the owner upgrades. Whoever brings the payout can't make an author vouch.

## Evidence

- [_recoverAuthorId](https://etherscan.io/address/0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf#code) matches each ECDSA-recovered address with the authors; a payout needs half the active ones plus one.
- [claimLower](https://etherscan.io/address/0xb0517f1fd9e439d5119e0fae1053c8b882ec36bf#code) pays the recipient only after that check; the bridge held 501,000,550 PRD at the block.
- [The bridge](https://etherscan.io/address/0x7a47cf8fa87bd6c7733c9b25d24bfdb8cd8e2228#code) can be upgraded by its owner, a 2-of-4 Safe; another account is refused.

## Reviewer notes

### Mechanism

claimLower (lines 214-221), relayerLower and revertLower go through _processLower, which calls _verifyConfirmations(true, ...) (863). For a payout every confirmation is a 65-byte signature (954-957); _recoverAuthorId (866-885) runs ecrecover and looks the result up in t1AddressToId. The payout needs numActiveAuthors / 2 + 1 = 3 distinct active authors (889). An author with real code maps to id 0, never an author. addAuthor (186-205) and removeAuthor (507-534) change the set under the same majority.

Who loses: whoever sent tokens to the other network and is owed them back. claimLower has no gate on its sender, the authors only sign, and no direct call replaces one: unfixed third-party (patterns.md, PQ-17). PRD isn't priced, so the card's value is 0.

Rated HIGH: the tokens would lock for good, and an upgrade by a live owner prevents it. The census confirmed this reading on #6005 (2026-12-28).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for authors with code: neither form of its selector is in the implementation's code.
- Ruled out: another way out: the owner's revertLower after three days still runs _processLower (545-548).
- Ruled out: a signature that dies with its author: the signed hash covers only the payout data (917-919), so the other authors can confirm it again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: users lose and can't make a signer vouch (#6011).
- 2026-12-28: the owner Safe's owners are now read (#6034).
