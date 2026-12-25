---
id: fairbankfomo-26936b69-stipend-locked-payout
format: 2
title: 'FairBank game pays card owners only by sends that players trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Each purchase pays a card''s owner by unchecked send; a coded owner gets nothing and the ETH stays in the game.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x26936b691450a838b6df4965b58f2c53a9139d29"
  name: "FairBankFomo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26936b691450a838b6df4965b58f2c53a9139d29#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1381
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a card owner''s account free of code that can''t take 2,300 gas, or sell the card first; no function pays a missed share.'
evidence_level: source
checks:
- id: record
  source: '0x26936b691450a838b6df4965b58f2c53a9139d29'
  file: FairBankFomo.sol
  line: 229
  has: 'cardList[_cId].playerAddress = _player;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x26936b691450a838b6df4965b58f2c53a9139d29'
  file: FairBankFomo.sol
  line: 632
  has: 'cardList[2].playerAddress.send(_cardAmount);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x3415600657005b73ab3c379ab712b2671db021b6baf32c8d9b53613131611fe0527fd6febde800000000000000000000000000000000000000000000000000000000610000527f0000006400000000000000000000000000000000000000000000000000000000610020527f0000003900000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000002386f26fc100007326936b691450a838b6df4965b58f2c53a9139d295af161200052611fe05173ab3c379ab712b2671db021b6baf32c8d9b5361313103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000005af3107a4000'
  says: 'a third party''s 0.01 ETH purchase pays the card''s owner 0.0001 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x3415600657005b73ab3c379ab712b2671db021b6baf32c8d9b53613131611fe0527fd6febde800000000000000000000000000000000000000000000000000000000610000527f0000006400000000000000000000000000000000000000000000000000000000610020527f0000003900000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000002386f26fc100007326936b691450a838b6df4965b58f2c53a9139d295af161200052611fe05173ab3c379ab712b2671db021b6baf32c8d9b5361313103612020526040612000f3'
    '0xab3c379ab712b2671db021b6baf32c8d9b536131':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: card-owner-code
  code: '0xab3c379ab712b2671db021b6baf32c8d9b536131'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: card2
  call: '0x26936b691450a838b6df4965b58f2c53a9139d29'
  fn: cardList(uint256)(address,uint256)
  args: [2]
  is: ['0xab3c379ab712b2671db021b6baf32c8d9b536131', 5559917313492231481]
  says: 'card 2 belongs to 0xab3c379a'
  for: [evidence-2, notes]
- id: round
  call: '0x26936b691450a838b6df4965b58f2c53a9139d29'
  fn: rId()(uint256)
  is: 15
  says: 'round 15 is running'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x26936b691450a838b6df4965b58f2c53a9139d29']
  is: 920704976000677404
  says: 'the contract holds 0.9207 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy pays card 2's owner 1% by unchecked send; push pays 0.0001 ETH and coded owner gets nothing; round 15 open, 0.9207 ETH held."
  claims: "da876ead29f73987be1a84b2f5528c135973900bb5db2ab583568d877de81fd5"
related: []
---

## What happens

In this game, six cards earn a share of what others spend: each purchase sends the card's owner 1% with send. If that owner's account has code that can't take the 2,300-gas stipend, the purchase goes through, the owner gets nothing, and its share stays in the contract.

## Evidence

- [buy](https://etherscan.io/address/0x26936b691450a838b6df4965b58f2c53a9139d29#code) pays the matching card's stored owner with an unchecked send in the buyer's transaction and records nothing when it fails.
- [The contract](https://etherscan.io/address/0x26936b691450a838b6df4965b58f2c53a9139d29#code) holds 0.9207 ETH and still sells: a 0.01 ETH purchase at the block pays card 2's owner, 0xab3c379a, 0.0001 ETH.

## Reviewer notes

### Mechanism

purchaseCard makes msg.sender a card's owner (line 229). buy, open to anyone, calls bankerFeeDataRecord, which picks a card by the buyer's protection ratio and sends its owner 1% of the purchase (line 632) without checking the result. The seller of a card is paid the same way when the next buyer takes it over, so a coded seller loses the whole price of its card, 5.6 ETH and more at the block.

At the block: round 15 is open, balance 0.9207 ETH; card 2 belongs to 0xab3c379a (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the card owner can make: none for a missed share.
- Ruled out: an owner rescue: the developer's functions don't pay a card's owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
