---
id: lottery-e16a567e-fixed-gas-recovery
format: 2
title: Lottery can never pay a winner once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Every draw fails on a fixed 3,000-gas recovery, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  name: Lottery
  code: verified
  code_url: https://etherscan.io/address/0xe16a567ea438a81994ec7859b9abb0184f3d6028#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Retire this lottery: its code cannot change, and once EIP-8151 is live no draw can pass.'
evidence_level: source
checks:
- id: gas
  source: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  file: Lottery.sol
  line: 1004
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: signature recovery gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gas-bytes
  bytecode: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  has: 6001610bb8f1
  says: the deployed code calls the precompile 0x01 with 3,000 gas
  for:
  - action
  - evidence-1
  - justification
- id: sig
  source: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  file: Lottery.sol
  line: 946
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;
  says: the proof check fails when the session key signature does not recover
  for:
  - what
- id: fail
  source: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  file: Lottery.sol
  lines:
  - 1086
  - 1087
  has: stage = 3;
  says: a failed proof ends the game without paying
  for:
  - evidence-2
  - what
- id: pay
  source: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  file: Lottery.sol
  line: 1093
  has: winningaddr.transfer(this.balance);
  says: the winner is paid only on a passed proof
  for:
  - evidence-2
  - what
- id: exit
  source: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  file: Lottery.sol
  lines:
  - 1149
  - 1153
  has: tickets[i].transfer(exit_amount);
  says: the owner's exit refunds the balance to ticket holders
  for:
  - notes
- id: no-upgrade
  selector: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: owner
  storage: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  slot: '0xe'
  is: '0x0000000000000000000000008c9bb9c5632309dc9bcc60e2e5a21cc6da7a1079'
  says: the owner is 0x8c9b...1079
  for:
  - whose
- id: owner-nonce
  nonce: '0x8c9bb9c5632309dc9bcc60e2e5a21cc6da7a1079'
  min: 1358
  says: the owner account is live
  for:
  - notes
- id: stage
  call: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  fn: stage()(uint256)
  is: '2'
  says: the game awaits the random draw
  for:
  - what
- id: start
  call: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  fn: startTime()(uint256)
  is: '1533144812'
  says: the last game started on 2018-08-01
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  is: '0'
  says: the lottery holds no ETH
  for:
  - what
  - whose
- id: oc1-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: oracle sender count in 2021
  for:
  - what
- id: oc1-b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged since
  for:
  - what
- id: oc2-a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: oracle sender count in August 2021
  for:
  - what
- id: oc2-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: count in January 2022
  for:
  - what
- id: oc2-c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - what
- id: cb-resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet resolver points to the connector 0x3dbd...dcf6
  for:
  - notes
- id: cb-zero
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the connector's callback address is zero, so no callback can arrive
  for:
  - notes
- id: newgame-stage3
  source: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  file: Lottery.sol
  line: 1100
  has: if((stage == 3)&&(msg.sender == owner)){
  says: a new game needs stage 3
  for:
  - notes
- id: stage2
  call: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  fn: stage()(uint256)
  is: '2'
  says: the contract is stuck at stage 2
  for:
  - notes
- id: one-ticket
  call: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  fn: numTickets()(uint256)
  is: '2'
  says: one ticket was sold
  for:
  - what
  - whose
- id: ticket-owner
  call: '0xe16a567ea438a81994ec7859b9abb0184f3d6028'
  fn: tickets(uint256)(address)
  args:
  - '1'
  is: '0x8c9bb9c5632309dc9bcc60e2e5a21cc6da7a1079'
  says: the only ticket holder is the owner
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-e16a567e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: path-closed: the draw path is already dead (oracle cbAddress is 0 at the pinned block, the oracle
    silent since 2022, stage stuck at 2), so EIP-8151 breaks nothing that works; the card should be removed, or
    kept as a notice of a dead contract at most; severity: CRITICAL is wrong for $0 with no reachable draw and no
    new game possible; whose: not users'' funds; the only ticket (numTickets 2) is held by the owner and the balance
    is 0; action: newGame needs stage 3 and the contract is stuck at 2, so '' (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Lottery (verified): the winner is paid only after the Oraclize randomDS proof passes, and its
    safer_ecrecover gives the precompile a constant 3,000 gas (Lottery.sol:1004); no upgrade. Re-rated MEDIUM ->
    CRITICAL PQ-14 (AGENTS.md: fixed gas with no update path, whatever it holds). The refuter argued for removal
    or a lower rating because the draw cannot happen today (the Oraclize connector''s callback address is zero;
    stage 2; 0 ETH); the reader keeps the card: value and dormancy never change the rating, and the oracle can set
    a callback address again (not closed for good). Reader corrections from the refuter: whose is the operator (the
    only ticket is the owner''s, balance 0), the action no longer suggests starting no new game (newGame needs stage
    3), and what-3 states the one owner ticket (refuter''s checks added). Filed as a candidate under the lead''s
    ruling (option A): it waits for a reader of another model family (#662), listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: call(3000) (Lottery.sol:1004) in verifySig; failed proof sets stage=3 with no payout (1086-1087); node: stage 2, 0 ETH, the only ticket is the owner's"
  claims: "55e175fd76908829bee91ad30cab4af3cab634ecaf0505e30e861aadafd46cc1"
related: []
---

## What happens

The lottery pays its winner only after checking the oracle's randomness proof, whose recovery gets a fixed 3,000 gas. Under EIP-8151 every draw fails and pays nobody. Its last game, from 2018, holds no ETH and only the owner's ticket; Oraclize's known senders have been silent since January 2022.

## Evidence

- The [verified source](https://etherscan.io/address/0xe16a567ea438a81994ec7859b9abb0184f3d6028#code) calls the recovery with call(3000, 1, ...) inside the proof check.
- On a failed proof the [callback](https://etherscan.io/address/0xe16a567ea438a81994ec7859b9abb0184f3d6028#code) only ends the game; the winner is paid only when the proof passes.

## Reviewer notes

### Mechanism

__callback (lines 1082-1096) runs oraclize_randomDS_proofVerify__returnCode on the Ledger randomness proof. proofVerify__main checks the session key signature with verifySig (line 946), which recovers through safer_ecrecover: inline assembly call(3000, 1, 0, size, 128, size, 32) (line 1004; bytecode 6001610bb8f1). Under EIP-8151 a recovery costs more than 3,000 gas, the call fails, sigok is false, the proof is rejected, and the callback sets stage = 3 without paying (lines 1086-1087). The pot stays in the contract; the owner's exit() (lines 1149-1153) splits the balance among ticket holders, and newGame resets tickets. No proxy, no upgrade function, owner fixed in the constructor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or update path: upgradeTo absent, upgradeable no per the tool; the gas is a literal in the code.
- Ruled out: stranded funds today: the balance at the block is 0; the last game (stage 2) holds one ticket, owned by the owner himself.
- Ruled out: a dead owner: the owner (slot 14) is an account without code that has sent 1,358 transactions.

### Questions

- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
