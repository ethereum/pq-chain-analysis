---
id: contract-f4cae4ae-stipend-locked-payout
format: 2
title: 'EtherTopDog pays its players only by sends a later player triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay earlier players by unchecked send; a coded player is skipped and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366"
  name: EtherTopDog
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2819
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a waiting player''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves the ETH.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366'
  fn: dogFight()
  says: 'the code has dogFight(), the function that takes entries and pays earlier players'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7370df7827ca950258cbf6fdf3d66ae38f9ed69aff31611fe0527fddf187b000000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000004563918244f4000073f4cae4aec9b4d7682f8cee4d9a273ba063e713665af161200052611fe0517370df7827ca950258cbf6fdf3d66ae38f9ed69aff3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000028ccfa6c57a60000'
  says: 'a third party''s 5 ETH entry pays the first waiting player, 0x70df7827, 2.94 ETH'
  for: [evidence-1, evidence-2, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7370df7827ca950258cbf6fdf3d66ae38f9ed69aff31611fe0527fddf187b000000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000004563918244f4000073f4cae4aec9b4d7682f8cee4d9a273ba063e713665af161200052611fe0517370df7827ca950258cbf6fdf3d66ae38f9ed69aff3103612020526040612000f3'
    '0x70df7827ca950258cbf6fdf3d66ae38f9ed69aff':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, evidence-2, justification, what, action]
- id: waiting
  call: '0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366'
  fn: underdogCount()(uint256)
  is: 2
  says: '2 underdogs wait for a payout'
  for: [evidence-2, notes]
- id: fund
  call: '0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366'
  fn: underdogPayoutFund()(uint256)
  is: 800000000000000000
  says: 'the underdogs'' fund is 0.8 ETH'
  for: [evidence-2, whose, notes]
- id: fees
  storage: '0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366'
  slot: '0x5'
  is: '0x000000000000000000000000000000000000000000000000027f7d0bdb920000'
  says: '0.18 ETH of fees wait for the operator'
  for: [whose, notes]
- id: top
  storage: '0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366'
  slot: '0x6'
  is: '0x000000000000000000000000106867065bb3dbf2628d895985399fb1944dc981'
  says: 'the top dog is 0x10686706'
  for: [what, notes]
- id: head-code
  code: '0x70df7827ca950258cbf6fdf3d66ae38f9ed69aff'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: top-code
  code: '0x106867065bb3dbf2628d895985399fb1944dc981'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366']
  is: 1880000000000000000
  says: 'the contract holds 1.88 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: dogFight pays waiting underdogs by unchecked sends in a later player's call; push runs pay a plain payee and nothing once coded"
  claims: "422a451d2a1821fcbb41356d730922e4500cd9308cff963d8c722e53e9a72862"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only contract.name and contract.code changed to the tool's Etherscan reading; the card's claims and checks are unchanged."
  claims: "071aa42bd5d52f5a2ec058b6c21eee8527f01f83ad255fdd7f95271ecf52fbf7"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Name capitalization restored to the Etherscan reading; only contract.name changed."
  claims: "2f595d1d68159d08ffa026f5759052881b3f52ff43c282d9b284809ae3837ee8"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "090f4aa72ab5609c827a21d3770ff6aec19bd06edc4be3d40b0a406e17cce9b9"
related: []
---

## What happens

EtherTopDog is a 2016 game: each entry pays a share to the top dog, or buys it out, and pays earlier players (underdogs) their markup once the fund allows, all with send. A player whose account has code that can't take the 2,300-gas stipend gets nothing, and the ETH stays.

## Evidence

- [dogFight](https://etherscan.io/address/0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366#code) pays the top dog and the waiting underdogs with unchecked sends in a later player's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xf4cae4aec9b4d7682f8cee4d9a273ba063e71366#code) holds 1.88 ETH; two underdog entries still wait, and the first is owed 1.47 ETH.

## Reviewer notes

### Mechanism

Etherscan's verified source: dogFight() (lines 165-198, also the fallback) takes at least 1 ETH and either buys out the top dog or adds an underdog. addUnderDog sends dividends to the lucky dog (line 225) and the top dog (line 232), then, while the fund covers it, lowers the fund and sends the next underdog its payout (line 264); buyTopDog pays the old top dog (line 290) and throwScraps pays waiting underdogs (line 420). No result is checked, so a send to an account whose code needs more than 2,300 gas fails, the player's transaction succeeds, and the payee is passed over for good.

At the block: 2 underdogs wait, both entries of 0x70df7827 (no code); the top dog is 0x10686706 (no code); fund 0.8 ETH, operator fees 0.18 ETH, balance 1.88 ETH. Entry is open to anyone and nothing closes it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the player's own path: there is no withdraw; it can only play again with new money.
- Ruled out: an owner rescue: the operator only receives fees on a buyout.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
