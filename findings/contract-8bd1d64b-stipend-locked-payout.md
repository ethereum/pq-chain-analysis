---
id: contract-8bd1d64b-stipend-locked-payout
format: 2
title: 'A lottery pays its stored players only by transfers the next entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The next entry pays every stored player by transfer; one coded player''s revert stops the round, so the whole pot stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaefad3659d762ff35952e40ebdb6f5d442d2f9e3"
value:
  usd: 46721
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep each stored player''s account free of code that can''t take 2,300 gas until the round pays out; nothing else moves the pot.'
evidence_level: bytecode
checks:
- id: stipend
  bytecode: '0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b'
  has: '6108fc'
  says: 'the code pushes ETH with the 2,300-gas stipend (PUSH2 0x08fc)'
  for: [what, evidence-1, justification, action]
- id: pot
  storage: '0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000001b06e8ee8412c0000'
  says: 'the pot is 31.16 ETH'
  for: [evidence-2, whose, notes]
- id: start
  storage: '0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000000000005b8911a0'
  says: 'the round started at Unix time 1535709600, September 2018'
  for: [notes]
- id: players
  storage: '0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b'
  slot: '0x4'
  is: '0x000000000000000000000000000000000000000000000000000000000000015a'
  says: '346 players are stored'
  for: [evidence-2, notes]
- id: player-345
  storage: '0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd44e'
  is: '0x0000000000000000000000009f97ae8f0aa2ee53c838b89e8010b2b821dc1f1c'
  says: 'player 345 is 0x9f97ae8f'
  for: [notes]
- id: player-code
  code: '0x9f97ae8f0aa2ee53c838b89e8010b2b821dc1f1c'
  is: empty
  says: 'that player''s account has no code at the block'
  for: [notes]
- id: beneficiary
  storage: '0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b'
  slot: '0x6'
  is: '0x00000000000000000000000010404b623762c65ce9fc529f4faa0f0b8bdfab73'
  says: 'half the pot goes to 0x10404b62'
  for: [whose, notes]
- id: owner
  storage: '0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b'
  slot: '0x5'
  is: '0x000000000000000000000000aefad3659d762ff35952e40ebdb6f5d442d2f9e3'
  says: 'the owner is 0xaefad365'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b']
  is: 31160000000000000000
  says: 'the contract holds 31.16 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the round-end fallback pays beneficiary and every stored player by 2,300-gas transfer; one coded player reverts the entry; pot 31.16 ETH for 346 players."
  claims: "263066f4b2e764a15eea6e40b049fa808b119d4a61284ab135d2e1ac3b80a26a"
related: []
---

## What happens

This unverified 2018 lottery takes 0.1 ETH entries; once its week-long round ends, the next entry pays half the pot to a beneficiary and the rest to every stored player, each by transfer. If one player's account has code that can't take the 2,300-gas stipend, the payout reverts and the pot stays.

## Evidence

- [The code](https://etherscan.io/address/0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b#code) pushes ETH only with the 2,300-gas stipend, and the round's end runs inside the next entrant's transaction.
- [The contract](https://etherscan.io/address/0x8bd1d64b09c5c1274a21a1b0754770898fe10e1b#code) holds a 31.16 ETH pot for 346 stored players; their accounts take the stipend today.

## Reviewer notes

### Mechanism

Read from the bytecode (a second reading executed it with eth_call and state overrides). The payable fallback takes an entry fee and stores the sender in gamers (slot 4, {amount, addr}). Once 168 hours have passed since the round's start and entries exist, the same fallback ends the round: CALL at 0x44a pays the beneficiary in slot 6 half of the pot (slot 0), and the loop CALL at 0x4d1 pays every stored player pot/length, each with the 2,300-gas stipend and a revert on failure. A player whose account has code needing more than the stipend makes the entry revert; the entrant loses nothing and every later entry reverts the same way, so the 31.16 ETH stays. All other selectors are views; there is no owner withdraw or rescue. At the block: pot 31.16 ETH, round started September 2018, 346 stored players, player 345 (0x9f97ae8f) without code. The executed reading found a 0.1 ETH entry succeeds with 8.4M gas today and reverts once revert-only or storage-writing code sits at a player or the beneficiary; no successful entry since 2018.

### Checks

- Header facts: this address alone, at block 26,660,000.
- No verified source on Etherscan, Sourcify or Routescan; the round-end timer's slot was not named.
- A check that sends value cannot be written, so the executed entry is not re-run here.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
