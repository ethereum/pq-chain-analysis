---
id: escrow-v1-0-b221ac66-own-signature-only-exit
format: 2
title: OpenBazaar escrow parties must release open escrows before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if escrow parties move their own accounts to real code; enough of them can sign a release
  first.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  name: Escrow_v1_0
  code: verified
  code_url: https://etherscan.io/address/0xb221ac6622ae5348375d0048dcff0049ebb97d89#code
  copies: 2
  family: 96eb1434467e389fe616b44c345fab2d
  upgradeable: 'no'
value:
  usd: 354
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Buyers, sellers and moderators with open escrows: sign their release before moving your account to real
  code.'
evidence_level: source
checks:
- id: recover
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  line: 617
  has: address recovered = ecrecover(
  says: each signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  line: 625
  has: transactions[scriptHash].isOwner[recovered]
  says: the recovered address must be one of the escrow's parties
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  lines:
  - 494
  - 500
  has: Min number of sigs not present and seller did not sign
  says: below the threshold, release needs the timeout and the seller's signature
  for:
  - action
  - what
- id: transfer
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  line: 542
  has: destinations[i].transfer(amounts[i]);
  says: ETH is sent with a 2,300-gas transfer
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  is: '196250688495948377'
  says: the escrow holds 0.196 ETH
  for:
  - what
  - whose
- id: execute-open
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  lines:
  - 364
  - 375
  has: inFundedState(scriptHash)
  says: execute is external with only the escrow-exists and funded modifiers, so any party can send it
  for:
  - notes
- id: dest-party
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  line: 529
  has: t.isOwner[destinations[i]],
  says: every payout destination must be one of the escrow's parties
  for:
  - notes
- id: dest-signed
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  line: 607
  has: destinations,
  says: the destinations are part of the hash the parties sign
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b221ac66, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''unless the new code accepts a 2,300-gas transfer'' does not unlock an escrow with too
    few signers; the 2,300-gas transfer only decides whether a migrated party can be paid, which others avoid by
    paying another party; justification: ''each can release first'' is false: in a 2-of-3 escrow a buyer or moderator
    needs a second signature; only the seller after the timeout (passed for the open escrows read) releases alone
    (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenBazaar escrow (0.196 ETH over 122 escrows): each escrow releases on enough of its own parties''
    ECDSA signatures, checked in the same execute call, or the seller alone after the timeout; payouts use 2,300-gas
    transfers. Re-rated HIGH to INFORMATIONAL, PQ-16 (not PQ-15: no signature another party relied on is re-checked
    later). The refuter objected that a buyer or moderator cannot release alone and that the 2,300-gas clause did
    not unlock anything; the reader corrected the justification and what-2.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: a party owed the money sends execute itself (no caller gate, execute-open), its own wallet vouches, and it calls the co-signers' wallets first so they vouch in the same transaction (recover, owner-check, threshold); the payout goes to the party destinations they signed (dest-signed, dest-party)."
related: []
---

## What happens

This escrow holds 0.196 ETH that leaves only when enough of an escrow's own parties sign, or the seller alone after its timeout. A party whose account takes real code stops counting, so an escrow locks once too few of its signers remain without code.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0xb221ac6622ae5348375d0048dcff0049ebb97d89#code) recovers each signature and requires an escrow party.

## Reviewer notes

### Mechanism

execute (lines 364-404) is callable by anyone; _verifySignatures (585-634) recovers each signature with ecrecover and requires the address to be one of the escrow's parties (isOwner). _verifyTransaction (467-502) needs the threshold of signatures, or after the timeout the seller's. _transferFunds sends ETH with transfer (2,300 gas) to parties only. No caller-based release and no ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct-call release: execute never checks msg.sender (lines 364-404).
- Ruled out: ERC-1271: none in the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/: the party owed the money sends execute, vouches with its own wallet and calls its co-signers' wallets first.
