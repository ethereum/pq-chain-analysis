---
id: truthbridge-50c02710-sender-gas-limits
format: 2
title: TruthBridge claims and root publications sent with tight gas limits fail
status: candidate
severity: LOW
justification: Two real transactions revert under EIP-8151 as sent; the code fixes no gas, so senders' limits decide
  it.
category: breaks-at-activation
pattern: PQ-18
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
impact: liveness
action: 'Senders of publishRoot and claimLower: re-estimate gas limits under EIP-8151; resend a reverted root before
  its expiry, else re-sign it.'
evidence_level: executed
checks:
- id: recover
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: t1AddressToId[ecrecover(prefixedMsgHash, v, r, s)]
  says: each confirmation is recovered with ECDSA and looked up among the stored author addresses
  line: 562
  for:
  - justification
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
  - what
- id: sender-implicit
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: authorId = t1AddressToId[msg.sender];
  says: on publishRoot, addAuthor and removeAuthor the sending author counts without a signature
  line: 618
  for:
  - what
- id: required
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: required -= (required * 2) / 3;
  says: 'confirmations needed: active authors minus two thirds of them, rounded down (2 of 5)'
  lines:
  - 581
  - 585
  for:
  - notes
- id: count-loop
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: if (validConfirmations == requiredConfirmations) return; // success
  says: only active, not yet counted authors add to the count; it succeeds on reaching the threshold
  lines:
  - 624
  - 650
  for:
  - notes
- id: active5
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: numActiveAuthors()(uint256)
  is: 5
  says: the bridge has 5 active authors
  for:
  - notes
- id: checklower
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  data: '0xdf6435120000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010fdae0fafd65385e7775cf75b1398735155ef6acd200000000000000000000000000000000000000000000000001588494ce33ec3eaa32370100fcdad0dc813d6a9c2788531063c3bf0000332a01b56adfb7c2d381de058050b4a4457d2c4fcc2199c8eab1f0edc8912f6b980a704c9d952c0c3bd14fb40f17e0e13a1a57390d0eec7ae1134ffdffb4d1144418016a8b7734a6fd6f6271d028684916094ee46342eb48bab47e0698799edfa6075a747231965fb9fcd2b63069632ab062e8e3a3b5759059a02a363fce56a21475780171c4ac8fe5171ba704fc26068324cfd4be16184abccbd79694df8f0ab8f6fd8a0581c783f386c647ac7f90879b4df87b30dd8b6f90950f1fb72312e5934bcb55010000000000000000000000000000000000'
  is: '0x000000000000000000000000dae0fafd65385e7775cf75b1398735155ef6acd200000000000000000000000000000000000000000000000001588494ce33ec3e000000000000000000000000aa32370100fcdad0dc813d6a9c2788531063c3bf000000000000000000000000000000000000000000000000000000000000332a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'checkLower on the proof of claim 0x919606da: 2 confirmations required, 3 provided, valid'
  for:
  - notes
