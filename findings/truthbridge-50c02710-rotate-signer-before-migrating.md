---
id: truthbridge-50c02710-rotate-signer-before-migrating
format: 2
title: TruthBridge authors must be replaced before their accounts take real code
status: confirmed
severity: HIGH
justification: "If the signers' accounts take real code, users' money stays locked unless a new set or an upgrade comes first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  name: TruthBridge
  code: verified
  code_url: https://etherscan.io/address/0x965983977c29158ec53a296a6f47be145ddecc36#code
  proxy_of: '0x965983977c29158ec53a296a6f47be145ddecc36'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
value:
  usd: 44909
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Before an author's account takes real code, add a new author with fresh T1 and T2 keys, remove the old one
  and re-sign its pending proofs.
evidence_level: source
checks:
- id: recover
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: t1AddressToId[ecrecover(prefixedMsgHash, v, r, s)]
  says: each confirmation is recovered with ECDSA and looked up among the stored author addresses
  line: 562
  for:
  - evidence-1
  - what
- id: lower-explicit
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: For lowers all confirmations are explicit
  says: on a lower every confirmation is a recovered signature, the first one included
  lines:
  - 612
  - 615
  for:
  - evidence-1
  - what
- id: sender-implicit
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: authorId = t1AddressToId[msg.sender];
  says: on publishRoot, addAuthor and removeAuthor the sending author counts without a signature
  line: 618
  for:
  - notes
- id: required
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: required -= (required * 2) / 3;
  says: 'confirmations needed: active authors minus two thirds of them, rounded down (2 of 5)'
  lines:
  - 581
  - 585
  for:
  - what
- id: count-loop
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: if (validConfirmations == requiredConfirmations) return; // success
  says: only active, not yet counted authors add to the count; it succeeds on reaching the threshold
  lines:
  - 624
  - 650
  for:
  - what
- id: active5
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: numActiveAuthors()(uint256)
  is: 5
  says: the bridge has 5 active authors
  for:
  - evidence-3
  - justification
  - what
- id: checklower
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  data: '0xdf6435120000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010fdae0fafd65385e7775cf75b1398735155ef6acd200000000000000000000000000000000000000000000000001588494ce33ec3eaa32370100fcdad0dc813d6a9c2788531063c3bf0000332a01b56adfb7c2d381de058050b4a4457d2c4fcc2199c8eab1f0edc8912f6b980a704c9d952c0c3bd14fb40f17e0e13a1a57390d0eec7ae1134ffdffb4d1144418016a8b7734a6fd6f6271d028684916094ee46342eb48bab47e0698799edfa6075a747231965fb9fcd2b63069632ab062e8e3a3b5759059a02a363fce56a21475780171c4ac8fe5171ba704fc26068324cfd4be16184abccbd79694df8f0ab8f6fd8a0581c783f386c647ac7f90879b4df87b30dd8b6f90950f1fb72312e5934bcb55010000000000000000000000000000000000'
  is: '0x000000000000000000000000dae0fafd65385e7775cf75b1398735155ef6acd200000000000000000000000000000000000000000000000001588494ce33ec3e000000000000000000000000aa32370100fcdad0dc813d6a9c2788531063c3bf000000000000000000000000000000000000000000000000000000000000332a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'checkLower on the proof of claim 0x919606da: 2 confirmations required, 3 provided, valid'
  for:
  - evidence-3
  - what
- id: a6
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 6
  is: '0x4fc99d94847c563fc344ccbd61a3f9236c05940a'
  says: author id 6 has T1 address 0x4fc99d94
  for:
  - evidence-3
- id: act6
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: authorIsActive(uint256)(bool)
  args:
  - 6
  is: true
  says: author id 6 is active
  for:
  - evidence-3
- id: code6
  code: '0x4fc99d94847c563fc344ccbd61a3f9236c05940a'
  is: empty
  says: author id 6's account has no code
  for:
  - evidence-3
- id: a7
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 7
  is: '0x7d019fc9ba69a9962b907a76abb5b520c5f88ef0'
  says: author id 7 has T1 address 0x7d019fc9
  for:
  - evidence-3
- id: act7
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: authorIsActive(uint256)(bool)
  args:
  - 7
  is: true
  says: author id 7 is active
  for:
  - evidence-3
- id: code7
  code: '0x7d019fc9ba69a9962b907a76abb5b520c5f88ef0'
  is: empty
  says: author id 7's account has no code
  for:
  - evidence-3
- id: a8
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 8
  is: '0xfc3016ce598c24f2e3d8cd7d6e54e873f52f6938'
  says: author id 8 has T1 address 0xfc3016ce
  for:
  - evidence-3
- id: act8
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: authorIsActive(uint256)(bool)
  args:
  - 8
  is: true
  says: author id 8 is active
  for:
  - evidence-3
- id: code8
  code: '0xfc3016ce598c24f2e3d8cd7d6e54e873f52f6938'
  is: empty
  says: author id 8's account has no code
  for:
  - evidence-3
