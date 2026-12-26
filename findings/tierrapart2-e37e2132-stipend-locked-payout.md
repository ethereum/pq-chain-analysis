---
id: tierrapart2-e37e2132-stipend-locked-payout
format: 2
title: 'A prize winner whose code refuses 100 ETH loses it to the next draw'
status: confirmed
severity: INFORMATIONAL
justification: 'The oracle''s callback pays the prize by transfer; a coded winner makes it revert, and a redraw can pick another.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe37e213204f96fc7843f81d66833dca467a52785"
  name: "TierraPart2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe37e213204f96fc7843f81d66833dca467a52785#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd75f621a10fcf3c6bdd73fe64aba25fc72f01a1b"
value:
  usd: 61
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Hold the token in an account without code that refuses 2,300 gas until the draw; pay the prize with call, or let it be claimed.'
evidence_level: source
checks:
- id: record
  source: '0xe37e213204f96fc7843f81d66833dca467a52785'
  file: TierraPart2.sol
  line: 2068
  has: 'function competitionPayout() public payable onlyOwner {'
  says: 'the owner can ask for another draw while the prize is unpaid'
  for: [justification, notes]
- id: push
  source: '0xe37e213204f96fc7843f81d66833dca467a52785'
  file: TierraPart2.sol
  line: 2054
  has: 'payable(ownerOf(randomResult)).transfer(competitionAmount);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: supply
  call: '0xe37e213204f96fc7843f81d66833dca467a52785'
  fn: totalSupply()(uint256)
  is: 1
  says: '1 token is sold'
  for: [evidence-2, notes]
- id: max
  call: '0xe37e213204f96fc7843f81d66833dca467a52785'
  fn: maxSupply()(uint256)
  is: 20000
  says: '20,000 tokens are for sale'
  for: [evidence-2, what]
- id: sale
  call: '0xe37e213204f96fc7843f81d66833dca467a52785'
  fn: isSaleActive()(bool)
  is: true
  says: 'the sale is open'
  for: [evidence-2, notes]
- id: comp
  call: '0xe37e213204f96fc7843f81d66833dca467a52785'
  fn: isCompetitionActive()(bool)
  is: true
  says: 'the prize has not been paid'
  for: [evidence-2, notes]
- id: prize
  call: '0xe37e213204f96fc7843f81d66833dca467a52785'
  fn: competitionAmount()(uint256)
  is: 100000000000000000000
  says: 'the prize is 100 ETH'
  for: [what, notes]
- id: price
  call: '0xe37e213204f96fc7843f81d66833dca467a52785'
  fn: price()(uint256)
  is: 25000000000000000
  says: 'a token costs 0.025 ETH'
  for: [notes]
- id: owner
  call: '0xe37e213204f96fc7843f81d66833dca467a52785'
  fn: owner()(address)
  is: '0xd75f621a10fcf3c6bdd73fe64aba25fc72f01a1b'
  says: 'the owner is 0xd75f621a'
  for: [justification, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe37e213204f96fc7843f81d66833dca467a52785']
  is: 25000000000000000
  says: 'the contract holds 0.025 ETH'
  for: [evidence-2, whose, notes]
- id: link
  call: '0xe37e213204f96fc7843f81d66833dca467a52785'
  fn: linkBalance()(uint256)
  is: 3001410000000000000
  says: 'the contract holds 3.001 LINK'
  for: [evidence-2, notes]
- id: oracle-fee
  call: '0xe37e213204f96fc7843f81d66833dca467a52785'
  fn: oracleFee()(uint256)
  is: 2000000000000000000
  says: 'a draw costs 2 LINK'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e26-699c-76e3-beaf-c64f7d5f23fa, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source (lines 2054, 2068) shows the callback pays the drawn holder 100 ETH by transfer and reverts; competitionPayout lets the owner redraw while the prize is unpaid."
  claims: "38fe1a8571ef732728ba26ca525c8cc339d1d8bf44f0c1cb5dba79cd13ba7747"
related: []
---

## What happens

This NFT sale promises 100 ETH to the holder of one drawn token once all 20,000 are sold. Only Chainlink's callback pays it, with transfer. If that holder's account has code that can't take the 2,300-gas stipend, the callback reverts, and the owner's next draw can pick another holder.

## Evidence

- [fulfillRandomness](https://etherscan.io/address/0xe37e213204f96fc7843f81d66833dca467a52785#code) can be sent only by Chainlink's coordinator and pays the drawn token's holder with transfer.
- [The contract](https://etherscan.io/address/0xe37e213204f96fc7843f81d66833dca467a52785#code) holds 0.025 ETH: 1 of 20,000 tokens is sold, the sale is open, and the prize can't be withdrawn before the draw.

## Reviewer notes

### Mechanism

The last mint asks Chainlink VRF v1 for a number; competitionPayout, only for the owner, asks again while no prize is paid (line 2068). The callback sets isCompetitionActive to false and pays the holder of the drawn token (line 2054). A refusal reverts both, so the prize stays set aside and only the owner can draw again. withdraw leaves the 100 ETH in the contract until the prize is paid.

At the block: balance 0.025 ETH, 1 token sold, sale active, price 0.025 ETH, 3.001 LINK for a draw that costs 2. The VRF v1 coordinator still answered in block 25,845,288. Dormant: nothing sold since October 2021, and the prize is paid only once all 20,000 tokens are sold (500 ETH at the current price). The holder can move its token to a plain account before a redraw.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: a claim by the winner: none.
- Ruled out: an owner rescue: withdraw excludes the prize while the competition is active.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
