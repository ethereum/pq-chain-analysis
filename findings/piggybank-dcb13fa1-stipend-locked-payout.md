---
id: piggybank-dcb13fa1-stipend-locked-payout
format: 2
title: 'PiggyBank pays queued investors only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue by unchecked send; a coded investor is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3"
  name: "PiggyBank"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf303bde76a36411b7c0459efdd2e5f7069964203"
value:
  usd: 3862
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued investor''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: source
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x3415600657005b7323c83ea3c94ae25a8338e59adaef8b345a84984931611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073dcb13fa157eebf22ddc8c9aa1d6e394810de6fa35af161200052611fe0517323c83ea3c94ae25a8338e59adaef8b345a8498493103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000aa87bee538000'
  says: 'a third party''s 1 ETH entry pays investor 102 0.003 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x3415600657005b7323c83ea3c94ae25a8338e59adaef8b345a84984931611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073dcb13fa157eebf22ddc8c9aa1d6e394810de6fa35af161200052611fe0517323c83ea3c94ae25a8338e59adaef8b345a8498493103612020526040612000f3'
    '0x23c83ea3c94ae25a8338e59adaef8b345a849849':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: send-share
  source: '0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3'
  file: PiggyBank.sol
  line: 74
  has: 'investors[k].etherAddress.send(transactionAmount);'
  says: 'the investor''s share goes out by send and the result is dropped'
  for: [what, evidence-1, justification, notes]
- id: enter-fn
  selector: '0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3'
  fn: enter()
  says: 'the code has enter(), the function that queues an entrant and pays the queue'
  for: [what, evidence-1, justification]
- id: next-after
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7fe97dcb62000000000000000000000000000000000000000000000000000000005f525f5f60045f670de0b6b3a764000073dcb13fa157eebf22ddc8c9aa1d6e394810de6fa35af1507fb4f40c61000000000000000000000000000000000000000000000000000000005f5260205f60045f5f73dcb13fa157eebf22ddc8c9aa1d6e394810de6fa35af15060205ff3'
    '0x23c83ea3c94ae25a8338e59adaef8b345a849849':
      code: '0x60005460005560006000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000067'
  says: 'after that entry, with code at investor 102 as above, the next investor to be paid is number 103: 102 was passed over'
  for: [what, evidence-1, justification, notes]
- id: next
  call: '0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3'
  fn: k()(uint256)
  is: 102
  says: 'the next investor to be paid is number 102'
  for: [evidence-2, notes]
- id: count
  storage: '0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000067'
  says: '103 investors have entered, numbered 0 to 102'
  for: [evidence-2, notes]
- id: investor-code
  code: '0x23c83ea3c94ae25a8338e59adaef8b345a849849'
  is: empty
  says: 'investor 102 has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3']
  is: 2545508375376846309
  says: 'the contract holds 2.5455 ETH'
  for: [evidence-2, whose, notes]
- id: replay-plain
  call: '0x23c83ea3c94ae25a8338e59adaef8b345a849849'
  at: 1260750
  data: '0xe97dcb62'
  from: '0x23c83ea3c94ae25a8338e59adaef8b345a849849'
  override:
    '0x23c83ea3c94ae25a8338e59adaef8b345a849849':
      code: '0x731497e97789518752dc52466b00330d8a19611ba931611fe0523660006000376000600036600066b1a2bc2ec5000073dcb13fa157eebf22ddc8c9aa1d6e394810de6fa36301c9c380f161200052611fe051731497e97789518752dc52466b00330d8a19611ba93103612020527fb4f40c6100000000000000000000000000000000000000000000000000000000613000526102006140006004613000600073dcb13fa157eebf22ddc8c9aa1d6e394810de6fa3620186a0f15061400051612040526060612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000027f7d0bdb9200000000000000000000000000000000000000000000000000000000000000000065'
  says: 'the real entry of block 1,260,751 rerun from its sender on the prior state, at 30M gas: investor 100 gets 0.18 ETH and k moves to 101'
  for: [evidence-3, what, justification]
- id: replay-coded
  call: '0x23c83ea3c94ae25a8338e59adaef8b345a849849'
  at: 1260750
  data: '0xe97dcb62'
  from: '0x23c83ea3c94ae25a8338e59adaef8b345a849849'
  override:
    '0x23c83ea3c94ae25a8338e59adaef8b345a849849':
      code: '0x731497e97789518752dc52466b00330d8a19611ba931611fe0523660006000376000600036600066b1a2bc2ec5000073dcb13fa157eebf22ddc8c9aa1d6e394810de6fa36301c9c380f161200052611fe051731497e97789518752dc52466b00330d8a19611ba93103612020527fb4f40c6100000000000000000000000000000000000000000000000000000000613000526102006140006004613000600073dcb13fa157eebf22ddc8c9aa1d6e394810de6fa3620186a0f15061400051612040526060612000f3'
    '0x1497e97789518752dc52466b00330d8a19611ba9':
      code: '0x60005460005560006000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000065'
  says: 'the same with code at investor 100 that needs more than 2,300 gas: the entry succeeds, it gets nothing and k still moves to 101'
  for: [evidence-3, what, justification, action]
