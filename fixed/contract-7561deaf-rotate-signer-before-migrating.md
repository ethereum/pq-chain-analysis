---
id: contract-7561deaf-rotate-signer-before-migrating
format: 2
title: A partner losing real-code signing costs stakers their bonus rate, not itself
status: candidate
severity: INFORMATIONAL
justification: A partner's stored weight raises the staker's rate only while it still signs with ECDSA; the owner
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  code: decompiled
  code_url: code/0x2befa07f25a03a6aa7e5928a13a5df78428471bb8370130157070593d49503df.sol
  copies: 3
  family: 645c43903f825a78733e73fe0b7d0adb
  upgradeable: 'no'
  admin: '0x627282925bc2bafc5e58d07adefd02306f3e7ca0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 225
impact: liveness
action: Register a replacement partner key via the owner-only function (0xe0fdb1c0) before that partner's account
  takes real code.
evidence_level: bytecode
checks:
- id: emptyskip
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 5b81516000901561139757
  says: an empty partner-signature array (length zero) jumps past the recovery to pc 0x1397
  for:
  - what
- id: directstake
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 5b6007546040516323b872dd60e01b8152
  says: pc 0x1397 calls transferFrom to take the stake, reachable with no signature
  for:
  - what
- id: ecdsa
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: a non-empty array is recovered with OpenZeppelin ECDSA
  for:
  - justification
  - what
- id: lookup
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 6001600160a01b038082166000818152600f602052
  says: the recovered address is the key into the partner map at slot 15
  for:
  - justification
  - what
- id: active
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 5b805460ff166112a057
  says: the partner entry's active byte must be set
  for:
  - justification
  - what
- id: partner-sum
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 600181015461137c9087613724565b955050
  says: each partner entry's weight field is added to a running sum
  for:
  - evidence-1
  - justification
  - what
- id: rate
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 87600201548961220291906137d3565b61220c9190613808565b876001015461221b9190613724
  says: rate = the term's base field plus the sum times the term's bonus field, divided by 1e18
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: term-config
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 60ff83166000818152601060205260408120
  says: the term settings are keyed by the number of years in the slot-0x10 map
  for:
  - evidence-1
- id: dispatch
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 61029f6107b43660046135fe565b611bb456
  says: selector 0xe0fdb1c0's body jumps to the owner check at 0x1bb4
  for:
  - action
  - evidence-2
- id: ownercheck
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 5b6000546001600160a01b03163314611bde57
  says: at 0x1bb4 the caller must equal the owner in slot 0
  for:
  - action
  - evidence-2
- id: register
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 6000928352600f8652969091208551815460ff1916901515178155
  says: the owner-only function writes a partner entry and its active flag into the map at slot 15
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  fn: owner()(address)
  is: '0x627282925bc2bafc5e58d07adefd02306f3e7ca0'
  says: the owner
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0x627282925bc2bafc5e58d07adefd02306f3e7ca0'
  is: empty
  says: the owner is a plain account that can call
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x627282925bc2bafc5e58d07adefd02306f3e7ca0'
  is: 9
  says: the owner has sent nine transactions
  for:
  - notes
- id: register-tx
  tx: '0xb1a49305764fa958205c668d4bf4e24be4ec406a77ebba79881671e8e0fd43fe'
  to: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  ok: true
  says: the owner's registration of the one partner, in block 14,501,030
  for:
  - what
  - justification
  - notes
- id: partner-active
  storage: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  slot: '0x227706fbafde6ecaa926042dcd44a1e89cd5fb9c57cb0cdb92e4902342efea81'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the one registered partner's active flag reads set at the block
  for:
  - what
  - justification
- id: partner-weight
  storage: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  slot: '0x227706fbafde6ecaa926042dcd44a1e89cd5fb9c57cb0cdb92e4902342efea82'
  is: '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: its weight is the full 1e18
  for:
  - what
  - justification
- id: partner-code
  code: '0x6b984d04761e5ccd16e3ed54a51f1454f950f0e3'
  is: empty
  says: the partner's account has no code
  for:
  - notes
- id: partner-nonce
  nonce: '0x6b984d04761e5ccd16e3ed54a51f1454f950f0e3'
  is: 0
  says: and has never sent a transaction
  for:
  - notes
