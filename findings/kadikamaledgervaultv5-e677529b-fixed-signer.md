---
id: kadikamaledgervaultv5-e677529b-fixed-signer
format: 2
title: Users' USDT vault stalls if a fixed validator account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves to real code; commits then stop and the vault cannot replace either
  key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  name: KadikamaLedgerVaultV5
  code: verified
  code_url: https://etherscan.io/address/0xe677529b15583f2760c1f9a630721f9fb17038ff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep validator A''s and validator B''s accounts free of real code: the vault cannot replace either key.'
evidence_level: source
checks:
- id: sigs
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  lines:
  - 295
  - 297
  has: _recover(digest, signatureA) == validatorA && _recover(digest, signatureB) == validatorB
  says: commitState accepts a commit only when both signatures recover to validatorA and validatorB
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  lines:
  - 447
  - 448
  has: address signer = ecrecover(digest, v, r, s); require(signer != address(0), "bad signature");
  says: a signature is recovered with ecrecover and a zero result reverts
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  lines:
  - 54
  - 55
  has: address public immutable validatorA; address public immutable validatorB;
  says: the two validators are immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  lines:
  - 117
  - 118
  has: validatorA = firstValidator; validatorB = secondValidator;
  says: the validators are set only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: geta
  call: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  fn: validatorA()(address)
  is: '0x752e19799630fc0e4492e515b917db21e2bca79a'
  says: validatorA at the block is 0x752e…
  for:
  - evidence-2
- id: getb
  call: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  fn: validatorB()(address)
  is: '0xd2cd063bc1f60b1cc5fa2733f0e175f0504b1e24'
  says: validatorB at the block is 0xD2CD…
  for:
  - evidence-2
- id: codea
  code: '0x752e19799630fc0e4492e515b917db21e2bca79a'
  is: empty
  says: validatorA's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: codeb
  code: '0xd2cd063bc1f60b1cc5fa2733f0e175f0504b1e24'
  is: empty
  says: validatorB's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: anyone
  call: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  data: '0xa3f3928d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: invalid state sequence
  says: a commit from a stranger fails only at the sequence check, so the call is not restricted by caller
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'EIP-8151 at the pinned commit: ecRecover returns empty for real code unless the account vouches'
  for:
  - justification
  - what
- id: migdone
  call: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  fn: migrationComplete()(bool)
  is: true
  says: the migration from the old vault is complete at the block
  for:
  - notes
- id: migclosed
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  lines:
  - 163
  - 163
  has: require(!migrationComplete && stateSequence == 0 && stateRoot == bytes32(0), "migration complete");
  says: migrateFromV4 runs only while migration is incomplete
  for:
  - notes
- id: migset
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  line: 184
  has: migrationComplete = true;
  says: migrateFromV4 is the only code that sets migrationComplete, and it sets it to true
  for:
  - notes
- id: pend
  call: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  fn: pendingDepositLiability()(uint256)
  is: 0
  says: no deposit awaits a credit at the block
  for:
  - notes
- id: auth
  call: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  fn: authorizedWithdrawalLiability()(uint256)
  is: 0
  says: no withdrawal is authorized and unclaimed at the block
  for:
  - notes
- id: escmode
  call: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  fn: escapeMode()(bool)
  is: false
  says: escape mode is off at the block
  for:
  - evidence-3
- id: lastc
  call: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  fn: lastCommitAt()(uint256)
  is: 1786552223
  says: the last commit's time is 1786552223
  for:
  - evidence-3
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is 1794969479
  for:
  - evidence-3
  - what
- id: delay
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  line: 21
  has: uint256 public constant ESCAPE_DELAY = 7 days;
  says: the escape delay is seven days
  for:
  - evidence-3
  - what
- id: escape
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  line: 346
  has: require(!escapeMode && block.timestamp >= lastCommitAt + ESCAPE_DELAY, "escape delay");
  says: activateEscape is open to all callers once the escape delay has passed since the last commit
  for:
  - evidence-3
  - what
- id: escset
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  line: 347
  has: escapeMode = true;
  says: activating escape sets escapeMode, which no other line clears
  for:
  - evidence-3
- id: proof
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  line: 398
  has: require(value == stateRoot, "bad account proof");
  says: escape withdrawals need a proof against stateRoot, not a signature
  for:
  - what
