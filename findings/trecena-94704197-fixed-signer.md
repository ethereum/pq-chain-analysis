---
id: trecena-94704197-fixed-signer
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
  address: '0x94704197f0c095f9ad924e8cc345c51260370405'
  name: Trecena
  code: verified
  code_url: https://etherscan.io/address/0x94704197f0c095f9ad924e8cc345c51260370405#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the approval key''s account free of real code, or deploy a new contract with an approval key that can be replaced.'
evidence_level: source
checks:
- id: immut
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 34
  has: address public immutable TemploMayor;
  says: the approval key is an immutable
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 151
  has: TemploMayor = _TemploMayor;
  says: the key is set once, in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: ready
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 401
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: ReadyObsidianKnife accepts only an ECDSA signature of TemploMayor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: disarm
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 430
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: DisarmObsidianKnife accepts only an ECDSA signature of TemploMayor
  for:
  - what
- id: rearm
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 471
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: RearmObsidianKnife accepts only an ECDSA signature of TemploMayor
  for:
  - what
- id: w406
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 406
  has: approvedUntilCycle[kycApprovedAddress] = trecenaCycleId + APPROVAL_CYCLE_COUNT - 1;
  says: a valid Ready signature approves the address for 13 cycles
  for:
  - what
- id: w476
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 476
  has: approvedUntilCycle[warrior] = trecenaCycleId + APPROVAL_CYCLE_COUNT - 1;
  says: a valid Rearm signature approves the warrior again
  for:
  - what
- id: gate
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 575
  has: revert WarriorNotApprovedForTrecenaCycle();
  says: an offering reverts unless the warrior is approved for the cycle
  for:
  - what
- id: msgsender
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 391
  has: msg.sender,
  says: the caller is part of the signed message, not restricted, so the key's own account may be the caller
  for:
  - action
  - justification
  - notes
  - what
- id: kyc
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 383
  has: address kycApprovedAddress,
  says: the approved address is a parameter apart from the caller
  for:
  - action
  - justification
  - notes
  - what
- id: claim
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 671
  has: usdcToken.safeTransfer(warriorAddress, reward);
  says: ReceiveRewards pays the caller's reward with no signature check
  for:
  - what
- id: vemana
  source: '0x94704197f0c095f9ad924e8cc345c51260370405'
  file: Trecena.sol
  line: 628
  has: pendingVemanaBalance += vemanaFee;
  says: part of each offering's fee is kept for later pools, which winners share
  for:
  - whose
- id: pending
  call: '0x94704197f0c095f9ad924e8cc345c51260370405'
  fn: pendingVemanaBalance()(uint256)
  is: 125000
  says: 0.125 USDC is kept for later pools
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94704197f0c095f9ad924e8cc345c51260370405'
  is: 125000
  says: the contract holds 0.125 USDC, the pending pool fees
  for:
  - notes
- id: mayor
  call: '0x94704197f0c095f9ad924e8cc345c51260370405'
  fn: TemploMayor()(address)
  is: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  says: the approval key at the block
  for:
  - evidence-2
- id: mayor-code
  code: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  is: empty
  says: the approval key's account has no code
  for:
  - evidence-2
- id: mayor-nonce
  nonce: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  is: 0
  says: the approval key's account has sent no transaction
  for:
  - evidence-2
- id: cycle
  call: '0x94704197f0c095f9ad924e8cc345c51260370405'
  fn: getCurrentCycleId()(uint256)
  is: 324
  says: the game is in cycle 324 at the block
  for:
  - notes
- id: volume
  call: '0x94704197f0c095f9ad924e8cc345c51260370405'
  fn: totalHistoricalVolume()(uint256)
  is: 11750000
  says: offerings of 11.75 USDC net have been made
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-94704197, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-196, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter agreed. On the 883469f7 refuter''s point, I reworded what-2 and the action to ''vouches in
    the same transaction'' instead of ''sends them''. Corrected by reader-196; the refuter''s answer is in refute-before-edit.json'
- who: "reader-196"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TemploMayor immutable (Trecena.sol:34,151), checked at 401/430/471; msg.sender only hashed (391), warrior separate (383), so the key sends and vouches itself; rewards unsigned (634-671)"
  claims: "31b17660baa4e6b7fa7736020333376fc9bb1bc4df7f00ce005a8bcff0dde9c5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the warrior or bettor sends the fixed key's approval and loses the entry; nobody who loses can make the immutable key vouch, and no function replaces it"
  claims: "1fbfa2aa505b2d83d1999bb9b524ec3b2302013e68fe89a2c1bf13414b1c15c5"
related: []
---

## What happens

Warriors offer USDC only after one key, fixed at deployment, signs their approval. If that key's account takes real code, the approvals warriors send fail: they lose the entry, the key does not, and they cannot make it vouch. An EIP-7702 delegation keeps working; payouts need no signature.

## Evidence

- [ReadyObsidianKnife](https://etherscan.io/address/0x94704197f0c095f9ad924e8cc345c51260370405#code) recovers the signature and requires the immutable TemploMayor, set once in the constructor.
- The [approval key](https://etherscan.io/address/0x76e5880b48a963b1a5e10307e03cf1e75e29163f) is an account without code that has sent no transaction.

## Reviewer notes

### Mechanism

ReadyObsidianKnife (lines 381-408), DisarmObsidianKnife (410-449) and RearmObsidianKnife (451-481) hash an EIP-712 message of the caller (msg.sender), the warrior, the current cycle and an expiry block, recover it with OpenZeppelin ECDSA and revert unless it equals the immutable TemploMayor (lines 401, 430, 471), set only in the constructor (line 151). Ready and Rearm set approvedUntilCycle for 13 cycles; Disarm cuts it and marks revocations. approvedUntilCycle is written only by these three functions (lines 406, 437, 442, 476), and SunOffering and MoonOffering revert in _executeOffering unless it covers the current cycle (line 575). ReceiveRewards (from line 636) pays a past cycle's reward or refund to msg.sender with no signature, so offerings already made stay claimable. The contract has no owner, no upgrade and no function that replaces TemploMayor. At the block TemploMayor is 0x76e5880b48a963b1a5e10307e03cf1e75e29163f, an account without code and nonce 0 (presumed live), the current cycle is 324, the contract holds 0.125 USDC, which equals pendingVemanaBalance (fees kept for later pools), and its recorded offering volume is 11.75 USDC. Amended text: the warrior submits the approval and loses the entry when it fails; the key does not lose. The key's account could send approvals itself and vouch, but no warrior can make it do so, and no function replaces the key: unfixed third-party (patterns.md PQ-17; #4883).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a TemploMayor with code: the three functions compare only the ECDSA recovery (lines 401, 430, 471) and approvedUntilCycle has no other writer (lines 406, 437, 442, 476).
- Ruled out: a replaceable key: TemploMayor is immutable (line 34) and assigned only in the constructor (line 151); the contract has no owner or upgrade path.
- Ruled out: locked funds: ReceiveRewards (line 636 onward) pays rewards and refunds to the warrior with no signature check.
- Ruled out: a failure with nobody migrating: OpenZeppelin ECDSA calls ecrecover without a fixed gas amount (ECDSA.sol line 148).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