- id: a9
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 9
  is: '0x5530cf90bd525ff9dfc31ccb812c18d793938f99'
  says: author id 9 has T1 address 0x5530cf90
  for:
  - evidence-3
- id: act9
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: authorIsActive(uint256)(bool)
  args:
  - 9
  is: true
  says: author id 9 is active
  for:
  - evidence-3
- id: code9
  code: '0x5530cf90bd525ff9dfc31ccb812c18d793938f99'
  is: empty
  says: author id 9's account has no code
  for:
  - evidence-3
- id: a10
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 10
  is: '0x974696f196036aa45de76eedac4918f4fe6e92eb'
  says: author id 10 has T1 address 0x974696f1
  for:
  - evidence-3
- id: act10
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: authorIsActive(uint256)(bool)
  args:
  - 10
  is: true
  says: author id 10 is active
  for:
  - evidence-3
- id: code10
  code: '0x974696f196036aa45de76eedac4918f4fe6e92eb'
  is: empty
  says: author id 10's account has no code
  for:
  - evidence-3
- id: a1
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 1
  is: '0xadb107062b47aa6124b6b8c373f706480e968b1a'
  says: author id 1 was registered with a T1 address
  for:
  - notes
- id: isauth1
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: isAuthor(uint256)(bool)
  args:
  - 1
  is: false
  says: 'author id 1 is no longer an author: it was removed'
  for:
  - notes
- id: add
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: _verifyConfirmations(false, keccak256(abi.encode(t1PubKey, t2PubKey, expiry, t2TxId)), confirmations);
  says: addAuthor adds an author once the current authors confirm it
  lines:
  - 150
  - 162
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: _verifyConfirmations(false, keccak256(abi.encode(t2PubKey, t1PubKey, expiry, t2TxId)), confirmations);
  says: removeAuthor revokes an author once the current authors confirm it
  lines:
  - 178
  - 200
  for:
  - action
  - evidence-2
  - justification
- id: minset
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: if (numActiveAuthors <= MINIMUM_AUTHOR_SET) revert NotEnoughAuthors();
  says: an author can be removed only while more than 4 are active
  line: 191
  for:
  - action
  - justification
- id: t2used
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: if (t2PubKeyToId[t2PubKey] != 0) revert T2KeyInUse(t2PubKey);
  says: a new author needs a T2 key never used before
  line: 476
  for:
  - action
- id: t2fixed
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: if (t2PubKey != idToT2PubKey[id]) revert CannotChangeT2Key(idToT2PubKey[id]);
  says: a re-added author keeps its old T2 key
  line: 168
  for:
  - notes
- id: upgrade
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the bridge's code
  line: 463
  for:
  - evidence-2
- id: owner
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: owner()(address)
  is: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  says: the bridge's owner is 0x1b3ca21f...947b
  for:
  - evidence-2
- id: safe-version
  call: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - evidence-2
- id: safe-threshold
  call: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 owner signatures
  for:
  - evidence-2
- id: safe-nonce
  call: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  fn: nonce()(uint256)
  is: 723
  says: 'the owner Safe has executed 723 transactions: it is live'
  for:
  - notes
- id: no1271
  bytecode: '0x965983977c29158ec53a296a6f47be145ddecc36'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 (no 0x1626ba7e)
  for:
  - evidence-1
  - what