- id: tokenonly
  source: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  file: KadikamaLedgerVaultV5.sol
  lines:
  - 413
  - 413
  has: (bool success, bytes memory result) = address(token).call(
  says: the only token the vault moves is token
  for:
  - notes
- id: rootliab
  call: '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  fn: rootLiability()(uint256)
  is: 99990
  says: the users' balances owed by the vault are 99990 units
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe677529b15583f2760c1f9a630721f9fb17038ff'
  is: 99990
  says: the vault holds 99990 units of USDT, the same as its liability
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e677529b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification (and the card''s ''Users wait''): commits do not resume by any act the team can
    take; the card should say commits stop, cannot be restarted (validators immutable, no setter or upgrade), and
    users exit by escape.; pattern (the header line ''until the key is replaced'', PQ-17''s In words): this vault
    has no key replacement, so the line implies a remedy that does not exist; the lead should set the line for fixed
    keys, e.g. ''until a new deployment replaces it''.; what-4 and impact (liveness): (the card was edited after
    this answer)'
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KadikamaLedgerVaultV5 (verified, not a proxy): commitState needs ECDSA signatures from two immutable
    validators set only in the constructor; any account may send a commit, so users lose and the validators cannot
    make their accounts vouch: unfixed third-party, whose users, impact liveness, INFORMATIONAL. Refuter objected:
    justification implied commits resume; what-4 implied users surely withdraw and omitted the last commit''s age;
    header In-words line is PQ-17''s and the lead''s; and a separate PQ-5 quantum-exposure issue exists for the
    validators'' keys. Reader corrected justification and what-4 (commits stop for good; last commit 97 days old;
    escapeWithdraw needs a stateRoot proof without claiming where users get it), reworded the caller-gate check,
    re-verified and settled kept. The PQ-17 In-words line is patterns.md''s, not this card''s; PQ-5 is outside this
    row.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: commitState checks ECDSA signatures from two immutable validators set only in the constructor; any account may send a commit, so users lose and the validator cannot vouch; unfixed: third-party is right; escape is open since the last commit is 97 days old and escapeWithdraw pays against stateRoot with a proof."
  claims: "0f40970532cd564c86ad2b6d616237f575772a83888945058deca2a9caf5f159"
related: []
---

## What happens

Deposits and withdrawals need ECDSA signatures from two fixed validators. If a validator's account takes real code, commits stop for good. Any account may send a commit, so a validator cannot rely on vouching. Escape is open: the last commit is 97 days old; escapeWithdraw needs a stateRoot proof.

## Evidence

- [KadikamaLedgerVaultV5](https://etherscan.io/address/0xe677529b15583f2760c1f9a630721f9fb17038ff#code) checks both signatures with ECDSA against two validators set once in its constructor.
- Validators [0x752e…](https://etherscan.io/address/0x752e19799630fc0e4492e515b917db21e2bca79a) and [0xD2CD…](https://etherscan.io/address/0xd2cd063bc1f60b1cc5fa2733f0e175f0504b1e24) have no code.
- [activateEscape](https://etherscan.io/address/0xe677529b15583f2760c1f9a630721f9fb17038ff#code) is open to all callers once the last commit is seven days old; escape then stays on.

## Reviewer notes

### Mechanism

commitState (lines 247-329) needs migration done and escape off, then checks two signatures: _recover (lines 295-297) returns what ecrecover gives (line 447), reverts when that is zero (line 448), and each must equal validatorA or validatorB, which are immutable (lines 54-55) and set once in the constructor (lines 117-118). It credits pending deposits and authorizes withdrawals; nothing else checks a signature. migrateFromV4 (lines 155-198) uses the same two keys, but it runs only while migration is incomplete (line 163), and it is closed at the block. activateEscape (lines 345-349) turns escape on after ESCAPE_DELAY (line 21) since lastCommitAt, and escapeMode is never cleared. escapeWithdraw (lines 373-406) pays a user's balance against stateRoot (line 398) without a signature. claimWithdrawal (lines 331-343) and refundPendingDeposit (lines 211-221) need no signature either.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: migrateFromV4 is closed: migrationComplete is true at the block, and only migrateFromV4 sets it (lines 163, 184).
- Ruled out: No ERC-1271 or other path: the only signer check is ecrecover in _recover (lines 432-450), so a validator with real code is refused, not asked.
- Ruled out: No function replaces a validator: validatorA and validatorB are written only in the constructor (lines 117-118), and the only modifier is nonReentrant (lines 122-127).
- Ruled out: Impact is liveness, not funds-locked: the commit path stops, and escape needs no signature and pays against stateRoot with a proof (line 398). Where users obtain that proof is off-chain, so the card does not state it.
- Ruled out: Nothing is pending at the block: no deposit awaits a credit and no withdrawal is authorized and unclaimed.
- Ruled out: Only token moves: the vault calls transfer and transferFrom on token alone (lines 115, 413, 423), and its balance equals rootLiability.
- Ruled out: Under the amended EIP-8151 text a validator's account can vouch for one signature from its own code, but only where that code has run first in the transaction; the sender decides that, so the card is not covered.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
