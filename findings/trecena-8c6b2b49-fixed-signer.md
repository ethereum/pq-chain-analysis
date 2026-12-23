---
id: trecena-8c6b2b49-fixed-signer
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
  address: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  name: Trecena
  code: verified
  code_url: https://etherscan.io/address/0x8c6b2b4991f2b3ba846027a6097c93437269cf66#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the approval key''s account free of real code, or deploy a new contract with an approval key that can be replaced.'
evidence_level: source
checks:
- id: ready
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  line: 401
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: ReadyObsidianKnife reverts unless the recovered signer is TemploMayor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rearm
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  lines:
  - 471
  - 476
  has: approvedUntilCycle[warrior] = trecenaCycleId + APPROVAL_CYCLE_COUNT - 1;
  says: RearmObsidianKnife restores approval only after the same TemploMayor check
  for:
  - what
- id: immutable
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  line: 34
  has: address public immutable TemploMayor;
  says: the signer key is an immutable
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  line: 151
  has: TemploMayor = _TemploMayor;
  says: the key is assigned once, in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  line: 605
  has: if (approvedUntilCycle[warriorAddress] == 0 || approvedUntilCycle[warriorAddress] < trecenaCycleId) revert
    WarriorNotApprovedForTrecenaCycle();
  says: an offering reverts unless the warrior is approved for the current cycle
  for:
  - what
- id: submit
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  lines:
  - 381
  - 391
  has: msg.sender,
  says: ReadyObsidianKnife is external with no caller check; the caller is only part of the signed message
  for:
  - action
  - justification
  - notes
  - what
- id: claim
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  line: 701
  has: usdcToken.safeTransfer(warriorAddress, reward);
  says: ReceiveRewards pays the warrior's reward or refund in USDC
  for:
  - evidence-3
  - what
  - whose
- id: claimer
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  lines:
  - 664
  - 678
  has: address warriorAddress = msg.sender;
  says: ReceiveRewards takes only a cycle id and pays msg.sender, with no signature
  for:
  - evidence-3
  - what
- id: deposit
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  line: 651
  has: usdcToken.safeTransferFrom(warriorAddress, address(this), grossAmount);
  says: the USDC the contract holds comes from warriors' offerings
  for:
  - whose
- id: mayor
  call: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  fn: TemploMayor()(address)
  is: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  says: the signer key at the block
  for:
  - evidence-2
  - what
- id: mayor-code
  code: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  is: empty
  says: the key's account has no code and no delegation
  for:
  - evidence-2
- id: mayor-nonce
  nonce: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  is: 0
  says: the key's account has never sent a transaction
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  is: 3000000
  says: the contract holds 3 USDC
  for:
  - whose
- id: vemana
  call: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  fn: pendingVemanaBalance()(uint256)
  is: 85000
  says: 0.085 USDC of fees waits to be paid out through later offerings
  for:
  - notes
- id: kyc
  source: '0x8c6b2b4991f2b3ba846027a6097c93437269cf66'
  file: Trecena.sol
  line: 406
  has: approvedUntilCycle[kycApprovedAddress] = trecenaCycleId + APPROVAL_CYCLE_COUNT - 1;
  says: the approved warrior is an argument separate from the caller, so the key's own account can send the approval
  for:
  - action
  - justification
  - notes
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8c6b2b49, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title: approvals need not stop; ReadyObsidianKnife has no caller gate and approves the
    named kycApprovedAddress, so TemploMayor''s holder can send approvals from its own account and vouch; what-3/justification:
    ''warriors submit the signatures'' is the current off-chain flow, not enforced by the code; that users cannot
    vouch does not matter when the signer itself may submit; unfixed (third-party): the signed act moves no money
    (claims need no signature) and the one who must act can vouch, so (the card was edited after this answer)'