- id: replay-stays
  call: '0x23c83ea3c94ae25a8338e59adaef8b345a849849'
  at: 1260750
  data: '0xe97dcb62'
  from: '0x23c83ea3c94ae25a8338e59adaef8b345a849849'
  override:
    '0x23c83ea3c94ae25a8338e59adaef8b345a849849':
      code: '0x73dcb13fa157eebf22ddc8c9aa1d6e394810de6fa331611fe0523660006000376000600036600066b1a2bc2ec5000073dcb13fa157eebf22ddc8c9aa1d6e394810de6fa36301c9c380f161200052611fe05173dcb13fa157eebf22ddc8c9aa1d6e394810de6fa33103612020527fb4f40c6100000000000000000000000000000000000000000000000000000000613000526102006140006004613000600073dcb13fa157eebf22ddc8c9aa1d6e394810de6fa3620186a0f15061400051612040526060612000f3'
    '0x1497e97789518752dc52466b00330d8a19611ba9':
      code: '0x60005460005560006000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec500000000000000000000000000000000000000000000000000000000000000000065'
  says: 'then the contract''s balance rises by the whole 0.05 ETH entry: the 0.18 ETH share stays in it'
  for: [evidence-3, what, notes]
- id: real-tx
  tx: '0x878f5f20f20a4ab859adc0cdb46c709b25ba87a27b4efc9146026739336dabc0'
  to: '0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3'
  says: 'an investor''s 0.05 ETH entry in block 1,260,751'
  for: [evidence-3]
- id: investor-100
  call: '0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3'
  fn: investors(uint256)(address,uint256)
  args: [100]
  is: ['0x1497e97789518752dc52466b00330d8a19611ba9', 2000000000000000000]
  says: 'investor 100 is 0x1497e977, with a 2 ETH deposit: its share, 9% as a 25th investor, is 0.18 ETH'
  for: [evidence-3, notes]
- id: real-payee-code
  code: '0x1497e97789518752dc52466b00330d8a19611ba9'
  at: 1260750
  is: empty
  says: 'that investor had no code before the entry'
  for: [evidence-3, notes]
- id: inner-balance
  call: '0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3'
  fn: balance()(uint256)
  is: 1417438315316786249
  says: 'the contract counts 1.4174 ETH as its pot: about 1.13 ETH of what it holds is outside it'
  for: [whose, notes]
- id: fees
  call: '0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3'
  fn: fees()(uint256)
  is: 9566405226660787696
  says: 'the owner''s fee total is 9.5664 ETH: it is sent only once the pot is larger'
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a810-e1d3-7240-bbde-e7535988340e, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enter sends shares by unchecked send (PiggyBank.sol:74) and k rises either way; the replayed entry of block 1,260,751 pays a plain investor and nothing to a coded one"
  claims: "142b9c3a4d84351491df2185331ee3386d4900bdfe2a00adadda9c247388003e"
related: []
---

## What happens

PiggyBank queues its investors and pays each a share of its deposit with send, in a later entrant's transaction. If an investor's account has code that can't take the 2,300-gas stipend, the send fails, the queue moves on and the payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3#code) pays the next queued investors with an unchecked send in the entrant's transaction and moves the queue on either way.
- [The contract](https://etherscan.io/address/0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3) holds 2.5455 ETH at the block, and the last of its 103 entries is still to be paid.
- [A later entry](https://etherscan.io/tx/0x878f5f20f20a4ab859adc0cdb46c709b25ba87a27b4efc9146026739336dabc0) paid investor 100 its 0.18 ETH. Run again with code there that needs more than 2,300 gas, it succeeds, pays nothing and moves on.

## Reviewer notes

### Mechanism

enter(), also the fallback, takes 0.05 ETH or more, appends the sender and its deposit to investors, and while the pot (balance) exceeds the share of investors[k] and k is below the new entrant's place, sends that investor 3% of its deposit (9% for every 25th) with etherAddress.send, lines 68 and 74. The result is dropped; the pot falls and k rises (line 78) either way. The owner's fee goes the same way once the pot exceeds it. No function pays an investor who was passed over, and the only other function changes the owner.

The entrant sends the transaction and loses nothing when another investor's send fails. Dormant: the last entry was in block 1,309,108. Only investor 102 is waiting: whoever enters next pays it its 0.003 ETH, and is itself paid only when someone enters after it.

### Checks

- Header facts: this address alone, at block 26,690,000.
- Executed as read-only calls at the block, with a stand-in for the sender: the send pays the account while it has no code, and the call succeeds without paying it once it has code that writes storage (over 2,300 gas).
- Replayed: the real entry of block 1,260,751, from its sender on the state of block 1,260,750, at 30M gas, as is and with storage-writing code at investor 100. Paid as is; with code, nothing paid, k still moves on and the contract keeps the share.
- The pot counts 1.4174 ETH of the 2.5455 ETH held. Traces to block 26,690,000: seven sends failed in 2016, 1.188 ETH in all, owner fees and investors' shares. The ETH held pays later shares and holds failed owner fees, so it is counted as mixed.
- Ruled out: the investor's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only name a new owner and is sent fees.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #5094: filed as a candidate under PQ-40 from a scan of failed sends whose result the code ignores.
- 2026-12-24: #5129: confirmed; a real payout replayed on the state before it, with and without code at the investor.
