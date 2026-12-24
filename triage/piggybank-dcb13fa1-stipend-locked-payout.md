---
id: piggybank-dcb13fa1-stipend-locked-payout
format: 2
title: 'PiggyBank pays queued investors only by sends a later entrant triggers'
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

PiggyBank queues its investors and pays each a share of its deposit with send, in a later entrant's transaction. If an investor's account has code that can't take the 2,300-gas stipend, the send fails, the queue moves on and the payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3#code) pays the next queued investors with an unchecked send in the entrant's transaction and moves the queue on either way.
- [The contract](https://etherscan.io/address/0xdcb13fa157eebf22ddc8c9aa1d6e394810de6fa3) holds 2.5455 ETH at the block, and the last of its 103 entries is still to be paid.

## Reviewer notes

### Mechanism

enter(), also the fallback, takes 0.05 ETH or more, appends the sender and its deposit to investors, and while balance exceeds the share of investors[k] sends that investor 3% of its deposit (9% for every 25th) with etherAddress.send, lines 68 and 74. The result is dropped; balance falls and k rises (line 78) either way. The owner's fee goes the same way once balance exceeds it. No function pays an investor who was passed over, and the only other function changes the owner.

Dormant: each entry pays one share, small against the deposit. Whoever enters next pays investor 102 its 0.003 ETH, and is itself paid only when someone enters after it.

### Checks

- Header facts: this address alone, at block 26,690,000.
- Executed as read-only calls at the block, with a stand-in for the sender: the send pays the account while it has no code, and the call succeeds without paying it once it has code that writes storage (over 2,300 gas).
- The ETH held is what entries left behind: it pays later shares and the owner's uncollected fees, so it is counted as mixed.
- Ruled out: the investor's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only name a new owner and is sent fees.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #5094: filed as a candidate under PQ-40 from a scan of failed sends whose result the code ignores.