- id: claim-open
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: function claimLower(bytes calldata proof) external whenNotPaused nonReentrant {
  says: 'claimLower has no caller check: anyone can submit a proof'
  line: 414
  for:
  - what
- id: claim-pay
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: IERC20(token).safeTransfer(recipient, amount);
  says: claimLower pays the recipient named in the proof
  line: 417
  for:
  - what
  - whose
- id: lowered
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: hasLowered[lowerHash] = true;
  says: a lower is marked used in the same call that checks it, so a failed claim leaves it unused
  lines:
  - 538
  - 541
  for:
  - action
  - what
- id: lift-src
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: IERC20(token).safeTransferFrom(lifter, address(this), amount);
  says: lifts pull the lifting user's own tokens into the bridge
  line: 530
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  is: 44920515377
  says: the bridge holds 44,920.515377 USDC
  for:
  - whose
- id: paused
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: claims
  logs: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  topic: '0x9853e4c075911a10a89a0f7a46bac6f8a246c4e9152480d16d86aa6a2391a4f1'
  from: 26437000
  to: 26438999
  min: 1
  says: lowers were claimed (LogLowerClaimed) in the last 2,000 blocks
  for:
  - notes
- id: truu
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  is: 224821583493049894434
  says: the bridge also holds 224.82 of the truth token (symbol TRUU)
  for:
  - notes
- id: truu-sym
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  fn: symbol()(string)
  is: TRUU
  says: the bridge's truth token has symbol TRUU
  for:
  - notes
- id: setter
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: 'contracts/TruthBridge.sol'
  lines: [150, 162]
  has: '_verifyConfirmations(false, keccak256(abi.encode(t1PubKey, t2PubKey, expiry, t2TxId)), confirmations);'
  says: 'addAuthor changes the authors only with the current authors'' confirmations'
  for:
  - notes
- id: open-submit
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: 'contracts/TruthBridge.sol'
  lines: [414, 414]
  has: 'function claimLower(bytes calldata proof) external whenNotPaused nonReentrant {'
  says: 'claimLower has no caller check'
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
- who: r-50c02710-rot, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (TruthBridge proxy of the removed implementation 0x9659...cc36). Lower confirmations
    count only ECDSA signatures recovered to stored author T1 keys (no ERC-1271); 2 of 5 active authors needed,
    none with code; the authors rotate themselves (addAuthor with fresh keys, then removeAuthor while >4 active);
    the owner Safe (2 signatures) can pause and upgrade. 44,920.52 USDC of users. INFORMATIONAL PQ-17, liveness.
    Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimLower is open (open-submit), only addAuthor with authors' confirmations or the Safe owner's upgrade replaces authors; usdc, claim-pay and lift-src back whose and funds-locked"
  claims: "ffc44bcb2b36832b6794c83ee0039e6800711bd4202f51a686f3621e372db8e1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; the live admin's upgrade, or a new signer set signed in time, prevents it. The checks were re-read at the card's block."
  claims: "863db814eb07ab71d680b3e2063518f0ab62d2d4ed8ec5d288eaaa1dc3426b26"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' USDC locks; the live owner Safe can upgrade and 2 of 5 authors can rotate; checks re-ran at the block."
  claims: "863db814eb07ab71d680b3e2063518f0ab62d2d4ed8ec5d288eaaa1dc3426b26"
related: []
---

## What happens

TruthBridge pays out tokens lowered from Truth Network on a proof that 2 of its 5 active authors sign with ECDSA; anyone submits it. An author whose account takes real code cannot vouch, as its code does not run there; only their signatures or an upgrade replace them, so users' payouts can stop.

## Evidence

- [_verifyConfirmations](https://etherscan.io/address/0x965983977c29158ec53a296a6f47be145ddecc36#code) recovers each lower confirmation with ECDSA against the stored authors; no ERC-1271 path.
- [addAuthor and removeAuthor](https://etherscan.io/address/0x965983977c29158ec53a296a6f47be145ddecc36#code) need the authors' confirmations; the owner, a Safe needing 2 signatures, can upgrade.
- [checkLower](https://etherscan.io/address/0x50c02710b06d6addb864d6b038010ef6fa1bcd92#readProxyContract) reads 2 confirmations required for a claim; none of the 5 active authors' accounts has code.

## Reviewer notes

### Mechanism

claimLower (anyone) and relayerLower (registered relayers) take a proof: token, amount, recipient, lower id, then 65-byte signatures. _processLower marks the lower used and calls _verifyConfirmations, which for lowers recovers each signature with ecrecover (line 562) and maps the address through t1AddressToId; an active, not yet counted author adds one, and the call succeeds when the count reaches numActiveAuthors minus two thirds of it rounded down: 2 of the 5 active authors (ids 6-10, no code at the block). A failed claim reverts the used mark, so other authors can sign the same lower again. publishRoot, addAuthor and removeAuthor use the same check but count the sending author without a signature (line 618). addAuthor takes a 64-byte T1 public key and needs a T2 key never used (line 476); removeAuthor needs more than 4 active authors (line 191), so a rotation adds the new author first. Author 1 was removed earlier (isAuthor false). The owner, a Safe 1.4.1 needing 2 signatures (nonce 723), can pause and upgrade (UUPS, onlyOwner) but has no function to add or remove authors. The bridge holds 44,920.515377 USDC and 224.82 TRUU; lowers were claimed in the last 2,000 blocks. Amended text: claimLower takes any caller (open-submit); the author's code never runs there to vouch, and only addAuthor (setter) or an upgrade replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature-rechecked: the user lowers on Truth Network before the authors sign, and the proof is checked in the call that pays; other authors can sign the same lower again (a failed claim leaves it unused), so a migrated author voids nothing the author set cannot redo: a notice, per the bridge-release ruling.
- Ruled out: direct-path: an author's own transaction counts for publishRoot, addAuthor and removeAuthor without a signature (line 618), but a lower counts only recovered signatures (lines 612-615); no author can confirm a lower by a direct call.
- Ruled out: erc1271: the code has no ERC-1271 call (no 0x1626ba7e in the implementation's bytecode) and no code-size branch.
- Ruled out: permitLift, predictionMarketPermitLift and relayerLift pass a permit to the token, which checks that signature itself; not this contract's check.
- Ruled out: unused-implementation: this is the proxy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; the live admin's upgrade, or a new signer set signed in time, prevents it.