- who: reader-196, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter disagreed: the key''s own account can send approvals (lines 386, 406), so I removed unfixed
    and rewrote the card. Then, on the 883469f7 refuter''s point, I reworded what-2 and the action to ''vouches
    in the transaction'' instead of ''sends itself''. Corrected by reader-196; the refuter''s answer is in refute-before-edit.json'
- who: "reader-196"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TemploMayor immutable (Trecena.sol:34,151), checked at 401/430/471; caller is only hashed (391) and the warrior is a separate argument (406), so the key can send and vouch itself"
  claims: "18e3c2c5d4b8eb3bb06b01ecc494a29c05dbde434ebf48150983b4b737d8a280"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the warrior or bettor sends the fixed key's approval and loses the entry; nobody who loses can make the immutable key vouch, and no function replaces it"
  claims: "81859c4700bb5324a047d7508b548204e96b494d494f3d1166b66b12ab3f917a"
related: []
---

## What happens

Warriors offer USDC only after one key, fixed at deployment, signs their approval. If that key's account takes real code, the approvals warriors send fail: they lose the entry, the key does not, and they cannot make it vouch. An EIP-7702 delegation keeps working; payouts need no signature.

## Evidence

- [ReadyObsidianKnife](https://etherscan.io/address/0x8c6b2b4991f2b3ba846027a6097c93437269cf66#code) approves a warrior only if the signer equals the immutable TemploMayor key.
- The [TemploMayor key](https://etherscan.io/address/0x76e5880b48a963b1a5e10307e03cf1e75e29163f) is an account without code that has never sent a transaction.
- [ReceiveRewards](https://etherscan.io/address/0x8c6b2b4991f2b3ba846027a6097c93437269cf66#code) pays a warrior's winnings or refund of a past cycle without any signature.

## Reviewer notes

### Mechanism

ReadyObsidianKnife (lines 381-408), DisarmObsidianKnife (410-449) and RearmObsidianKnife (451-481) hash an EIP-712 message that binds msg.sender, the warrior, the current cycle and an expiry, recover it with OpenZeppelin ECDSA.recover, and revert unless the result equals TemploMayor, an immutable set only in the constructor (lines 34, 151). Ready and Rearm set approvedUntilCycle for 13 cycles; Disarm revokes. SunOffering and MoonOffering (via _executeOffering, line 605) revert unless approvedUntilCycle covers the current cycle. Any caller may submit a signature: there is no caller gate, and the caller is only part of the signed message. Under EIP-8151 a TemploMayor account with real code makes the recovery return nothing, ECDSA.recover reverts, and no warrior can be approved, revoked or restored; existing approvals run out within 13 cycles. ReceiveRewards (lines 664-704) pays msg.sender its winnings, or its offering back when no pool wins, with no signature, so deposits stay claimable. At the block TemploMayor is 0x76e5880b48a963b1a5e10307e03cf1e75e29163f, an account without code and with nonce 0, and the contract holds 3 USDC. Amended text: the warrior submits the approval and loses the entry when it fails; the key does not lose. The key's account could send approvals itself and vouch, but no warrior can make it do so, and no function replaces the key: unfixed third-party (patterns.md PQ-17; #4883).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the three knife functions compare ECDSA.recover with TemploMayor and nothing else (lines 401, 430, 471).
- Ruled out: a direct path to approval without a signature: approvedUntilCycle is written only at lines 406, 437, 442 and 476, each after the signature check.
- Ruled out: a way to replace the key: TemploMayor is immutable, assigned only in the constructor (lines 34, 151), and the contract is not a proxy and not upgradeable (scaffold facts).
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas, so the new price fixes no amount here.
- Ruled out: funds locked by the migration: offerings and refunds leave by ReceiveRewards without a signature (line 701). Only the undistributed fee pool, 85,000 USDC base units (0.085 USDC) at the block, is paid out solely through later offerings, and it also stays whenever nobody offers today.
- Ruled out: holdings beyond USDC were not read: no other token balance is claimed on the card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
