---
id: orchidlottery-ce259a83-signed-shortcut-lost
format: 2
title: Orchid lottery tickets stop paying once their signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the funder and the signer can already pay the pot out.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  name: OrchidLottery
  project: orchid
  code: verified
  code_url: https://etherscan.io/address/0xce259a837137b4515118a07f4fefd1c59eb5c62e#code
  copies: 2
  family: 61875056137cafd657aefd3ae91d04e5
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Move ticket signing to a new signer key before a signer's account takes real code; that account can still
  pay recipients directly with give.
evidence_level: source
checks:
- id: ecdsa
  source: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  file: lottery.sol
  line: 235
  has: address signer = ecrecover(
  says: grab recovers the ticket signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: pays
  source: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  file: lottery.sol
  line: 262
  has: take(funder, signer, recipient, amount, receipt);
  says: grab pays from the pot of the funder and the recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: take
  source: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  file: lottery.sol
  lines:
  - 184
  - 209
  has: require(token_.transfer(recipient, amount));
  says: take moves the pot's tokens to the recipient
  for:
  - evidence-2
- id: give
  source: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  file: lottery.sol
  lines:
  - 265
  - 268
  has: address signer = msg.sender;
  says: give pays from the pot with the caller as signer, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  file: lottery.sol
  lines:
  - 292
  - 293
  has: if (escrow != 0)
  says: pull waits for the unlock time only when it takes escrow; the unescrowed amount leaves at once
  for:
  - justification
- id: push
  source: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  file: lottery.sol
  lines:
  - 127
  - 132
  has: pot.offset_ = lotteries_[funder].keys_.push(signer);
  says: push opens a pot for any signer address the funder names
  for:
  - action
- id: funder
  source: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  file: lottery.sol
  line: 128
  has: address funder = msg.sender;
  says: any account funds its own pots with its own tokens
  for:
  - whose
- id: token
  call: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  fn: what()(address)
  is: '0x4575f41308ec1483f3d399aa9a2826d74da13deb'
  says: the lottery pays in OXT
  for:
  - what
- id: balance
  call: '0x4575f41308ec1483f3d399aa9a2826d74da13deb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  is: '0'
  says: the lottery holds no OXT at the block
  for:
  - what
- id: no1271
  selector: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: allgas
  bytecode: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  has: 5afa
  says: the static calls forward all remaining gas
  for:
  - notes
- id: team
  source: '0xce259a837137b4515118a07f4fefd1c59eb5c62e'
  file: lottery.sol
  line: 2
  has: The Orchid Authors
  says: the source is copyright the Orchid authors
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-ce259a83, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Orchid OrchidLottery (a third deployment; it holds no OXT): grab pays a recipient on a ticket whose
    signer comes from ecrecover. Not PQ-15: the funder''s pull waits only when it takes escrow, so it can withdraw
    the rest of the pot at once, and the signer can pay the pot out by a direct give call with no signature (lines
    265-268). Moved from PQ-15 CRITICAL to PQ-19 signed-shortcut-lost, INFORMATIONAL, as the lane''s other OrchidLottery
    rows. Anyone can still open a pot with push, so the path is not closed. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: grab recovers the signer by ecrecover (lottery.sol:235) and pays via take (262); give (265-268) pays with msg.sender as signer; what()=OXT, balance 0 on node"
  claims: "e834810d8ad6b229c3382b1fb59c9e95bcce3e8377d93dbb5f52fbbcedd5df47"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lottery.sol:235-268 establishes the lost ECDSA ticket path and surviving direct give; 187-209 and 271-301 support the corrected payout limits and escrow exit, and the brief lists no duplicate."
  claims: "3a0b9fb6461209afe7aa140fb77fd4431d05d39aff87007b604dedea473b8eae"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 2 of lottery.sol in the verified source reads \"Copyright (C) 2017-2019  The Orchid Authors\"."
  claims: "6544c28a771fc4e838d955d2ca1503c1ed4f22cc32f6af79fb3bd4adcfdf7c37"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: orchid: lottery.sol:2 reads \"The Orchid Authors\"; all 12 checks and the header facts hold on the node"
  claims: "d690550b799572f2fd9fd228e36577f225a50c3997b48cfc855d7dcb6ea8d881"
related: []
---

## What happens

This Orchid lottery pays a ticket from the pot of the funder and the signer that ECDSA recovers from the ticket. A signer whose account takes real code gets nothing paid by its tickets; an EIP-7702 delegation keeps working, and it can still pay directly. At the block it holds no OXT.

## Evidence

- [grab](https://etherscan.io/address/0xce259a837137b4515118a07f4fefd1c59eb5c62e#code) recovers the ticket signer with ecrecover and pays from that signer's pot.
- [give](https://etherscan.io/address/0xce259a837137b4515118a07f4fefd1c59eb5c62e#code) pays from the pot of the caller as signer, with no signature.

## Reviewer notes

### Mechanism

grab (lines 220-263) hashes the ticket, recovers the signer with ecrecover (line 235) and calls take(funder, signer, recipient, amount) (line 262), which pays from the pot lotteries_[funder].pots_[signer] (lines 184-216). Under EIP-8151 a signer whose account has real code recovers no address and grab reverts. give (lines 265-268) does the same payment with msg.sender as signer, so the signer keeps a direct path. The funder can pull the pot's unescrowed amount at any time (pull, lines 285-302: only escrow waits for warn plus one day), and the signer itself can pay the pot out with give, so a recipient holding tickets never relied on anything the signer could not already take back: migrating adds nothing, a notice rather than a rated finding. push (lines 127-139) lets any funder open a pot for any new signer address. The contract holds 0 OXT at the block, so no pot holds anything; anyone can push again, so the path is not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a ticket checked later that the recipient relied on: the funder withdraws the unescrowed amount with pull at once (lines 292-293 wait only for escrow), and the signer can pay that unescrowed balance to any address with give, so the issuer can already take back what tickets promise. give does not pay escrow; the funder withdraws escrow through pull after warn's one-day delay.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount to the precompile: both STATICCALLs in the runtime code take GAS just before the call (bytes 5afa), so all gas is forwarded.
- Ruled out: a proxy or upgrade path: the tool read no proxy slots and no DELEGATECALL; no owner.
- Team: line 2 of lottery.sol in the verified source reads "Copyright (C) 2017-2019  The Orchid Authors".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
