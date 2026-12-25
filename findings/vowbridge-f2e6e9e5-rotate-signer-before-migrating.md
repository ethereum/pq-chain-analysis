---
id: vowbridge-f2e6e9e5-rotate-signer-before-migrating
format: 2
title: Bridge authors must rotate their keys before moving to real code
status: confirmed
severity: HIGH
justification: "If the signers' accounts take real code, users' money stays locked unless a new set or an upgrade comes first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2e6e9e5b35a951b003bb560e66377e685a4718c'
  name: VOWBridge
  code: verified
  code_url: https://etherscan.io/address/0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9#code
  proxy_of: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  copies: 2
  family: bd404d7a8e35d74d1298d4ce2ed8f03b
  upgradeable: 'yes'
  admin: '0xcba20d1624005491a015ee41c56aaf9918ef8159'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 23
impact: funds-locked
unfixed: third-party
action: Add a new key with addAuthor, then remove the old one with removeAuthor, before an author's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 552
  has: '? t1AddressToId[ecrecover(ethSignedPrefixMsgHash, v, r, s)]'
  says: each confirmation is recovered with ecrecover and mapped to a stored author id
  for:
  - evidence-1
  - justification
  - what
- id: lower
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 305
  has: _verifyConfirmations(true, lowerHash, proof[LOWER_DATA_LENGTH:]);
  says: claimLower verifies the authors' signatures on the lower proof
  for:
  - evidence-1
  - what
- id: release
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 306
  has: _releaseFunds(token, amount, recipient);
  says: after the confirmations pass, claimLower pays the proof's recipient
  for:
  - evidence-1
  - what
  - whose
- id: root
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 233
  has: _verifyConfirmations(false, keccak256(abi.encode(rootHash, expiry, t2TxId)), confirmations);
  says: publishRoot requires the authors' confirmations
  for:
  - what
- id: quorum
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 469
  has: required -= (required * 2) / 3;
  says: the confirmations required are the active authors minus two thirds rounded down, a third rounded up
  for:
  - what
- id: sender
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 494
  has: authorId = t1AddressToId[msg.sender];
  says: on roots and author changes the sender's own author id counts without a signature
  for:
  - what
- id: add
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 179
  has: _verifyConfirmations(false, keccak256(abi.encode(t1PubKey, t2PubKey, expiry, t2TxId)), confirmations);
  says: addAuthor adds an author key once the authors' quorum confirms
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 217
  has: _verifyConfirmations(false, keccak256(abi.encode(t2PubKey, t1PubKey, expiry, t2TxId)), confirmations);
  says: removeAuthor removes an author once the authors' quorum confirms
  for:
  - action
  - evidence-2
  - justification
- id: minauth
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 208
  has: if (numActiveAuthors <= MINIMUM_NUMBER_OF_AUTHORS) revert NotEnoughAuthors();
  says: removeAuthor reverts unless more than four authors are active
  for:
  - action
  - evidence-2
- id: liftfrom
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 246
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: users lift their own tokens into the bridge
  for:
  - whose
- id: impl
  storage: '0xf2e6e9e5b35a951b003bb560e66377e685a4718c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  says: the proxy runs the VOWBridge implementation read here
  for:
  - what
- id: lowering-on
  call: '0xf2e6e9e5b35a951b003bb560e66377e685a4718c'
  fn: loweringEnabled()(bool)
  args: []
  is: 'true'
  says: claimLower is switched on at the block
  for:
  - what
- id: authors-on
  call: '0xf2e6e9e5b35a951b003bb560e66377e685a4718c'
  fn: authorsEnabled()(bool)
  args: []
  is: 'true'
  says: publishRoot, addAuthor and removeAuthor are switched on at the block
  for:
  - what
- id: owner
  call: '0xf2e6e9e5b35a951b003bb560e66377e685a4718c'
  fn: owner()(address)
  args: []
  is: '0xcba20d1624005491a015ee41c56aaf9918ef8159'
  says: the owner who can toggle the paths and upgrade
  for:
  - notes
- id: ownercode
  code: '0xcba20d1624005491a015ee41c56aaf9918ef8159'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: rootlog
  logs: '0xf2e6e9e5b35a951b003bb560e66377e685a4718c'
  topic: '0x43c04551f5c228dcd139615dac0f9d231bcca473808592eea9a62a8504eaf963'
  from: 26438219
  to: 26438219
  min: 1
  says: authors published a root at block 26,438,219
  for:
  - evidence-3
- id: no1271
  bytecode: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no1271b
  bytecode: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  has: 2c4d74fc
  absent: true
  says: nor the selector shifted left one bit
  for:
  - notes
