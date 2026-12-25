---
id: cryptonitofinance-54b7b8ea-stipend-locked-payout
format: 2
title: 'A referrer''s code blocks its referrals'' deposits and repeat withdrawals'
status: confirmed
severity: INFORMATIONAL
justification: 'Each deposit and repeat withdrawal pays the referrers by transfer; one coded referrer makes them all revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x54b7b8ea4b022f88f853adbd0068a0efa7eb451c"
  name: "CryptonitoFinance"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x54b7b8ea4b022f88f853adbd0068a0efa7eb451c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa47fe2929e640bdd8cd8afd4e3eef71d217d173f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Before a referrer''s account takes code that can''t take 2,300 gas, its referrals should withdraw what they are owed.'
evidence_level: source
checks:
- id: record
  source: '0x54b7b8ea4b022f88f853adbd0068a0efa7eb451c'
  file: CryptonitoFinance.sol
  line: 634
  has: 'player.referrer = ref;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x54b7b8ea4b022f88f853adbd0068a0efa7eb451c'
  file: CryptonitoFinance.sol
  line: 555
  has: 'ref.transfer(refReward);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x3288db207ed2d54ce4d34e6e999d384cd9fc42e641db2e2fc24052a30288900c'
  to: '0x54b7b8ea4b022f88f853adbd0068a0efa7eb451c'
  ok: true
  says: 'the real payout, in block 26,230,733'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xb37cd34c5451a145a7f9a321cffca1e8ed322904'
  data: '0x00000000'
  from: '0xb37cd34c5451a145a7f9a321cffca1e8ed322904'
  at: 26230732
  override:
    '0xb37cd34c5451a145a7f9a321cffca1e8ed322904':
      code: '0x36600557005b73706bc5dbbcee7383e1f7c2f1d7d7977b38e21c7f31611fe0527f2a6c8c140000000000000000000000002c21003563a3b485913b78a6cb07ebfd610000527f2df3eaba00000000000000000000000000000000000000000000000000000000610020527f0000000300000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000003f0f87ecc360007354b7b8ea4b022f88f853adbd0068a0efa7eb451c5af161200052611fe05173706bc5dbbcee7383e1f7c2f1d7d7977b38e21c7f3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000064e5a6479f000'
  says: 'a player''s deposit pays its referrer 0.0018 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xb37cd34c5451a145a7f9a321cffca1e8ed322904'
  data: '0x00000000'
  from: '0xb37cd34c5451a145a7f9a321cffca1e8ed322904'
  at: 26230732
  override:
    '0xb37cd34c5451a145a7f9a321cffca1e8ed322904':
      code: '0x36600557005b73706bc5dbbcee7383e1f7c2f1d7d7977b38e21c7f31611fe0527f2a6c8c140000000000000000000000002c21003563a3b485913b78a6cb07ebfd610000527f2df3eaba00000000000000000000000000000000000000000000000000000000610020527f0000000300000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000003f0f87ecc360007354b7b8ea4b022f88f853adbd0068a0efa7eb451c5af161200052611fe05173706bc5dbbcee7383e1f7c2f1d7d7977b38e21c7f3103612020526040612000f3'
    '0x706bc5dbbcee7383e1f7c2f1d7d7977b38e21c7f':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x706bc5dbbcee7383e1f7c2f1d7d7977b38e21c7f'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x54b7b8ea4b022f88f853adbd0068a0efa7eb451c']
  is: 0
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
  note: "tools/verify_card.py, another model, from --prepare: distributeRef pays referrers by transfer (555) inside makeDeposit and withdrawRewardAgain; no skip; takeAwayDeposit still returns principal; push runs back it"
  claims: "20bcf52dafa08bd4c705392feba47241d2bb9a3426b14a2b94c8effa397b8cd6"
related: []
---

## What happens

CryptonitoFinance pays players returns on their deposits. A deposit or a repeat withdrawal also pays the player's referrers with transfer in the same call. If a referrer's account has code that can't take the 2,300-gas stipend, that call reverts, and the players below it can't collect again.

## Evidence

- [distributeRef](https://etherscan.io/address/0x54b7b8ea4b022f88f853adbd0068a0efa7eb451c#code) pays each referrer above the player with transfer from inside makeDeposit and withdrawRewardAgain.
- [The contract](https://etherscan.io/address/0x54b7b8ea4b022f88f853adbd0068a0efa7eb451c#code) holds 0 ETH at the block. A deposit last paid referrers in block 26,230,733.

## Reviewer notes

### Mechanism

makeDeposit stores the player's referrer once. distributeRef walks up the referrers and pays each its share with transfer (line 555) while the balance allows it; withdrawRewardAgain calls it after paying the player. A refusal reverts the whole call, and a player can't change or skip its referrer. The first withdrawal of a deposit, withdrawReward, pays no referrer and still works.

At the block: balance 0 ETH, so nobody can be paid until new deposits arrive. The replayed deposit was in block 26,230,733.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 26,230,733), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a repeat withdrawal without the referral payment: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