- id: stakeflag
  bytecode: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  has: 60075460009060ff161515600114610f
  says: stake requires the low byte of slot 7 to be set
  for:
  - notes
- id: stakeopen
  storage: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  slot: '0x7'
  is: '0x0000000000000000000000f1ca9cb74685755965c7458528a36934df52a3ef01'
  says: the staking flag is set and the token is 0xf1ca9cb7...; symbol AVINOC, 18 decimals
  for:
  - whose
- id: partner-seen
  storage: '0x7561deaf4ecf96dc9f0d50b4136046979acdad3e'
  slot: '0x227706fbafde6ecaa926042dcd44a1e89cd5fb9c57cb0cdb92e4902342efea81'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the partner recovered in the window is registered active at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7561deaf-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: the cited bytes read the staking-term config (slot 0x10 map by years, field +2),
    not the partner. The partner''s weight is field +1 of the slot-15 entry, summed at 0x1355, and is multiplied
    (then divided by 1e18), not ''divided into'' the rate. Cite 600181015461137c and the partner slot read (the
    card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified AVINOC staking contract: staking needs no signature and earns a base rate; a partner''s
    ECDSA signature adds that partner''s stored weight to the staker''s rate (summed, multiplied by the term''s
    bonus field, divided by 1e18); the live owner registers partner keys with 0xe0fdb1c0. A partner with code costs
    stakers the bonus; the owner can rotate it. Moved to rotate-signer-before-migrating, PQ-17, INFORMATIONAL, liveness.
    Three refuter rounds; the reader replaced evidence-1''s check with the refuter''s exact bytes.'
related: []
---

## What happens

Staking AVINOC needs no signature and gets a base rate; a valid partner signature adds that partner's stored weight to the rate. A partner with real code can no longer raise that rate for new stakes; stakers lose the bonus. The owner can register a new partner key first.

## Evidence

- [Bytecode](https://etherscan.io/address/0x7561deaf4ecf96dc9f0d50b4136046979acdad3e#code): each signing partner's stored weight is summed, multiplied into the staking rate and divided by 1e18.
- [Bytecode](https://etherscan.io/address/0x7561deaf4ecf96dc9f0d50b4136046979acdad3e#code): the owner alone writes new partner entries into the same map the rate formula reads.

## Reviewer notes

### Mechanism

stake (0x2518b8b3) requires the staking flag (slot 7, low byte), then reads the partner-signature array's length. If zero, it jumps to pc 0x1397, which calls transferFrom with no signature check and a base rate. A non-empty array is recovered with OpenZeppelin ECDSA, masked into the key of mapping slot 0x0f (the partner map); the entry's active byte must be set, or the call reverts 'Staking partner is not active'. The rate formula (pc 0x21dc-0x2225) reads the chosen term's field 1 and adds the partner's own field 2 (the constant 0x0de0b6b3a7640000 = 1e18 appears alongside this read at pc 0x8676-0x8695) divided by 1e18; no partner address is written into the stake record itself. The owner (0x627282925bc2bafc5e58d07adefd02306f3e7ca0, a plain account, nonce 9) registers partners through an owner-only function (selector 0xe0fdb1c0, dispatch at pc 0x1bb4) that writes the same partner map (pc checked).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: staking itself locking: the empty-array path (pc 0x1128-0x1397) never recovers a signature and reaches the same transferFrom that a partner-signed stake does, at the base rate.
- Ruled out: the partner being credited: the stake record carries no partner address; only the staker's own rate changes.
- Ruled out: a fixed signer: partners live in storage and the live owner can register a replacement (0xe0fdb1c0), so this is not a constant key.
- Ruled out: funds locked: the contract held nothing at the block, and claim(uint256[]) pays an NFT's owner with no signature (decompiled lines 68-90).
- Which partners are active: parithosh's reading of #6132 found one partner was ever registered, by the owner's
  registration transaction in block 14,501,030 (the owner has sent nine transactions in all). Confirmed directly:
  that transaction, its entry reading active with the full 1e18 weight, and its account having no code and never
  sending a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: gating confirmed sound; which partners are active needs a wide log scan,
  left open. Holds.
- 2026-12-29: parithosh's reading on #6132 (21:30): one partner was ever registered and it is still active.
  Confirmed directly: the registration transaction, the owner's nonce, and the partner's active/weight storage and
  empty account. Question closed. Holds.
