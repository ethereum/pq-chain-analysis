---
id: llama-2febe228-stipend-locked-payout
format: 2
title: 'Llama pays its lottery''s winners only by transfers its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner draws, by transfer; one coded winner makes the draw revert for all ten, and none can claim.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e"
  name: "Llama"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xb61d908b0cc55dc4ff2e9b71dbfba52bf87fbffc"
value:
  usd: 489
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let winners claim; a holder should keep its account free of code that can''t take 2,300 gas.'
evidence_level: source
checks:
- id: record
  source: '0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e'
  file: contracts/Llama.sol
  line: 213
  has: 'function mintLlama(uint256 numberToMint) public payable nonReentrant whenNotPaused {'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e'
  file: contracts/Llama.sol
  line: 163
  has: 'payable(winner_addy).transfer(prizes[i]);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x6ac6854acb7f2b6636abfced4bd7e8189b2c5bbf95d9831ba4c089c8756cac01'
  to: '0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e'
  ok: true
  says: 'the real payout, in block 13,921,576'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xb61d908b0cc55dc4ff2e9b71dbfba52bf87fbffc'
  data: '0x00000000'
  from: '0xb61d908b0cc55dc4ff2e9b71dbfba52bf87fbffc'
  at: 13921575
  override:
    '0xb61d908b0cc55dc4ff2e9b71dbfba52bf87fbffc':
      code: '0x3415600657005b7399980dd0184773ea492c23033e1309609a7e75fe31611fe0527f27cb1d6400000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000732febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e5af161200052611fe0517399980dd0184773ea492c23033e1309609a7e75fe3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000004fdc2d3c1834000'
  says: 'the owner''s drawLotto pays a drawn holder 0.3597 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xb61d908b0cc55dc4ff2e9b71dbfba52bf87fbffc'
  data: '0x00000000'
  from: '0xb61d908b0cc55dc4ff2e9b71dbfba52bf87fbffc'
  at: 13921575
  override:
    '0xb61d908b0cc55dc4ff2e9b71dbfba52bf87fbffc':
      code: '0x3415600657005b7399980dd0184773ea492c23033e1309609a7e75fe31611fe0527f27cb1d6400000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000732febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e5af161200052611fe0517399980dd0184773ea492c23033e1309609a7e75fe3103612020526040612000f3'
    '0x99980dd0184773ea492c23033e1309609a7e75fe':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: jackpot
  call: '0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e'
  fn: TotalJackpotInWei()(uint256)
  is: 326340000000000000
  says: 'the ETH set aside for the lottery'
  for: [evidence-2, whose, notes]
- id: supply
  call: '0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e'
  fn: totalSupply()(uint256)
  is: 766
  says: '766 tokens exist'
  for: [notes]
- id: seed
  call: '0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e'
  fn: isSeedSet()(bool)
  is: false
  says: 'no seed is set'
  for: [notes]
- id: owner
  call: '0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e'
  fn: owner()(address)
  is: '0xb61d908b0cc55dc4ff2e9b71dbfba52bf87fbffc'
  says: 'the owner is 0xb61d908b'
  for: [justification, evidence-1, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e']
  is: 326340000000000000
  says: 'the contract holds 0.3263 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: drawLotto is onlyOwner and pays ten holders by transfer (163); one refusal reverts all; withdraw keeps the jackpot; dormant until a seed is set"
  claims: "274a7cf89a166bcdd2972e9430c52ef6efcaecaa6dddc7ba0a79f4c0f5caca04"
related: []
---

## What happens

Holders of Llama tokens take part in a lottery. Its owner's drawLotto call sends ten prizes to the holders of the drawn tokens with transfer. If one of those accounts has code that can't take the 2,300-gas stipend, the whole draw reverts, and no winner can claim a prize.

## Evidence

- [drawLotto](https://etherscan.io/address/0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e#code) is for the owner alone; it pays ten drawn holders with transfer, so one refusal reverts the whole draw.
- [The contract](https://etherscan.io/address/0x2febe228d2ad5a9adc8ec3f77b3f23ad7bb13b1e#code) holds 0.3263 ETH, all of it set aside for the lottery. The owner can withdraw only what is above that.

## Reviewer notes

### Mechanism

mintLlama sells the tokens (line 213). setLottoSeed, only for the owner, asks Chainlink VRF v1 for a random number; drawLotto, only for the owner, works out ten token numbers from it and pays their holders (line 163). A refusal reverts the draw and leaves the seed in place, and resetSeed works only while fewer than 500 tokens exist (766 do), so the same ten holders are drawn until the coded one moves its token or its account changes. withdraw() leaves TotalJackpotInWei in the contract.

At the block: balance and TotalJackpotInWei 0.3263 ETH, no seed set. Dormant: the owner has to ask for a seed, fund it with LINK and lower the prize to what is held. The VRF v1 coordinator still answered requests in 2026 (its last fulfilment was in block 25,845,288). The last draw was in block 13,921,576.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 13,921,576), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none.
- Ruled out: an owner rescue: withdraw excludes the lottery's ETH.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
