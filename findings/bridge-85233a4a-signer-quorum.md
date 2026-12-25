---
id: bridge-85233a4a-signer-quorum
format: 2
title: "Broxus bridge trusts relays' ECDSA signatures for each event"
status: confirmed
severity: MEDIUM
justification: "Forged relay keys release or mint bridged assets once a round is open; the round submitter picks relays."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5#code
  proxy_of: "0x8c50eefb33f0e88355b12b365c08ac0ad202615e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6084a3502e49226aba6151cf23b6321ecbd89a21"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum relay signatures before opening a new round."
evidence_level: source
checks:
- id: "recover"
  source: "0x8c50eefb33f0e88355b12b365c08ac0ad202615e"
  file: "contracts/bridge/Bridge.sol"
  lines: [252, 254]
  has: ".tryRecover(signature);"
  says: "each signature is recovered with ECDSA over the eth-signed hash of the payload"
  for:
  - evidence-1
  - what
- id: "count"
  source: "0x8c50eefb33f0e88355b12b365c08ac0ad202615e"
  file: "contracts/bridge/Bridge.sol"
  lines: [410, 416]
  has: "if (isRelay(round, signer) && !isBanned(signer)) {"
  says: "a recovered signer counts only if it is a relay of the round and not banned"
  for:
  - evidence-1
  - what
- id: "force"
  source: "0x8c50eefb33f0e88355b12b365c08ac0ad202615e"
  file: "contracts/bridge/Bridge.sol"
  lines: [267, 276]
  has: "require(msg.sender == roundSubmitter, \"Bridge: sender not round submitter\");"
  says: "the round submitter installs the next round's relays without signatures"
  for:
  - evidence-2
  - justification
  - action
- id: "submitter"
  call: "0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5"
  fn: "roundSubmitter()(address)"
  is: "0x0cfcb582d83b7233ec656ec00db44eab572890ef"
  says: "the round submitter"
  for:
  - evidence-2
  - justification
  - action
- id: "round4"
  call: "0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5"
  fn: "rounds(uint32)(uint32,uint32,uint32,uint32)"
  args: [4]
  is: [1772386790, 1773596390, 3, 3]
  says: "round 4 ended at 1772386790, its TTL ended at 1773596390 (2026-03-15), it has 3 relays and needs 3 signatures"
  for:
  - what
- id: "rotten"
  call: "0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5"
  fn: "isRoundRotten(uint32)(bool)"
  args: [4]
  is: true
  says: "round 4 is past its TTL at the block"
  for:
  - what
- id: "last"
  call: "0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5"
  fn: "lastRound()(uint32)"
  is: 4
  says: "round 4 is the last round set"
  for:
  - notes
- id: "owner-now"
  call: "0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5"
  fn: "owner()(address)"
  is: "0x0cfcb582d83b7233ec656ec00db44eab572890ef"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "not-paused"
  call: "0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge.sol 252-254 recovers with tryRecover and 410-416 counts round relays; round 4 is rotten and forceRoundRelays (267-276) lets the submitter open another; not paused"
  claims: "dd52ac99d5f70f31145b6b1d671458236edfcf4419ad61a7114861175dcf0c28"
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge.sol 252-254 recovers with tryRecover and 410-416 counts round relays; round 4 is rotten and forceRoundRelays (267-276) lets the submitter open another; not paused"
  claims: "4a688551b991ca376acd6d0d561095ec0c2f54ea5e54261a523541eca7c88f43"
related:
- bridge-85233a4a-rotate-signer-before-migrating
---

## What happens

This bridge accepts an event from the other network when enough relays of a round sign it with ECDSA; the last round needs 3 of 3. A quantum attacker who derives those keys can fake a transfer. That round has expired, so it needs a new round first.

## Evidence

- The [verified source](https://etherscan.io/address/0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5#code) recovers each signature with ECDSA and counts it only if the signer is a relay of the round.
- The [round submitter](https://etherscan.io/address/0x0cfcb582d83b7233ec656ec00db44eab572890ef), an account that has sent transactions, can install the next round's relays without signatures.

## Reviewer notes

### Mechanism

verifySignedEverscaleEvent (lines 209-240) decodes the event's round, counts signatures with _countRelaySignatures and returns 0 only if the count reaches the round's requiredSignatures, the round is not past its TTL and the bridge is not paused. _countRelaySignatures (lines 401-421) recovers each signature with OpenZeppelin tryRecover over the eth-signed hash (recoverSignature, lines 248-259) and counts the signer if relays[round][signer] is set and it is not banned. _setRound (lines 376-399) sets requiredSignatures to two thirds of the relays plus one, at least minimumRequiredSignatures (3). New rounds come from setRoundRelays (signed by the current round's relays, lines 296-323) or from forceRoundRelays, which only roundSubmitter may call (lines 267-276). The owner can also ban a relay, which removes its signature from the count but does not replace it. At the block the bridge is not paused but round 4 is past its TTL, so no event verifies: the signed path is dormant until a new round, which the round submitter (also the owner, one account) can install alone. Rated MEDIUM (exposure rubric, step 3): a contract upgrade; the bridge's proxy has an admin.

### Checks

- eth_getCode at block 26,700,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x8c50eefb33f0e88355b12b365c08ac0ad202615e
- EIP-1967 admin slot at block 26,700,000: 0x6084a3502e49226aba6151cf23b6321ecbd89a21
- Sourcify for 0x85233a4ac70ca03c8c8d95a073245e7a8064ccb5: verified, name TransparentUpgradeableProxy
- Sourcify for 0x8c50eefb33f0e88355b12b365c08ac0ad202615e: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause read and the dormant round's reopening condition named.