- id: lowerguard
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 286
  has: function claimLower(bytes calldata proof) external onlyWhenLoweringEnabled lock {
  says: claimLower runs only while lowering is enabled
  for:
  - what
- id: rootguard
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 231
  has: ) external onlyWhenAuthorsEnabled onlyWithinCallWindow(expiry) {
  says: publishRoot runs only while authors are enabled
  for:
  - what
- id: toggle
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 157
  has: function toggleLowering(bool state) external onlyOwner {
  says: the owner can switch lowering off and on
  for:
  - notes
- id: upgrade
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 408
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner authorises upgrades
  for:
  - notes
- id: firstsig
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 490
  has: authorId = _recoverAuthorId(ethSignedPrefixMsgHash, confirmationsOffset, confirmationsIndex);
  says: for lowers the first confirmation is recovered from a signature
  for:
  - notes
- id: regen
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 312
  has: For unclaimed lowers, if the confirmations required exceed those provided then the proof must be regenerated
  says: a lower proof short of confirmations is regenerated by T2
  for:
  - notes
- id: locked
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: contracts/VOWBridge.sol
  line: 92
  has: _disableInitializers();
  says: the implementation disables its own initializers
  for:
  - notes
- id: setter
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: 'contracts/VOWBridge.sol'
  lines: [167, 179]
  has: '_verifyConfirmations(false, keccak256(abi.encode(t1PubKey, t2PubKey, expiry, t2TxId)), confirmations);'
  says: 'addAuthor changes the authors only with the authors'' own quorum'
  for:
  - notes
- id: open-submit
  source: '0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9'
  file: 'contracts/VOWBridge.sol'
  lines: [286, 286]
  has: 'function claimLower(bytes calldata proof) external onlyWhenLoweringEnabled lock {'
  says: 'claimLower has no caller check, only a lowering switch and a lock'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f2e6e9e5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself / pattern: a real publishRoot (0xa09865b5...) reverts under EIP-8151 with nobody
    migrating, on a tight sender gas limit (97,077 vs 95,155 used); by patterns.md step 1 this is PQ-18 (breaks-at-activation,
    LOW: the sender raises its gas limit), which the card omits; a PQ-18 card is needed, or this row''s root issue
    is wrong; the notice''s own content (what-1..3, evidence, action) otherwise holds; the action could add that
    a new author needs an unused T2 key'
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge whose root publishing and lowered payouts need ECDSA confirmations from a third of its active
    authors, whose keys change only through addAuthor/removeAuthor: PQ-17 INFORMATIONAL, live at block 26438999.
    The refuter showed a cited publishRoot fails under EIP-8151 on the sender''s gas limit; that gas-limit failure
    belongs to the separate sender-gas-limits row of this address (settled as a question in batch 4), not to this
    card. The project name rested on a chain-name line and was dropped. Card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _recoverAuthorId maps ecrecover to t1AddressToId (VOWBridge.sol:552), no 1271 path; addAuthor/removeAuthor (179, 217, 208) rotate keys; both paths on at the block"
  claims: "ccffae3be22e112553298059ef8fbed0b9492a7267e0c46bde6282351a89c75d"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover at line 552, claimLower (286) open and always needs a recovered confirmation (490), authors change only under their own quorum (179, 217), upgrade by owner (408) named; liftfrom backs whose"
  claims: "3e6e66e48131b7e4ec30cdb898644d0b84d7617b0e57f8ef51ddadac5c05b285"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; the live admin's upgrade, or a new signer set signed in time, prevents it. The checks were re-read at the card's block."
  claims: "95206ec13a91a3fc49a8b0c33d3643a8e2e20752596328f6e944f6f45f1b1f45"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' funds lock; the live owner can upgrade and the authors' quorum can rotate; checks re-ran at the block."
  claims: "95206ec13a91a3fc49a8b0c33d3643a8e2e20752596328f6e944f6f45f1b1f45"
related: []
---

## What happens

It pays lowered funds when at least a third of its active authors sign with ECDSA; anyone submits the claim. An author with real code cannot vouch: its code does not run there; only a quorum or an upgrade replaces it, so users' payouts can stop once fewer than a third of the active authors can sign.

## Evidence

- [Each confirmation](https://etherscan.io/address/0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9#code) is recovered with ecrecover and looked up in the stored authors; claimLower pays only if enough match.
- [addAuthor and removeAuthor](https://etherscan.io/address/0x3aaaebb6a7d1725289827a475af7c2ee6d8d26a9#code) let the authors' quorum add and remove keys; removing needs over four active authors.
- [A root was published](https://etherscan.io/address/0xf2e6e9e5b35a951b003bb560e66377e685a4718c#events) at block 26,438,219.

## Reviewer notes

### Mechanism

claimLower (lines 286-309) runs only while loweringEnabled, then calls _verifyConfirmations(true, ...) (305) and _releaseFunds (306). publishRoot (226-237), addAuthor (167-190) and removeAuthor (195-221) run only while authorsEnabled, then call _verifyConfirmations(false, ...), where the sender's own author id counts without a signature (494). _verifyConfirmations recovers each 65-byte confirmation in _recoverAuthorId, maps the address through t1AddressToId (552) and counts active authors until the active count minus two thirds of it, rounded down (469). addAuthor and removeAuthor change the authors under that quorum; removeAuthor reverts with four or fewer active authors (208). The owner, an account without code at the block, can switch lowering off and on (157) and authorise upgrades (408). Amended text: claimLower takes any caller (open-submit); the author's code never runs there to vouch, and only addAuthor and removeAuthor under the authors' quorum (setter), or an upgrade, replace the set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for authors with code: the implementation's bytecode has neither 1626ba7e nor 2c4d74fc.
- Ruled out: a direct twin for claimLower: its first confirmation is recovered from a signature too (line 490); only roots and author changes count their sender (line 494).
- Ruled out: PQ-15 for claimLower: a proof short of confirmations is to be regenerated by T2 (comment, line 312), so one author migrating does not leave a user with a void claim.
- Ruled out: a sender-gas-limits issue on this address is reviewed in its own row; not folded in.
- Ruled out: an implementation used alone: the implementation disables its initializers in its constructor (line 92); this proxy points at it and published a root at block 26,438,219.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; the live admin's upgrade, or a new signer set signed in time, prevents it.
