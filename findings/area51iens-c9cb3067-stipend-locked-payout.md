---
id: area51iens-c9cb3067-stipend-locked-payout
format: 2
title: 'Area51iens'' burns and royalties can revert when a drawn holder refuses ETH'
status: confirmed
severity: INFORMATIONAL
justification: 'Burns and incoming payments pay a drawn holder by transfer; a coded one makes them revert in that block.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc9cb30675125d81bb508942cffd13d864deb8563"
  name: "Area51iens"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9cb30675125d81bb508942cffd13d864deb8563#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xca0268d8b7b1cbf5801cd5b6adf0662e380cd9e0"
value:
  usd: 108
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Pay the drawn holder with call; a holder should keep its account free of code that can''t take 2,300 gas.'
evidence_level: source
checks:
- id: record
  source: '0xc9cb30675125d81bb508942cffd13d864deb8563'
  file: contracts/Area51iens.sol
  line: 172
  has: 'winner = tokenOwner;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xc9cb30675125d81bb508942cffd13d864deb8563'
  file: contracts/Area51iens.sol
  line: 182
  has: 'payable(winner).transfer(holderAmount);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x135f3a1e004b7a097dedc92b0ff167157caec68408ea3682a5e45eb0f8b64df6'
  to: '0xc9cb30675125d81bb508942cffd13d864deb8563'
  ok: true
  says: 'the last burn that paid a holder, in block 25,415,910'
  for: [evidence-2, notes]
- id: supply
  call: '0xc9cb30675125d81bb508942cffd13d864deb8563'
  fn: totalSupply()(uint256)
  is: 860
  says: '860 tokens exist'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc9cb30675125d81bb508942cffd13d864deb8563']
  is: 70726791393419232
  says: 'the contract holds 0.0707 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: _distributeDust draws a holder (154-175) and pays it by transfer (182) inside burn and receive; a refusal reverts, the next block redraws, nothing is held: liveness"
  claims: "19aed1f6d588a794acbd19d3c9e1f24c8465a6feaf738feae654850de5f5681c"
related: []
---

## What happens

Area51iens shares its burn tax and every payment it receives between its owner and a drawn token holder, with transfer. If the drawn holder's account has code that can't take the 2,300-gas stipend, the burn or the payment reverts. The next block draws again.

## Evidence

- [_distributeDust](https://etherscan.io/address/0xc9cb30675125d81bb508942cffd13d864deb8563#code) draws a holder and pays it with transfer from inside a burn or a payment to the contract.
- [The contract](https://etherscan.io/address/0xc9cb30675125d81bb508942cffd13d864deb8563#code) holds 0.0707 ETH that no such call shares out. A burn last paid a holder in block 25,415,910.

## Reviewer notes

### Mechanism

_distributeDust picks up to five tokens from the block's randomness, takes the first whose owner has given no approval, and sends half the amount to the contract's owner and half to that holder (line 182). A refusal reverts the burn or the incoming payment; in a later block another holder is likely drawn. Nothing is kept for the coded holder.

At the block: balance 0.0707 ETH, 860 tokens.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: held ETH that locks: none for a drawn holder, so the impact is liveness.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
