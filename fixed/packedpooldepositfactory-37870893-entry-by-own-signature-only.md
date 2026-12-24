---
id: packedpooldepositfactory-37870893-entry-by-own-signature-only
format: 2
title: Depositors whose accounts take real code can no longer join a launch
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the launcher loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  name: PackedPoolDepositFactory
  code: verified
  code_url: https://etherscan.io/address/0x378708937b65cbec6c5f1cf5205960b12c9eb6ab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell depositors to spend their seats or withdraw before moving their accounts to real code; withdraw stays
  open after.
evidence_level: source
checks:
- id: recover
  source: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  file: src/launchpad/PackedPoolDepositFactory.sol
  line: 267
  has: ECDSA.tryRecover(digest, s.signature);
  says: each seat's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: payer
  source: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  file: src/launchpad/PackedPoolDepositFactory.sol
  line: 268
  has: if (err != ECDSA.RecoverError.NoError || signer != s.payer) return 5;
  says: the seat counts only when the recovered address is the payer whose deposit pays
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spend
  source: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  file: src/launchpad/PackedPoolDepositFactory.sol
  line: 227
  has: deposits[s.payer] -= s.amount + s.bid;
  says: a seat that passes is paid from the payer's deposit
  for:
  - what
  - justification

- id: skip
  source: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  file: src/launchpad/PackedPoolDepositFactory.sol
  lines:
  - 220
  - 225
  has: emit SeatSkipped(tokenAddr, s.payer, s.amount, why);
  says: a seat that fails the check is skipped and the launch goes on
  for:
  - evidence-1
  - what
  - justification

- id: deposit
  source: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  file: src/launchpad/PackedPoolDepositFactory.sol
  line: 89
  has: deposits[msg.sender] += msg.value;
  says: a deposit is the depositor's own ether, in its name
  for:
  - whose
- id: withdraw
  source: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  file: src/launchpad/PackedPoolDepositFactory.sol
  lines:
  - 95
  - 100
  has: '(bool paid,) = msg.sender.call{value: amount}("");'
  says: withdraw returns the caller's deposit by a direct call with all gas, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no1271
  selector: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  absent: true
  says: the code has no ERC-1271 isValidSignature call
  fn: isValidSignature(bytes32,bytes)
  for:
  - notes
- id: count
  call: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  fn: count()(uint256)
  is: '5'
  says: 5 coins were launched through this factory by the block
  for:
  - evidence-3
- id: total
  call: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  fn: totalDeposits()(uint256)
  is: '0'
  says: no deposit is held at the block
  for:
  - evidence-3
- id: launcher
  source: '0x378708937b65cbec6c5f1cf5205960b12c9eb6ab'
  file: src/launchpad/PackedPoolDepositFactory.sol
  line: 256
  has: return seatDigest(packId, msg.sender, s.payer, s.recipient, s.maxAmount, s.bid, s.minTokensOut, s.deadline);
  says: the seat digest binds the launcher as msg.sender, who sends the launch that checks it
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37870893, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PackedPool deposit factory: a seat in a launch counts only if the depositor''s ECDSA signature recovers
    to the payer (lines 267-268), and the launcher sends the launch (check launcher, line 256); the depositor''s
    deposit leaves by withdraw with all gas, no signature; count() 5, totalDeposits() 0. PQ-21 INFORMATIONAL migration
    notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the signer loses and someone
    else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule.
    Refuter agreed with the earlier text.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. PackedPool deposit factory: a seat in a launch counts only if the depositor's ECDSA signature recovers to the payer (lines 267-268), and the launcher sends the launch (check launcher, line 256); the depositor's deposit leaves by withdraw with all gas, no signature; count() 5, totalDeposits() 0. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule. Refuter agreed with the earlier text."
  claims: "45411ca9dc386e6713ae74bcd1e20147d49f35c51d6793cb6f276d4d64e6b3a4"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the launcher sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the launcher loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "ae59f3d627291c3a4b026d28ce97af153da1e25f2d89041d50186a4e1cb06822"

related: []
---

## What happens

A depositor buys into another wallet's coin launch from its deposit only with its ECDSA signature. The launcher sends that launch and loses it if a depositor's signature fails, so it can call the depositor's wallet first. Withdraw still returns a deposit by direct call.

## Evidence

- [_check](https://etherscan.io/address/0x378708937b65cbec6c5f1cf5205960b12c9eb6ab#code) recovers the seat signature with ECDSA and skips the seat unless it is the payer's.
- [withdraw](https://etherscan.io/address/0x378708937b65cbec6c5f1cf5205960b12c9eb6ab#code) returns a deposit to the caller with all remaining gas, no signature needed.
- At the [contract](https://etherscan.io/address/0x378708937b65cbec6c5f1cf5205960b12c9eb6ab#code)'s block, 5 coins were launched and no deposit is held.

## Reviewer notes

### Mechanism

launchFromDeposits and launchRewardFromDeposits (lines 141-184) call _fill, which for each seat calls _check (lines 260-270). _check builds the EIP-712 Seat digest bound to the launcher (msg.sender, line 256), then ECDSA.tryRecover(digest, signature) and returns reason 5 unless the recovered address equals s.payer (lines 267-268). A seat that passes debits deposits[s.payer] by amount plus bid (line 227) and buys for the seat's recipient in the opening; a failing seat is only skipped with SeatSkipped (lines 221-225). deposit (lines 87-92) credits msg.sender; withdraw (lines 95-102) pays the caller with a plain call forwarding all gas, so a depositor with real code keeps its money. The base launch paths (PackedPoolFactory) buy only from the launcher's own msg.value, so a depositor's own deposit enters a pack only through its signature. The launcher sends the call and loses by it (the seat launch fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a payer with code: _check uses only ECDSA.tryRecover (lines 267-268), and selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a locked deposit: withdraw (lines 95-102) is a direct call by the depositor forwarding all gas, not a 2,300-gas transfer, so nothing it holds is locked.
- Ruled out: a rated finding (signature rechecked later): the signature is checked in the same launch that spends it, and the depositor can withdraw before any launch, so nobody relies on it beforehand.
- Ruled out: an upgrade or admin path: the contract is not a proxy and has no owner (tool facts); nothing replaces the check.
- Covered by the amended text: the sender loses or earns by the call.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
