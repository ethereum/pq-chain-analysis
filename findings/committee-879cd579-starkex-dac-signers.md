---
id: committee-879cd579-starkex-dac-signers
format: 2
title: Sorare StarkEx committee takes ECDSA attestations a quantum attacker can forge
status: confirmed
severity: LOW
justification: "The exchange is frozen and refuses state updates; only Sorare's governor can unfreeze it, and users exit by escape."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x879cd57975d596004863d30c59d579ef78bbbe32'
  name: Committee
  project: sorare
  code: verified
  code_url: https://etherscan.io/address/0x879cd57975d596004863d30c59d579ef78bbbe32#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: "Hand the roles of 0x3f48bb68 and 0x5918481f to post-quantum accounts; before resuming, use a post-quantum availability verifier."
evidence_level: source
checks:
- id: c1
  source: '0x879cd57975d596004863d30c59d579ef78bbbe32'
  file: Committee.sol
  line: 82
  has: address recovered = ecrecover(
  says: Each attestation signer is recovered with ECDSA ecrecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c-member
  source: '0x879cd57975d596004863d30c59d579ef78bbbe32'
  file: Committee.sol
  has: require(isMember[recovered], "AVAILABILITY_PROVER_NOT_IN_COMMITTEE");
  line: 90
  says: Recovered signer must be a committee member.
  for:
  - evidence-1
  - justification
  - what
- id: c-fact
  source: '0x879cd57975d596004863d30c59d579ef78bbbe32'
  file: Committee.sol
  has: registerFact(claimHash);
  line: 94
  says: Valid quorum registers the claim as a fact.
  for:
  - what
- id: c-ctor
  source: '0x879cd57975d596004863d30c59d579ef78bbbe32'
  file: Committee.sol
  has: signaturesRequired = numSignaturesRequired;
  line: 42
  says: Threshold is set in the constructor.
  for:
  - action
  - evidence-2
- id: verifier-of
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  fn: "getRegisteredAvailabilityVerifiers()(address[])"
  is: ["0x879cd57975d596004863d30c59d579ef78bbbe32"]
  says: "Sorare's exchange takes its data attestations from this committee"
  for: [what, notes]
- id: frozen
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  fn: "isFrozen()(bool)"
  is: true
  says: "the exchange is frozen"
  for: [what, justification, notes]
- id: no-update
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  fn: "updateState(uint256[],uint256[])()"
  args: [[], []]
  reverts_with: "STATE_IS_FROZEN"
  says: "a frozen exchange refuses every state update"
  for: [justification, what, notes]
- id: unfreeze-gov
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  data: "0x7cf12b90"
  from: "0x3f48bb68d7dd30f907dfba8804613bb466a4b31e"
  is: "0x"
  says: "the governor can unfreeze the exchange"
  for: [justification, action, notes]
- id: unfreeze-stranger
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  data: "0x7cf12b90"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "ONLY_GOVERNANCE"
  says: "another account cannot"
  for: [justification, notes]
- id: escape
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  fn: "escape(uint256,uint256,uint256,uint256)()"
  args: ["1", "1", "1", "1"]
  reverts_with: "ESCAPE_LACKS_PROOF"
  says: "while frozen, users can leave with a proof of their balance: escape refuses this call only for lack of one"
  for: [justification, notes]
- id: governor-main
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  fn: "mainIsGovernor(address)(bool)"
  args: ["0x3f48bb68d7dd30f907dfba8804613bb466a4b31e"]
  is: true
  says: "0x3f48bb68 holds the main governor role"
  for: [action, notes]
- id: governor-plain
  code: "0x3f48bb68d7dd30f907dfba8804613bb466a4b31e"
  is: "empty"
  says: "that governor is an account without code"
  for: [action, notes]
- id: governor-key
  nonce: "0x3f48bb68d7dd30f907dfba8804613bb466a4b31e"
  min: 6
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: governor-hand
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  data: "0x8c4bce1c0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x3f48bb68d7dd30f907dfba8804613bb466a4b31e"
  is: "0x"
  says: "it can name a successor"
  for: [action, notes]
- id: governor-hand-stranger
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  data: "0x8c4bce1c0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "ONLY_GOVERNANCE"
  says: "another account cannot"
  for: [notes]
- id: upgrader
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  fn: "proxyIsGovernor(address)(bool)"
  args: ["0x5918481f777dbe437de249492b90affb4e655de4"]
  is: true
  says: "0x5918481f holds the role that upgrades the exchange"
  for: [action, notes]
- id: upgrader-plain
  code: "0x5918481f777dbe437de249492b90affb4e655de4"
  is: "empty"
  says: "that upgrader is an account without code"
  for: [action, notes]
- id: upgrader-key
  nonce: "0x5918481f777dbe437de249492b90affb4e655de4"
  min: 13
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: upgrader-hand
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  data: "0x8757653f0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x5918481f777dbe437de249492b90affb4e655de4"
  is: "0x"
  says: "it can name a successor"
  for: [action, notes]
- id: upgrader-hand-stranger
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  data: "0x8757653f0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "ONLY_GOVERNANCE"
  says: "another account cannot"
  for: [notes]
- id: upgrader-2
  call: "0xf5c9f957705bea56a7e806943f98f7777b995826"
  fn: "proxyIsGovernor(address)(bool)"
  args: ["0xcc928977e4a75d25099e7da7b6fd79dac2f9fd2b"]
  is: true
  says: "the Safe 0xcc928977 holds the upgrade role too"
  for: [notes]
- id: upgrader-2-safe
  call: "0xcc928977e4a75d25099e7da7b6fd79dac2f9fd2b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that Safe needs 2 signatures"
  for: [notes]
sources:
- study: top-callers-classification
  who: Review10 (source and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sorare's exchange is frozen and refuses state updates; only its governor can unfreeze it; users leave with escape, which needs no committee."
  claims: "358ac2cba1d9b7b74129a4b519b121276646fd5d9ab8f4257efa6c5a24f501c1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Governor 0x3f48bb68 and upgrader 0x5918481f are plain keys that can name successors, strangers can't; the action names both, a Safe is in the notes; LOW holds as a closed path"
  claims: "409b586eebf23f9ce0ce649926052a0ed92b51a02227dd56ad180192a2d1e414"
related: []
---

## What happens

This committee registers a data availability fact once a quorum of member ECDSA signatures over the claim hash recovers to members. A quantum attacker with member keys could forge that quorum, which could lock users out of exits. The exchange is frozen today.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x879cd57975d596004863d30c59d579ef78bbbe32#code) recovers each signer with ecrecover and requires a committee member.
- [Committee](https://etherscan.io/address/0x879cd57975d596004863d30c59d579ef78bbbe32#code) sets members and threshold only in its constructor.

## Reviewer notes

### Mechanism

verifyAvailabilityProof(claimHash, availabilityProofs) (lines 65-95) checks the proof length, then for each of signaturesRequired 65-byte (r,s,v) entries calls ecrecover(claimHash, v, r, s) at line 82, requires isMember[recovered] (line 90) and strictly increasing addresses (line 91), then registerFact(claimHash) (line 94). Members and threshold are set in the constructor (lines 32-43); there are no admin functions. The StarkExchange's operator-only updateState requires this fact alongside the STARK fact, so forging needs member keys and the operator key and can only withhold data, not prove a false state. The exchange is frozen, and updateState reverts (frozen, no-update).

Who can reopen it: 0x3f48bb68 can unfreeze the exchange, and 0x5918481f can upgrade it. Both are plain accounts, so whoever recovers one of their keys can do the same. Each holder can name a successor (governor-hand, upgrader-hand). The Safe 0xcc928977, 2 signatures, can upgrade it too. Governor events up to block 26,720,000 leave no other governor (a reading).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The committee holds no funds.
- Ruled out: A false state cannot be proven: transitions are STARK-verified.
- Ruled out: Members and threshold cannot be changed: no admin functions.

### History

- 2026-11-17: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): the exchange is frozen, only Sorare's governor can call unFreeze, and users leave with escape, which needs no committee. The exchange was not checked on the card before.
- 2026-12-28: after the census's clarification on #5908 (05:04): two plain keys can reopen the exchange, so the action names both. The Safe that can upgrade it is in the notes.
