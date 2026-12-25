---
id: trecena-c9616def-fixed-signer
format: 2
title: Trecena's approval key cannot be replaced if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed key''s account takes real code, warriors lose their approvals; they cannot make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  name: Trecena
  code: verified
  code_url: https://etherscan.io/address/0xc9616def53fbc81690652ea2e771634d9dadd230#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 20
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the approval key''s account free of real code, or deploy a new contract with an approval key that can be replaced.'
evidence_level: source
checks:
- id: ecdsa
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  line: 359
  has: address signer = ECDSA.recover(digest, signature);
  says: ReadyObsidianKnife recovers the signer of the approval with ECDSA
  for:
  - evidence-1
  - what
- id: mayor-check
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  lines:
  - 360
  - 362
  has: if (signer != TemploMayor) {
  says: the approval reverts unless the recovered signer is TemploMayor
  for:
  - evidence-1
  - what
- id: zero
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 149
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover and treats an empty answer as an invalid signature
  for:
  - notes
- id: bound
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  lines:
  - 346
  - 352
  has: msg.sender,
  says: the signed message binds the caller that submits it, so callers submit the Mayor's signature themselves
  for:
  - notes
- id: approve
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  line: 365
  has: approvedUntilCycle[kycApprovedAddress] = trecenaCycleId + APPROVAL_CYCLE_COUNT - 1;
  says: a valid approval sets the warrior's approval until the current cycle plus 12
  for:
  - what
- id: count
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  line: 22
  has: uint256 public constant APPROVAL_CYCLE_COUNT = 13;
  says: an approval covers 13 cycles
  for:
  - notes
- id: gate
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  line: 464
  has: if (approvedUntilCycle[warriorAddress] < trecenaCycleId) revert WarriorNotApprovedForTrecenaCycle();
  says: an offering reverts for a warrior not approved for the current cycle
  for:
  - evidence-2
  - what
- id: immutable
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  line: 31
  has: address public immutable TemploMayor;
  says: 'TemploMayor is an immutable: no function can change it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-once
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  line: 142
  has: TemploMayor = _TemploMayor;
  says: TemploMayor is set in the constructor
  for:
  - action
  - evidence-1
  - justification
- id: rewards
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  lines:
  - 506
  - 520
  has: address warriorAddress = msg.sender;
  says: ReceiveRewards takes no signature and pays the caller's own offerings
  for:
  - evidence-2
  - what
- id: reward-out
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  line: 543
  has: usdcToken.safeTransfer(warriorAddress, reward);
  says: the reward is paid in USDC to the warrior
  for:
  - evidence-2
  - what
  - whose
- id: offer-in
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  line: 498
  has: usdcToken.safeTransferFrom(warriorAddress, address(this), grossAmount);
  says: the USDC the contract holds comes from warriors' offerings
  for:
  - whose
- id: fee-out
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  line: 500
  has: usdcToken.safeTransfer(TemploTrecena, fee);
  says: the platform fee leaves for TemploTrecena at once, so what stays is warriors' offerings
  for:
  - whose
- id: mayor
  call: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  fn: TemploMayor()(address)
  is: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  says: the approval key at the block
  for:
  - what
- id: mayor-eoa
  code: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  is: empty
  says: the Mayor's account has no code at the block, so its approvals verify today
  for:
  - what
- id: mayor-nonce
  nonce: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  is: 0
  says: the Mayor's account has never sent a transaction; it signs off chain
  for:
  - notes
- id: cycle
  call: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  fn: getCurrentCycleId()(uint256)
  is: '390'
  says: the current cycle at the block
  for:
  - notes
- id: volume
  call: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  fn: totalHistoricalVolume()(uint256)
  is: '9580309200'
  says: warriors have offered 9,580.31 USDC net since deployment
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9616def53fbc81690652ea2e771634d9dadd230'
  is: '19800004'
  says: the contract holds 19.80 USDC at the block
  for:
  - notes
- id: caller-param
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  has: address kycApprovedAddress,
  says: ReadyObsidianKnife takes the warrior to approve as a parameter, separate from the caller
  lines:
  - 338
  - 343
  for:
  - action
  - justification
  - notes
  - what
- id: caller-bound
  source: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  file: contracts/Trecena.sol
  has: msg.sender,
  says: 'the signed message binds msg.sender as the caller, whoever that is: the Mayor may sign with caller = itself'
  lines:
  - 346
  - 352
  for:
  - action
  - justification
  - notes
  - what
- id: last-sample-block
  storage: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  slot: '0x4'
  is: '0x00000000000000000000000000000000000000000000000000000000016c79c6'
  says: lastSampleBlock is 23,886,278, about 2.55M blocks (~354 days) before the pinned block
  for:
  - what
- id: last-sample-time
  storage: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000069279173'
  says: lastSampleTimestamp is 1764200819 (2025-11-26)
  for:
  - what
- id: tot-388
  call: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  fn: getTrecenaCycleTotalOfferings(uint256)(uint256)
  args:
  - '388'
  is: '0'
  says: no offering was made in cycle 388
  for:
  - what
- id: tot-389
  call: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  fn: getTrecenaCycleTotalOfferings(uint256)(uint256)
  args:
  - '389'
  is: '0'
  says: no offering was made in cycle 389
  for:
  - what
- id: tot-390
  call: '0xc9616def53fbc81690652ea2e771634d9dadd230'
  fn: getTrecenaCycleTotalOfferings(uint256)(uint256)
  args:
  - '390'
  is: '0'
  says: no offering was made in cycle 390
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9616def, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/what-2/unfixed: approvals do not stop: ReadyObsidianKnife binds msg.sender as caller and
    approves a separate kycApprovedAddress, so a migrated Mayor can sign with caller = itself, send the approval
    from its own account and vouch in that transaction; the card should say so (or move to fixed/), not ''warriors
    cannot be approved'' / third-party.; justification/action: no new deployment is needed to keep approving warriors;
    the Mayor can send the approvals itself, a new deployment is only an alt (the card was edited after this answer)'
- who: reader-200, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trecena (second deployment) approves warriors only on an EIP-712 signature recovering to the immutable
    TemploMayor; ReceiveRewards pays with no signature, so impact is liveness. PQ-17 INFORMATIONAL notice, covered
    by the vouch (no unfixed): caller and warrior are signed separately and the functions take any caller, so the
    Mayor key''s account vouches in the transaction, as settled for the Trecena cards of #4267 and #4255. Reader
    corrections per the refuter: unfixed third-party removed; title, what, justification, action, mechanism and
    ruled_out rewritten to the vouch reading; what-3 adds the refuter''s checks that no offerings came in cycles
    388-390 and the last block-time sample is from 2025-11-26.'
- who: "reader-200"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: immutable TemploMayor, ECDSA-only approvals, separate caller and warrior, zero offerings in cycles 388-390, last sample 2025-11-26."
  claims: "7ac48a45a588e312e234ccd551df48cb0121e99ab3886c2a3a98f31f5c32466c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the warrior or bettor sends the fixed key's approval and loses the entry; nobody who loses can make the immutable key vouch, and no function replaces it"
  claims: "23145072b88d0ac088fbea6db03c75278e4923a78bbcb23542b23448025c3ddc"
related: []
---

## What happens

Warriors offer USDC only while a fixed key's signature approves them. If that key's account takes real code, the approvals warriors send fail: they lose the entry, the key does not, and they cannot make it vouch. Rewards need no signature. No offerings came in cycles 388-390.

## Evidence

- [ReadyObsidianKnife](https://etherscan.io/address/0xc9616def53fbc81690652ea2e771634d9dadd230#code) recovers the signer with ECDSA and reverts unless it is TemploMayor, an immutable set at deployment.
- [Offerings](https://etherscan.io/address/0xc9616def53fbc81690652ea2e771634d9dadd230#code) revert for a warrior whose approval has lapsed; ReceiveRewards pays winnings with no signature.

## Reviewer notes

### Mechanism

ReadyObsidianKnife, DisarmObsidianKnife and RearmObsidianKnife (lines 338-435) hash an EIP-712 message that binds msg.sender, the warrior, the current cycle and an expiry block, recover the signer with OpenZeppelin ECDSA (an empty answer reverts) and revert unless it equals TemploMayor. TemploMayor is an immutable set in the constructor (lines 31, 142); no function replaces it and the contract has no owner or upgrade path. Ready and Rearm set approvedUntilCycle to the current cycle plus 12; Disarm ends the approval and marks 13 cycles revoked. These are the only writes of approvedUntilCycle. SunOffering and MoonOffering revert for a warrior not approved for the current cycle (line 464). ReceiveRewards pays a warrior's refund or winnings from its own offerings with no signature (lines 506-546). At the block TemploMayor is 0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97, an account with no code and nonce 0; the current cycle is 390, net offerings total 9,580.31 USDC, and the contract holds 19.80 USDC. The functions take any caller, and the signed message names the caller and the warrior separately (lines 338-352); an approval stops counting once the Mayor has real code. No offerings were made in cycles 388-390, and lastSampleBlock is 23,886,278 (2025-11-26). Amended text: the warrior submits the approval and loses the entry when it fails; the key does not lose. The key's account could send approvals itself and vouch, but no warrior can make it do so, and no function replaces the key: unfixed third-party (patterns.md PQ-17; #4883).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a Mayor with code: the three knife functions compare the recovered address with TemploMayor only (lines 359-360, 390-391, 424-425).
- Ruled out: a setter or upgrade: TemploMayor is an immutable (line 31) set once in the constructor (line 142); the scaffold found no proxy slots, no owner() and no admin().
- Ruled out: a direct path to approval: approvedUntilCycle is written only at lines 365, 396 and 430, each after the Mayor's signature check.
- Ruled out: locked funds: ReceiveRewards (lines 506-546) needs no signature, so warriors take back offerings and winnings whatever the Mayor's account holds; impact is liveness.
- Ruled out: the msg.sender == tx.origin gate on offerings (line 438) is not a loss by itself and is not filed here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
