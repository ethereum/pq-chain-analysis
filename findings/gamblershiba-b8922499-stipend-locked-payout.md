---
id: gamblershiba-b8922499-stipend-locked-payout
format: 2
title: 'GamblerShiba''s sales can stop when a drawn winner''s account refuses ETH'
status: confirmed
severity: INFORMATIONAL
justification: 'Token sales pay four drawn holders by transfer; while a coded one is a winner, such sales revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb892249939adbf6d7851864ca9a5c7d2d537af97"
  name: "GamblerShiba"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb892249939adbf6d7851864ca9a5c7d2d537af97#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Pay winners with call, or pause the swap with setSwapEnabled while a drawn winner refuses its payment.'
evidence_level: source
checks:
- id: record
  source: '0xb892249939adbf6d7851864ca9a5c7d2d537af97'
  file: GamblerShiba.sol
  line: 1097
  has: 'platinumWinner = payable(gamblingWallets[0].at(platinumWinnerIndex));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xb892249939adbf6d7851864ca9a5c7d2d537af97'
  file: GamblerShiba.sol
  line: 1458
  has: 'platinumWinner.transfer(winnerReward.mul(4));'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: winner
  call: '0xb892249939adbf6d7851864ca9a5c7d2d537af97'
  fn: platinumWinner()(address)
  is: '0xe52543218e575d2f1efb464ef6c9a9c9677bfd52'
  says: 'the stored platinum winner'
  for: [evidence-2, notes]
- id: real
  tx: '0xd84f159b63719e6c717666ba3f5f11f0950a15738198792e61e5939f9c5b7c6b'
  ok: true
  says: 'the last transaction in which a token transfer paid the winners, in block 26,599,132'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb892249939adbf6d7851864ca9a5c7d2d537af97']
  is: 6
  says: 'the contract holds 0 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: sendETHTodev pays four stored winners by transfer (1458-1461) inside a token transfer; a redraw when the fee total allows; nothing held: liveness"
  claims: "95c262770cb5405f50bea74efc9441b5f6450b1612a830e33fd832ed3b3f8926"
related: []
---

## What happens

GamblerShiba draws four of its token holders as winners and pays them with transfer inside other holders' token transfers. If a winner's account has code that can't take the 2,300-gas stipend, the transfers that trigger the payment revert until other winners are drawn.

## Evidence

- [sendETHTodev](https://etherscan.io/address/0xb892249939adbf6d7851864ca9a5c7d2d537af97#code) pays the four stored winners with transfer from inside a token transfer that swaps the contract's fees.
- [The current winners](https://etherscan.io/address/0xb892249939adbf6d7851864ca9a5c7d2d537af97#code) are stored in the contract; the platinum one is 0xe5254321. A transfer last paid them in block 26,599,132.

## Reviewer notes

### Mechanism

A buy adds the buyer to a list by size of holding. Any transfer other than a buy, once the contract has collected enough fee tokens, swaps them and calls sendETHTodev, which may draw new winners and then pays the platinum winner first (line 1458), then the others and the fee wallet. A refusal reverts the transfer, and a draw made in the same call with it. When the fee total is large enough for a draw, each block draws again, so a later attempt can pick other winners; until then the same four are paid.

The owner can turn the swap off with setSwapEnabled, which lets transfers through.

At the block: balance 0 ETH; nothing is held for the winners between payments.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: held ETH that locks: none, so the impact is liveness.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes in the 90 days to the block and hold less than 0.1 ETH.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
