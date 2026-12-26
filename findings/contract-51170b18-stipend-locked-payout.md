---
id: contract-51170b18-stipend-locked-payout
format: 2
title: 'CrystalDoubler pays its depositor only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the first depositor by unchecked send; with code on its account the payout fails and the ETH stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x51170b18bca7896b49c52dcc18e66e5c921e100f"
  name: CrystalDoubler
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51170b18bca7896b49c52dcc18e66e5c921e100f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc26401dce4bc5b735f270e9533ce91b76c266e95"
value:
  usd: 2392
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the first depositor''s account free of code that can''t take 2,300 gas; nothing else moves the ETH.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0x51170b18bca7896b49c52dcc18e66e5c921e100f'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73c26401dce4bc5b735f270e9533ce91b76c266e9531611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000853a0d2313c00007351170b18bca7896b49c52dcc18e66e5c921e100f5af161200052611fe05173c26401dce4bc5b735f270e9533ce91b76c266e953103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000010a741a462780000'
  says: 'a third party''s 0.6 ETH entry pays the first depositor 1.2 ETH'
  for: [evidence-1, evidence-2, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73c26401dce4bc5b735f270e9533ce91b76c266e9531611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000853a0d2313c00007351170b18bca7896b49c52dcc18e66e5c921e100f5af161200052611fe05173c26401dce4bc5b735f270e9533ce91b76c266e953103612020526040612000f3'
    '0xc26401dce4bc5b735f270e9533ce91b76c266e95':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, evidence-2, justification, what, action]
- id: players
  call: '0x51170b18bca7896b49c52dcc18e66e5c921e100f'
  fn: Total_Players()(uint256)
  is: 3
  says: '3 deposits have been made'
  for: [evidence-2, notes]
- id: pot
  call: '0x51170b18bca7896b49c52dcc18e66e5c921e100f'
  fn: Balance()(uint256)
  is: 1095000000000000000
  says: 'the payout counter is 1.095 ETH'
  for: [evidence-2, notes]
- id: first
  call: '0x51170b18bca7896b49c52dcc18e66e5c921e100f'
  fn: depositors(uint256)(address,uint256)
  args: [0]
  is: ['0xc26401dce4bc5b735f270e9533ce91b76c266e95', 600000000000000000]
  says: 'the first depositor is 0xc26401dc with 0.6 ETH, so one payout is 1.2 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0xc26401dce4bc5b735f270e9533ce91b76c266e95'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x51170b18bca7896b49c52dcc18e66e5c921e100f']
  is: 1595000000000000000
  says: 'the contract holds 1.595 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter sends the first depositor twice its deposit unchecked in a later entrant's call; push runs pay it plain and nothing once coded"
  claims: "df21098b80190bd47335b47f111c41ca0522533c6c2b46e6f89b4e24ec7deed8"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only contract.name and contract.code changed to the tool's Etherscan reading; the card's claims and checks are unchanged."
  claims: "cae37d7d1a954b87ab1bb43a602ab2ab441090eb651eb33b2271d1f27b788361"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Name capitalization restored to the Etherscan reading; only contract.name changed."
  claims: "aa442ff25620a0d9b37209648373b222b7c35e006f7e10c09fbfce437ef2a9ab"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "ba9095d9a5a185fa56fc08ca05c76135097fa14ebcd7881ecc92cb0a99aaeaf9"
related: []
---

## What happens

CrystalDoubler is a 2016 game: each entry above 0.5 ETH fills a pot, and once it exceeds twice the first deposit the entry pays the first depositor with send. If that account has code that can't take the 2,300-gas stipend, it gets nothing and the ETH stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x51170b18bca7896b49c52dcc18e66e5c921e100f#code) pays the first depositor with an unchecked send in a later entrant's transaction and lowers its counter either way.
- [The contract](https://etherscan.io/address/0x51170b18bca7896b49c52dcc18e66e5c921e100f#code) holds 1.595 ETH; the counter is 1.095 ETH, so the next entry brings a 1.2 ETH payout.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (lines 46-70, also the fallback) stores msg.sender and its amount (lines 54-55), adds the entry to Balance, and while Balance exceeds twice the deposit at index nr sends twice that deposit to its address (line 64) without checking the result, then lowers Balance (line 65). nr starts at 0 in every call and is never raised, so the payee is always the first depositor. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the counter drops as if it was paid.

At the block: 3 deposits; the first is 0xc26401dc's 0.6 ETH (no code); Balance 1.095 ETH; balance held 1.595 ETH. Nothing is due until the next entry, which any account can make.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the depositor's own path: there is no withdraw; it can only enter again with new money.
- Ruled out: an owner rescue: the owner has no function.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
