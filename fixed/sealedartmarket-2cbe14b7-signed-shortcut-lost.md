---
id: sealedartmarket-2cbe14b7-signed-shortcut-lost
format: 2
title: Art market traders lose signed offers when moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a trader who moves to real code; it can still send its own side of an offer directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  name: SealedArtMarket
  code: verified
  code_url: https://etherscan.io/address/0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c#code
  copies: 2
  family: 4b5a2c8efebf6a968e3bac90bc071c7f
  upgradeable: 'no'
  admin: '0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c'
value:
  usd: 22120
  whose: users
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Tell traders to send their own side of an offer with matchOrders once their accounts take real code.
evidence_level: source
checks:
- id: sig
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/EIP712.sol
  lines:
  - 47
  - 48
  has: ecrecover(
  says: signatures are recovered with ecrecover and the result returned
  for:
  - justification
  - what
- id: bidchk
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  line: 331
  has: require(_verifyBid(bid) == bidWinner.winner, "!winner");
  says: a sale settles only on the winner's signed bid
  for:
  - notes
- id: buyerdirect
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 408
  - 410
  has: if (msg.sender != sequencerStamp.buyer) {
  says: the buyer's signature is checked only when the buyer does not send the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sellerdirect
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 412
  - 416
  has: if (msg.sender != sequencerStamp.seller) {
  says: the seller's signature is checked only when the seller does not send the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 122
  - 124
  has: _balances[receiver] += msg.value;
  says: users deposit ETH credited to their balance
  for:
  - what
  - whose
- id: startw
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 147
  - 149
  has: pendingWithdrawals[msg.sender][block.timestamp][nonce] = amount;
  says: any user starts a withdrawal without a signature
  for:
  - what
- id: execw
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 161
  - 166
  has: _withdraw(amount);
  says: after the delay the user's pending withdrawal is paid without a signature
  for:
  - evidence-2
  - what
  - whose
- id: delay
  call: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  fn: forcedWithdrawDelay()(uint256)
  is: '172800'
  says: the forced withdrawal delay is two days at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cbe14b7-s, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: a sealed bid has no direct path (settleAuction always recovers the bid, lines 325-331),
    so it is PQ-21, not a signed shortcut; PQ-19 fits only the signed offers of matchOrders; title: built on the
    sealed bids, for which the card''s PQ-19 line ''the direct call still works'' is false; this card should be
    about traders losing signed offers, and the bids should go on a PQ-21 notice (INFORMATIONAL either way) (the
    card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SealedArtMarket (verified): matchOrders checks a buyer''s or seller''s ECDSA-signed offer only
    when that party does not send the call itself (the sequencer''s attestation is the other row), and deposits
    leave by an unsigned two-day withdrawal. A trader whose account takes real code loses only signed offers: a
    migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. The refuter objected that sealed bids
    have no direct path (settleAuction requires the winner''s signed bid, lines 315-337), so PQ-19''s ''the direct
    call still works'' does not hold for them; the reader read the code, agreed, narrowed this card to signed offers
    (title, justification, action, both sentences) and added the sealed bids as their own row (entry-by-own-signature-only).'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: matchOrders (SealedArtMarket.sol 408-416) skips a party's ecrecover check when it sends the call itself; deposits leave by start/executePendingWithdrawal after 172800 s"
  claims: "ab5de0b2f4365ee8ebb9efc350064bab9ae9586216eb2f52ce845b7d38b8c38d"
related: []
---

## What happens

This NFT market holds ETH deposits and matches offers that buyers and sellers sign with ECDSA. A trader whose account takes real code can no longer sign an offer but can send its side directly; EIP-7702 delegations keep working. Deposits still leave by a delayed withdrawal that needs no signature.

## Evidence

- [matchOrders](https://etherscan.io/address/0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c#code) skips a party's signature when that party sends the call itself.
- [executePendingWithdrawal](https://etherscan.io/address/0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c#code) returns a deposit after the delay with no signature.

## Reviewer notes

### Mechanism

EIP712._verifySig (lines 45-50) returns the ecrecover result. settleAuction (SealedArtMarket.sol 316-338) requires _verifyBid(bid) == bidWinner.winner (line 331) and the settle sequencer's signature, then debits the winner's deposit. matchOrders (397-448) checks the buyer's and seller's signed offers only when msg.sender is not that party (lines 408-416), and always needs the sequencer's attestation (line 440). Users' deposits (deposit, line 122) leave by withdraw with a sequencer signature, or by startWithdrawal then executePendingWithdrawal after forcedWithdrawDelay (2 days at the block), with no signature. Under EIP-8151 a user whose account has real code recovers to nothing, so its bids fail and its offers must be sent by itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: _verifySig (EIP712.sol 45-50) has none.
- Ruled out: locked deposits: executePendingWithdrawal (lines 161-167) pays the caller with a full-gas call, no signature.
- Ruled out: the sequencer and settle sequencer keys (owner-replaceable by changeSequencer) are the other row of this address (rotate-signer-before-migrating), not this card.
- Ruled out: sealed bids: settleAuction (lines 315-337) settles only on the winner's signed bid, with no direct path; that is a different issue (entry by one's own signature), filed as its own row of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
