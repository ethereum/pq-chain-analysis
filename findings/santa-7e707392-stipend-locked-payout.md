---
id: santa-7e707392-stipend-locked-payout
format: 2
title: 'SANTA''s token buys can revert when a drawn winner''s account refuses ETH'
status: confirmed
severity: INFORMATIONAL
justification: 'A buy pays a drawn earlier buyer by transfer; a coded winner makes that buy revert and gets nothing.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7e707392d75c094ca03b0c2524bf4594d1b8fe45"
  name: "SANTA"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e707392d75c094ca03b0c2524bf4594d1b8fe45#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 31
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Pay winners with call; until then keep the account you buy with free of code that can''t take 2,300 gas.'
evidence_level: source
checks:
- id: record
  source: '0x7e707392d75c094ca03b0c2524bf4594d1b8fe45'
  file: SANTA.sol
  line: 356
  has: '_eligiblePresentReceivers[_indexTracker] = to;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x7e707392d75c094ca03b0c2524bf4594d1b8fe45'
  file: SANTA.sol
  line: 370
  has: 'payable(presentWinner).transfer(presentETH);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x42b2424ccc479629070a5700a543ecb4a40cae0fa058dbc3d154b3082ae86e29'
  ok: true
  says: 'the last purchase that paid a winner, in block 18,746,565'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x7e707392d75c094ca03b0c2524bf4594d1b8fe45']
  is: 20744379438911208
  says: 'the contract holds 0.0207 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a qualifying buy stores the buyer (356); the present goes by transfer (370) inside a later buy; a redraw from the next block hash; nothing held: liveness"
  claims: "5490498d90fd2b62ec71debe0c9247226f09267e242e33d448d5dbcda7d1e80f"
related: []
---

## What happens

SANTA gives a present in ETH to one of its latest buyers each time enough buys have been made, and sends it with transfer inside the next buyer's purchase. If the drawn buyer's account has code that can't take the 2,300-gas stipend, that purchase reverts. A buy in a later block draws again.

## Evidence

- [_transfer](https://etherscan.io/address/0x7e707392d75c094ca03b0c2524bf4594d1b8fe45#code) draws a winner among the stored buyers and pays it with transfer from inside another buyer's purchase.
- [The contract](https://etherscan.io/address/0x7e707392d75c094ca03b0c2524bf4594d1b8fe45#code) holds 0.0207 ETH. A purchase last paid a winner in block 18,746,565.

## Reviewer notes

### Mechanism

Each large enough buy stores the buyer (line 356). When the count is full, getRandomWinner picks one of them from the previous block's hash, and _transfer sends it the present (line 370). A refusal reverts the buy and leaves the count as it was, so the next buy draws again, from another block hash. The coded buyer never receives a present while it is in the list, and each draw that picks it stops one purchase.

At the block: balance 0.0207 ETH; nothing is set aside for a winner between draws.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: held ETH that locks: none for a winner, so the impact is liveness.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
