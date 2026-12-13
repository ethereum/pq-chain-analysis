---
id: truthbridge-50c02710-author-signatures
format: 2
title: TruthBridge pays out lowered tokens on two of five authors' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Two forged author keys sign lowers that pay out the bridge's USDC; the owner Safe can upgrade the bridge.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x50c02710b06d6addb864d6b038010ef6fa1bcd92"
  name: "TruthBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x50c02710b06d6addb864d6b038010ef6fa1bcd92#code
  proxy_of: "0x965983977c29158ec53a296a6f47be145ddecc36"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1b3ca21fe2a490635554e1b531db9fd786c1947b"
value:
  usd: 44918
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum author signatures on lowers and roots.
evidence_level: source
checks:
- id: recover
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: t1AddressToId[ecrecover(prefixedMsgHash, v, r, s)]
  says: each confirmation is recovered with ECDSA and looked up among the stored author addresses
  line: 562
  for:
  - what
  - evidence-1
  - justification
- id: lower-explicit
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: For lowers all confirmations are explicit
  says: on a lower every confirmation is a recovered signature, the first one included
  lines:
  - 612
  - 615
  for:
  - what
  - evidence-1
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
  - evidence-1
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
  - evidence-1
- id: active5
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: numActiveAuthors()(uint256)
  is: 5
  says: the bridge has 5 active authors
  for:
  - what
  - evidence-1
- id: add
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: _verifyConfirmations(false, keccak256(abi.encode(t1PubKey, t2PubKey, expiry, t2TxId)), confirmations);
  says: addAuthor adds an author once the current authors confirm it
  lines:
  - 150
  - 162
  for:
  - notes
- id: upgrade
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the bridge's code
  line: 463
  for:
  - evidence-3
  - justification
  - action
- id: owner
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: owner()(address)
  is: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  says: the bridge's owner is 0x1b3ca21f...947b
  for:
  - evidence-3
- id: safe-threshold
  call: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 owner signatures
  for:
  - evidence-3
- id: safe-version
  call: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  fn: VERSION()(string)
  is: '1.4.1'
  says: the owner is a Safe of version 1.4.1
  for:
  - evidence-3
  - notes
- id: safe-nonce
  call: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  fn: nonce()(uint256)
  is: 727
  says: 'the owner Safe has executed 727 transactions: it is live'
  for:
  - evidence-3
- id: claim-open
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: function claimLower(bytes calldata proof) external whenNotPaused nonReentrant {
  says: 'claimLower has no caller check: anyone can submit a proof'
  line: 414
  for:
  - what
  - evidence-2
- id: claim-pay
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: IERC20(token).safeTransfer(recipient, amount);
  says: claimLower pays the recipient named in the proof
  line: 417
  for:
  - what
  - evidence-2
  - justification
- id: lift-src
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: IERC20(token).safeTransferFrom(lifter, address(this), amount);
  says: lifts pull the lifting user's own tokens into the bridge
  line: 530
  for:
  - whose
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  is: 44920515377
  says: the bridge holds 44,920.515377 USDC
  for:
  - what
  - evidence-2
- id: paused
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: truu
  call: '0xdae0fafd65385e7775cf75b1398735155ef6acd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  is: 215752189169875701459
  says: the bridge also holds 215.75 of the truth token (symbol TRUU)
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: _verifyConfirmations recovers 2-of-5 active authors' ECDSA sigs for claimLower (any caller, unpaused) paying the bridge's 44,920 USDC; PQ-5 fits"
  claims: "ee957f394a9df3dde766bb4b261bb4c29e0af00c9e453bf001f79725681e66d9"
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok at block 26600000: ecrecover (line 562) maps confirmations to 5 active authors, threshold 2 of 5, claimLower (414) open to anyone pays the proof's recipient from the bridge's 44,920 USDC"
  claims: "5d61cd6703d994a9fe91d160f6847d14b73de4cb30825ea97d5904ceb298b40b"
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks all ok: ecrecover (562) maps confirmations to 5 active authors, threshold 2 of 5, claimLower (414) open to anyone pays the proof's recipient from the bridge's 44,920 USDC, unpaused"
  claims: "31efa3ae319ca813761a42895d0320624c632f89594abcb7df1e41fa277926fb"
related: []
---

## What happens

This bridge holds the tokens users lift to the Truth Network and pays out a lower to the recipient in a proof that its authors confirm with ECDSA signatures; 2 of its 5 authors suffice. A quantum attacker who derives two author keys can sign lowers that pay out what the bridge holds.

## Evidence

- [_verifyConfirmations](https://etherscan.io/address/0x965983977c29158ec53a296a6f47be145ddecc36#code) recovers each confirmation with ecrecover; a lower needs 2 of the 5 active authors.
- [claimLower](https://etherscan.io/address/0x965983977c29158ec53a296a6f47be145ddecc36#code), open to anyone, pays the recipient named in the proof; the bridge holds about 44,920 USDC.
- The [owner](https://etherscan.io/address/0x50c02710b06d6addb864d6b038010ef6fa1bcd92#readProxyContract), a Safe that needs two owner signatures and has executed 727 transactions, can upgrade it.

## Reviewer notes

### Mechanism

Proxy 0x50c02710 runs TruthBridge 0x965983977. claimLower (line 414, whenNotPaused, any caller) checks the proof's confirmations with _verifyConfirmations: on a lower every confirmation is a signature recovered with ecrecover (562) and mapped to an author id; only active, not yet counted authors count, and the threshold is active authors minus two thirds of them, rounded down: 2 of 5. It then marks the lower used and pays the token and amount to the recipient (417). The bridge is not paused. addAuthor and removeAuthor need the same confirmations and install ECDSA authors only; _authorizeUpgrade (463) is onlyOwner, a Safe 1.4.1 with threshold 2. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the owner Safe.

### Checks

- eth_getCode at block 26,600,000: 170 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x965983977c29158ec53a296a6f47be145ddecc36
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: 0x1b3ca21fe2a490635554e1b531db9fd786c1947b
- the verified source of 0x965983977c29158ec53a296a6f47be145ddecc36 can upgrade: _authorizeUpgrade in TruthBridge does not always revert
- Sourcify/Blockscout for 0x50c02710b06d6addb864d6b038010ef6fa1bcd92: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x965983977c29158ec53a296a6f47be145ddecc36: verified, name TruthBridge
- value at block 26,600,000: 0.00 ETH + 1 priced token = $44,918
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings; added a check of the owner Safe's version and dropped an unchecked claim of recent lowers.