- id: claim-open
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: function claimLower(bytes calldata proof) external whenNotPaused nonReentrant {
  says: 'claimLower has no caller check: anyone can submit a proof'
  line: 414
  for:
  - action
- id: claim-pay
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: IERC20(token).safeTransfer(recipient, amount);
  says: claimLower pays the recipient named in the proof
  line: 417
  for:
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
- id: upgrade
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the bridge's code
  line: 463
  for:
  - notes
- id: owner
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: owner()(address)
  is: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  says: the bridge's owner is 0x1b3ca21f...947b
  for:
  - notes
- id: safe-version
  call: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - notes
- id: safe-threshold
  call: '0x1b3ca21fe2a490635554e1b531db9fd786c1947b'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 owner signatures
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
- id: paused
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: tx1
  tx: '0x919606dad86b7e63883a5b733b3274b11a9d70d12e1969b075b1801c4f8351fb'
  to: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  ok: true
  says: claim 0x919606da was sent to the bridge and succeeded
  for:
  - action
  - evidence-1
- id: tx2
  tx: '0x68254916989a24fd5a1cd097ca762d8f917767b238cefc1a94d0b5f4663092f4'
  to: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  ok: true
  says: root publication 0x68254916 was sent to the bridge and succeeded
  for:
  - action
  - evidence-2
- id: r1-today
  replay: '0x919606dad86b7e63883a5b733b3274b11a9d70d12e1969b075b1801c4f8351fb'
  run: today
  ok: true
  says: claim 0x919606da succeeds as sent today
  for:
  - evidence-1
  - what
- id: r1-8151
  replay: '0x919606dad86b7e63883a5b733b3274b11a9d70d12e1969b075b1801c4f8351fb'
  run: eip8151
  ok: false
  says: claim 0x919606da reverts under EIP-8151 as sent
  for:
  - evidence-1
  - justification
  - what
- id: r1-deleg
  replay: '0x919606dad86b7e63883a5b733b3274b11a9d70d12e1969b075b1801c4f8351fb'
  run: eip8151_signer_delegated
  ok: false
  says: it also reverts with a delegation at the signer, which still recovers
  for:
  - evidence-1
  - justification
  - what
- id: r2-today
  replay: '0x68254916989a24fd5a1cd097ca762d8f917767b238cefc1a94d0b5f4663092f4'
  run: today
  ok: true
  says: root publication 0x68254916 succeeds as sent today
  for:
  - evidence-2
  - what
- id: r2-8151
  replay: '0x68254916989a24fd5a1cd097ca762d8f917767b238cefc1a94d0b5f4663092f4'
  run: eip8151
  ok: false
  says: root publication 0x68254916 reverts under EIP-8151 as sent
  for:
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: '@openzeppelin/contracts-upgradeable/utils/ReentrancyGuardUpgradeable.sol'
  lines:
  - 38
  - 39
  has: uint256 private constant ENTERED = 2;
  says: claimLower's guard goes 1 to 2 and back, earning a refund
  for:
  - notes
- id: pub-expiry
  source: '0x965983977c29158ec53a296a6f47be145ddecc36'
  file: contracts/TruthBridge.sol
  line: 209
  has: function publishRoot(bytes32 rootHash, uint256 expiry, uint32 t2TxId, bytes calldata confirmations) external
    whenNotPaused withinCallWindow(expiry) {
  says: publishRoot carries an expiry; after it, the root must be signed again
  for:
  - action
- id: c1-6
  code: '0x4fc99d94847c563fc344ccbd61a3f9236c05940a'
  at: 26388543
  is: empty
  says: author id 6 had no code at the claim's block
  for:
  - evidence-1
  - justification
  - what
- id: c2-6
  code: '0x4fc99d94847c563fc344ccbd61a3f9236c05940a'
  at: 26407300
  is: empty
  says: author id 6 had no code at the root publication's block
  for:
  - evidence-2
  - justification
  - what
- id: a6
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 6
  is: '0x4fc99d94847c563fc344ccbd61a3f9236c05940a'
  says: author id 6 has T1 address 0x4fc99d94
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c1-7
  code: '0x7d019fc9ba69a9962b907a76abb5b520c5f88ef0'
  at: 26388543
  is: empty
  says: author id 7 had no code at the claim's block
  for:
  - evidence-1
  - justification
  - what
- id: c2-7
  code: '0x7d019fc9ba69a9962b907a76abb5b520c5f88ef0'
  at: 26407300
  is: empty
  says: author id 7 had no code at the root publication's block
  for:
  - evidence-2
  - justification
  - what
- id: a7
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 7
  is: '0x7d019fc9ba69a9962b907a76abb5b520c5f88ef0'
  says: author id 7 has T1 address 0x7d019fc9
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c1-8
  code: '0xfc3016ce598c24f2e3d8cd7d6e54e873f52f6938'
  at: 26388543
  is: empty
  says: author id 8 had no code at the claim's block
  for:
  - evidence-1
  - justification
  - what
- id: c2-8
  code: '0xfc3016ce598c24f2e3d8cd7d6e54e873f52f6938'
  at: 26407300
  is: empty
  says: author id 8 had no code at the root publication's block
  for:
  - evidence-2
  - justification
  - what
- id: a8
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 8
  is: '0xfc3016ce598c24f2e3d8cd7d6e54e873f52f6938'
  says: author id 8 has T1 address 0xfc3016ce
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c1-9
  code: '0x5530cf90bd525ff9dfc31ccb812c18d793938f99'
  at: 26388543
  is: empty
  says: author id 9 had no code at the claim's block
  for:
  - evidence-1
  - justification
  - what
- id: c2-9
  code: '0x5530cf90bd525ff9dfc31ccb812c18d793938f99'
  at: 26407300
  is: empty
  says: author id 9 had no code at the root publication's block
  for:
  - evidence-2
  - justification
  - what
- id: a9
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 9
  is: '0x5530cf90bd525ff9dfc31ccb812c18d793938f99'
  says: author id 9 has T1 address 0x5530cf90
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c1-10
  code: '0x974696f196036aa45de76eedac4918f4fe6e92eb'
  at: 26388543
  is: empty
  says: author id 10 had no code at the claim's block
  for:
  - evidence-1
  - justification
  - what
- id: c2-10
  code: '0x974696f196036aa45de76eedac4918f4fe6e92eb'
  at: 26407300
  is: empty
  says: author id 10 had no code at the root publication's block
  for:
  - evidence-2
  - justification
  - what
- id: a10
  call: '0x50c02710b06d6addb864d6b038010ef6fa1bcd92'
  fn: idToT1Address(uint256)(address)
  args:
  - 10
  is: '0x974696f196036aa45de76eedac4918f4fe6e92eb'
  says: author id 10 has T1 address 0x974696f1
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50c02710-gas, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (TruthBridge proxy). Lower confirmations and author signatures recover by
    ecrecover with no fixed gas. claimLower 0x9196...51fb (limit 125,845; smallest passing today 125,202, 2 recoveries)
    and publishRoot 0x6825...92f4 (limit 97,205; smallest 96,307, 1 recovery) both revert under EIP-8151 alone (inner
    out-of-gas). Senders set limits; a reverted claim stays claimable, a root before its signed expiry. LOW PQ-18,
    liveness, users (44,920.52 USDC), candidate (no more-gas run). Refuter agreed; the reader replaced the author''s
    receipt-based margins with the refuter''s measured minima in the notes.'
related: []
---

## What happens

TruthBridge recovers author signatures with ECDSA, with no fixed gas amount, when a lower is claimed and when authors publish a root. A real claim and a real root publication succeed today and revert under EIP-8151 as sent, because each recovery costs more gas.

## Evidence

- A [claimLower](https://etherscan.io/tx/0x919606dad86b7e63883a5b733b3274b11a9d70d12e1969b075b1801c4f8351fb) succeeds today and reverts under EIP-8151 as sent; none of the authors had code.
- A [publishRoot](https://etherscan.io/tx/0x68254916989a24fd5a1cd097ca762d8f917767b238cefc1a94d0b5f4663092f4) succeeds today and reverts under EIP-8151 as sent; none of the authors had code.

## Reviewer notes

### Mechanism

Both transactions call the proxy. _verifyConfirmations recovers signatures with the Solidity ecrecover builtin (line 562), which passes no fixed gas amount; the call gets all but 1/64 of what remains. Claim 0x919606da (block 26,388,543, claimLower, sent by 0xaa32...c3bf, the proof's recipient) has gas limit 125,845 and used 118,779 today; its proof carries 3 author signatures and 2 are required, so the success path recovers 2. A refuter's eth_call at the block before measured its smallest passing limit today as 125,202, 643 below its 125,845 limit, less than the 6,200 that two 3,100-gas surcharges add. Root publication 0x68254916 (block 26,407,300, sent by author id 8, 0xfc30...6938) has limit 97,205; its smallest passing limit today, measured the same way, is 96,307, so 898 spare is below one 3,100 surcharge (the sender counts without a signature and one signature is recovered). Under EIP-8151 the replays revert at 123,528 and 96,167 gas, below their limits: an inner out-of-gas whose caller reverts with the gas it kept. No signer had code, and the claim also reverts with a delegation at the signer, so the signatures are not the cause. A reverted claim leaves the lower unused (no expiry); a reverted root can be resent until its expiry, then it needs new confirmations. Lowers were claimed in the last 2,000 blocks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-gas-recovery: the recovery is the Solidity builtin with no gas amount in the code (line 562); nothing caps it.
- Ruled out: signature: the eip8151 runs add no code at any signer, the active authors had no code at either block, and the claim also reverts with a delegation at the signer (which still recovers), so the revert is gas.
- Ruled out: other steps: in claim 0x919606da the bridge's only other call is the TRUU transfer to the recipient, and publishRoot calls nothing but the recovery; no other step checks a signature.
- Ruled out: the eip8151_signer_code run of 0x919606da is not cited: the transaction already fails under EIP-8151 alone.
- Ruled out: the migration notice on this address (truthbridge-50c02710-rotate-signer-before-migrating) is a separate card.
- Ruled out: unused-implementation: this is the proxy in use; its implementation 0x965983977c29158ec53a296a6f47be145ddecc36 was removed as code only. No other card in findings/ names this proxy or its implementation.

### Questions

- No eip8151_more_gas run of 0x919606dad86b7e63883a5b733b3274b11a9d70d12e1969b075b1801c4f8351fb (claimLower) or 0x68254916989a24fd5a1cd097ca762d8f917767b238cefc1a94d0b5f4663092f4 (publishRoot) exists; that a higher limit passes rests on the code forwarding all gas, and how much more each needs is unmeasured. Please run eip8151_more_gas on both.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
