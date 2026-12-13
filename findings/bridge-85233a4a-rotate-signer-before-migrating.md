---
id: bridge-85233a4a-rotate-signer-before-migrating
format: 2
title: Broxus bridge relays must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a relay moves its account to real code; the round submitter can set a new relay set
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5'
  name: Bridge
  project: broxus
  code: verified
  code_url: https://etherscan.io/address/0x8c50eefb33f0e88355b12b365c08ac0ad202615e#code
  proxy_of: '0x8c50eefb33f0e88355b12b365c08ac0ad202615e'
  copies: 7
  family: 6a417127f8573e90f210b917a87c8e15
  upgradeable: 'yes'
  admin: '0x6084a3502e49226aba6151cf23b6321ecbd89a21'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Leave any relay whose account will take real code out of the next round with forceRoundRelays.
evidence_level: source
checks:
- id: recover
  source: '0x8c50eefb33f0e88355b12b365c08ac0ad202615e'
  file: contracts/bridge/Bridge.sol
  lines:
  - 252
  - 254
  has: .tryRecover(signature);
  says: each signature is recovered with ECDSA over the eth-signed hash of the payload
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x8c50eefb33f0e88355b12b365c08ac0ad202615e'
  file: contracts/bridge/Bridge.sol
  lines:
  - 410
  - 416
  has: if (isRelay(round, signer) && !isBanned(signer)) {
  says: a recovered signer counts only if it is a relay of the round and not banned
  for:
  - evidence-1
  - what
- id: force
  source: '0x8c50eefb33f0e88355b12b365c08ac0ad202615e'
  file: contracts/bridge/Bridge.sol
  lines:
  - 267
  - 276
  has: 'require(msg.sender == roundSubmitter, "Bridge: sender not round submitter");'
  says: the round submitter installs the next round's relays without signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotten
  call: '0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5'
  fn: isRoundRotten(uint32)(bool)
  args:
  - 4
  is: true
  says: round 4 is past its TTL at the block
  for:
  - what
- id: round4
  call: '0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5'
  fn: rounds(uint32)(uint32,uint32,uint32,uint32)
  args:
  - 4
  is:
  - 1772386790
  - 1773596390
  - 3
  - 3
  says: round 4 ended at 1772386790, its TTL ended at 1773596390 (2026-03-15), it has 3 relays and needs 3 signatures
  for:
  - what
- id: last
  call: '0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5'
  fn: lastRound()(uint32)
  is: 4
  says: round 4 is the last round set
  for:
  - what
- id: submitter
  call: '0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5'
  fn: roundSubmitter()(address)
  is: '0x0cfcb582d83b7233ec656ec00db44eab572890ef'
  says: the round submitter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: subnonce
  nonce: '0x0cfcb582d83b7233ec656ec00db44eab572890ef'
  is: 43
  says: the round submitter is an account that has sent 43 transactions
  for:
  - evidence-2
- id: subcode
  code: '0x0cfcb582d83b7233ec656ec00db44eab572890ef'
  is: empty
  says: the round submitter has no code
  for:
  - evidence-2
- id: team
  source: '0x8c50eefb33f0e88355b12b365c08ac0ad202615e'
  file: contracts/bridge/Bridge.sol
  line: 27
  has: /// @author https://github.com/broxus
  says: the verified source names Broxus as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85233a4a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Broxus bridge counts ECDSA signatures only from its round''s relays; the round submitter, a live
    account without code, installs new relay sets without signatures. PQ-17, INFORMATIONAL: relays rotate before
    their accounts take real code. Every round has expired since 2026-03-15, so nothing passes until a new round
    opens. Stays a candidate with the author''s open question of which contracts rely on the bridge, so whose is
    empty (the refuter noted the card cannot say whose money). Kept; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relay signatures counted only for round relays (Bridge.sol:252-254, 410-416); roundSubmitter-only forceRoundRelays (267-276); round 4 rotten, dormant state stated"
  claims: "ffd4f7cc2c92656481af1326397a4900b1f7082cabab01a54b975b0de17b107f"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: count re-read: signatures count only for unbanned round relays over plain ECDSA; round 4 rotten (TTL 2026-03-15) and the live roundSubmitter without code reopens it, all checks matched"
  claims: "ffd4f7cc2c92656481af1326397a4900b1f7082cabab01a54b975b0de17b107f"
related: []
---

## What happens

This bridge accepts an event when enough relays of its round sign it with ECDSA; the last round has three relays and needs all three. That round expired on 2026-03-15, so nothing passes until the round submitter opens a new one. A relay whose account takes real code stops counting.

## Evidence

- The [verified source](https://etherscan.io/address/0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5#code) recovers each signature with ECDSA and counts it only if the signer is a relay of the round.
- The [round submitter](https://etherscan.io/address/0x0cfcb582d83b7233ec656ec00db44eab572890ef), an account that has sent transactions, can install the next round's relays without signatures.

## Reviewer notes

### Mechanism

verifySignedEverscaleEvent (lines 209-240) decodes the event's round, counts signatures with _countRelaySignatures and returns 0 only if the count reaches the round's requiredSignatures, the round is not past its TTL and the bridge is not paused. _countRelaySignatures (lines 401-421) recovers each signature with OpenZeppelin tryRecover over the eth-signed hash (recoverSignature, lines 248-259) and counts the signer if relays[round][signer] is set and it is not banned. _setRound (lines 376-399) sets requiredSignatures to two thirds of the relays plus one, at least minimumRequiredSignatures (3). New rounds come from setRoundRelays (signed by the current round's relays, lines 296-323) or from forceRoundRelays, which only roundSubmitter may call (lines 267-276). At block 26,438,999: lastRound is 4, round 4 has 3 relays, needs 3 signatures and its TTL ended at 1773596390 (2026-03-15), so isRoundRotten(4) is true and the signed path (including setRoundRelays) is dormant; roundSubmitter and owner are both 0x0cfc…90ef, an account without code that has sent 43 transactions, so it can open a new round. The owner can also ban a relay, which removes its signature from the count but does not replace it.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for relays with code: _countRelaySignatures has none (lines 401-421).
- Ruled out: a path closed for good: every round is past its TTL, but forceRoundRelays by the live round submitter reopens it (lines 267-276).
- Ruled out: a breakage with nobody migrating: recovery goes through the Solidity ecrecover call, which forwards all gas, and the dossier lists no replay for this code.
- Ruled out: the three relays of round 4 already having code: each has no code and nonce 0 at the block (presumed live).
- Ruled out: the six other addresses running this code are not judged here.

### Questions

- Which contracts rely on verifySignedEverscaleEvent here? The study's table attributes three recoveries at block 21,996,990 to transaction 0xb87daa1d55cf1f5440394e5cf062c40eda6cd3ca1dcc60771ccee1f10fbbb942 (saveWithdrawals, sent to 0xae23a0c7a8c1b5f637511de0e2035d67743343a2); without a trace I could not confirm it called this bridge, and so whose money relies on it is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
