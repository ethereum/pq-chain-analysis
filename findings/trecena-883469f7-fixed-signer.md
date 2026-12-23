---
id: trecena-883469f7-fixed-signer
format: 2
title: Trecena stops arming warriors if its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed key''s account takes real code, warriors lose their approvals; they cannot make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x883469f772e612d63812e3e2589c672025baad94'
  name: Trecena
  code: verified
  code_url: https://etherscan.io/address/0x883469f772e612d63812e3e2589c672025baad94#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the approval key''s account free of real code, or deploy a new contract with an approval key that can be replaced.'
evidence_level: source
checks:
- id: imm
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: Trecena.sol
  line: 35
  has: address public immutable TemploMayor;
  says: the signer is an immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: Trecena.sol
  line: 153
  has: TemploMayor = _TemploMayor;
  says: the constructor is the only place that sets TemploMayor
  for:
  - action
  - what
- id: ready
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: Trecena.sol
  line: 416
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: ReadyObsidianKnife reverts unless the recovered signer is TemploMayor
  for:
  - evidence-1
  - justification
  - what
- id: disarm
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: Trecena.sol
  line: 445
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: DisarmObsidianKnife reverts unless the recovered signer is TemploMayor
  for:
  - what
- id: rearm
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: Trecena.sol
  line: 486
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: RearmObsidianKnife reverts unless the recovered signer is TemploMayor
  for:
  - action
  - what
- id: caller
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: Trecena.sol
  lines:
  - 404
  - 410
  has: msg.sender,
  says: the signed message names the caller, so the signer chooses who may submit it
  for:
  - action
  - justification
  - notes
  - what
- id: arm
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: Trecena.sol
  line: 421
  has: approvedUntilCycle[kycApprovedAddress] = trecenaCycleId + APPROVAL_CYCLE_COUNT - 1;
  says: a valid approval arms the warrior argument, not the caller
  for:
  - action
  - justification
  - notes
  - what
- id: gate
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: Trecena.sol
  line: 599
  has: if (approvedUntilCycle[warriorAddress] == 0 || approvedUntilCycle[warriorAddress] < trecenaCycleId) revert
    WarriorNotApprovedForTrecenaCycle();
  says: an offering needs the warrior's approval for the cycle
  for:
  - what
- id: ecrecover
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover builtin with all gas
  for:
  - what
- id: bonus
  source: '0x883469f772e612d63812e3e2589c672025baad94'
  file: Trecena.sol
  line: 761
  has: vemanaBonus = (losingPoolVemana * warriorSunOffering) / sunRaw;
  says: the fee pool is paid to warriors as a bonus
  for:
  - whose
- id: mayor
  call: '0x883469f772e612d63812e3e2589c672025baad94'
  fn: TemploMayor()(address)
  is: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  says: the fixed signer address at the block
  for:
  - evidence-1
- id: mayor-code
  code: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: mayor-nonce
  nonce: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x883469f772e612d63812e3e2589c672025baad94'
  is: '5355238'
  says: the contract holds 5.355238 USDC
  for:
  - what
  - whose
- id: pending
  call: '0x883469f772e612d63812e3e2589c672025baad94'
  fn: pendingVemanaBalance()(uint256)
  is: '5355238'
  says: the whole USDC balance is the pending fee pool
  for:
  - what
  - whose
- id: cycle
  call: '0x883469f772e612d63812e3e2589c672025baad94'
  fn: getCurrentCycleId()(uint256)
  is: '322'
  says: the current cycle is 322
  for:
  - what
- id: final
  call: '0x883469f772e612d63812e3e2589c672025baad94'
  fn: highestFinalizedCycle()(uint256)
  is: '8'
  says: the last finalized cycle is 8
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-883469f7, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''counts only when that account sends it itself'' is too strong; under the amended text
    a vouch counts whoever sends the transaction once TemploMayor''s code has run first in it; justification: the
    same overstatement (''only in calls that account sends itself''); it should say approvals count only when TemploMayor''s
    account vouches in the transaction that uses them; severity/impact: the card does not say that if the key migrates
    and never vouches, the 5.36 USDC fee pool can leave only through (the card was edited after this answer)'
- who: reader-196, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter disagreed. Objections 1-2 taken: a vouch counts whoever sends the transaction once the key''s
    code ran first, so I rewrote what-2, the justification and the action to ''vouches in the transaction''. Objection
    3 (impact funds-locked for the fee pool) not taken: whether any warrior is still armed is unchecked (it needs
    a log scan), and the pool is paid only to future winners. Corrected by reader-196; the refuter''s answer is
    in refute-before-edit.json'
- who: "reader-196"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TemploMayor immutable (Trecena.sol:35,153), checked at 416/445/486; caller is a signed field (404-410), warrior separate (421), so the key sends and vouches itself"
  claims: "37d74941ee8e94e341694f779e1efc8b91301cc6ef1fc88b764b8218a4e6ff3b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the warrior or bettor sends the fixed key's approval and loses the entry; nobody who loses can make the immutable key vouch, and no function replaces it"
  claims: "bbef64226298a836661ac7cc24aa7d2c466a8f049b5e3434cc2034f9e3018dba"
related: []
---

## What happens

Trecena lets a warrior bet USDC only after one fixed key signs its approval. If that key's account takes real code, the approvals warriors send fail: they lose the entry, the key does not, and they cannot make it vouch. It holds 5.36 USDC of fees; its last finalized cycle is 8 of 322.

## Evidence

- [ReadyObsidianKnife](https://etherscan.io/address/0x883469f772e612d63812e3e2589c672025baad94#code) recovers the signer with ECDSA and accepts only the immutable TemploMayor address.

## Reviewer notes

### Mechanism

ReadyObsidianKnife, DisarmObsidianKnife and RearmObsidianKnife (Trecena.sol lines 396-496) hash an EIP-712 message that names msg.sender as caller, the warrior, the cycle and an expiry, recover it with OpenZeppelin ECDSA (plain ecrecover with all gas) and revert unless the result equals TemploMayor, an immutable set in the constructor (lines 35, 153). Ready sets approvedUntilCycle for the warrior argument (line 421); Disarm and Rearm set or clear isRevoked. SunOffering and MoonOffering require that approval (line 599). ReceiveRewards pays a warrior from msg.sender's own offerings with no signature (line 672). TemploMayor at the block is 0x76e5880b48a963b1a5e10307e03cf1e75e29163f, an account with no code that has sent no transaction (presumed live). Under EIP-8151 a TemploMayor with real code recovers nothing, so approvals submitted by warriors or a relayer fail. The contract holds 5,355,238 USDC units, equal to pendingVemanaBalance, a fee pool paid as a bonus to future winning offerings (lines 761, 763). Amended text: the warrior submits the approval and loses the entry when it fails; the key does not lose. The key's account could send approvals itself and vouch, but no warrior can make it do so, and no function replaces the key: unfixed third-party (patterns.md PQ-17; #4883).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the three functions call ECDSA.recover only (lines 416, 445, 486).
- Ruled out: a way to replace the key: TemploMayor is immutable (line 35) and the contract has no owner, admin or proxy.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls the ecrecover builtin, which forwards all gas (ECDSA.sol line 148).
- Ruled out: warriors' own deposits locked: ReceiveRewards needs no signature (line 672) and the USDC held equals the fee pool.
- Ruled out: a full token list: only USDC was read; other tokens it may hold were not listed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
