---
id: x15-a39fcb48-stipend-locked-payout
format: 2
title: 'x15 pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa39fcb48adf288f143459d57a1a0756718c919ae"
  name: "x15"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa39fcb48adf288f143459d57a1a0756718c919ae#code
  proxy_of:
  copies: 2
  family: "0xc48adedac66615ad4d2ed0ddb62790437ed4a6a47e581bd28be7f4ef05c15403"
  upgradeable: "no"
  admin: "0xc48baaa44c868d555461c31ae9d2c10418203fbf"
value:
  usd: 3047
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: source
checks:
- id: record
  source: '0xa39fcb48adf288f143459d57a1a0756718c919ae'
  file: x15.sol
  line: 38
  has: 'participants[idx].etherAddress = msg.sender;'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0xa39fcb48adf288f143459d57a1a0756718c919ae'
  file: x15.sol
  line: 55
  has: 'participants[payoutIdx].etherAddress.send(transactionAmount);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73301b088c267bcc3a132691a8b18f9e5a4465e51531611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000de0b6b3a7640000073a39fcb48adf288f143459d57a1a0756718c919ae5af161200052611fe05173301b088c267bcc3a132691a8b18f9e5a4465e5153103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000e40eed9960eb5556'
  says: 'a third party''s 16 ETH entry pays 0x301b088c 16.4333 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73301b088c267bcc3a132691a8b18f9e5a4465e51531611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000de0b6b3a7640000073a39fcb48adf288f143459d57a1a0756718c919ae5af161200052611fe05173301b088c267bcc3a132691a8b18f9e5a4465e5153103612020526040612000f3'
    '0x301b088c267bcc3a132691a8b18f9e5a4465e515':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  storage: '0xa39fcb48adf288f143459d57a1a0756718c919ae'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000016'
  says: '22 participants have entered'
  for: [evidence-2, notes]
- id: idx
  storage: '0xa39fcb48adf288f143459d57a1a0756718c919ae'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: 'participant 8, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: fees
  storage: '0xa39fcb48adf288f143459d57a1a0756718c919ae'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the owner''s fee counter is 0 ETH'
  for: [whose, notes]
- id: pot
  storage: '0xa39fcb48adf288f143459d57a1a0756718c919ae'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000001c4f89310dcc0000'
  says: 'the payout counter is 2.04 ETH'
  for: [evidence-2, whose, notes]
- id: head
  storage: '0xa39fcb48adf288f143459d57a1a0756718c919ae'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e573'
  is: '0x000000000000000000000000301b088c267bcc3a132691a8b18f9e5a4465e515'
  says: 'participant 8 is 0x301b088c'
  for: [evidence-2, notes]
- id: head-paid
  storage: '0xa39fcb48adf288f143459d57a1a0756718c919ae'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e574'
  is: '0x00000000000000000000000000000000000000000000000075f610f70ed20000'
  says: 'it entered 8.5 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x301b088c267bcc3a132691a8b18f9e5a4465e515'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa39fcb48adf288f143459d57a1a0756718c919ae']
  is: 2032000000000000002
  says: 'the contract holds 2.032 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter (x15.sol 55) sends the head by unchecked send in a later entrant's call; push runs pay a plain head and nothing once coded"
  claims: "890871771efbebf8c18554d54774a5645e79b19642cf7bd98f0281ba94725277"
- who: "skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block and the header facts match the node: the verified x15 source stores msg.sender (line 38) and pays the queue head by unchecked send (line 55); a third party's entry pays 0x301b088c 16.4333 ETH, and with code that needs more than 2,300 gas the call still succeeds and nothing reaches it; participant 8 is next and has no code; the contract holds 2.032 ETH. The only change is the header copies 1 -> 2 with family 0xc48adeda and the matching Reviewer-notes line and History entry."
  claims: "42ff2391a20499af41c939e5d07a9e3855885e061f8521e60c3cf38900c027b8"
related: []
---

## What happens

x15 is a 2016 queue: each entry lines its sender up for 1.93 times what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xa39fcb48adf288f143459d57a1a0756718c919ae#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xa39fcb48adf288f143459d57a1a0756718c919ae#code) holds 2.032 ETH; 14 of 22 participants still wait, and the next one entered 8.5 ETH, so its payout waits for about 15 ETH of entries.

## Reviewer notes

### Mechanism

enter() (also the fallback) stores msg.sender and the amount (lines 38-39), adds the entry to the payout counter, and when the counter exceeds twice the head's entry sends the head 1.93 times its entry (line 55) without checking the result; it then lowers the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: 22 participants, payoutIdx 8, participant 8 (0x301b088c, no code) entered 8.5 ETH, payout counter 2.04 ETH, fee counter 0 ETH, balance 2.032 ETH. Entry is open to anyone and nothing closes it.

### Checks

- Header facts: this address alone, at block 26,660,000; 2 addresses run this code.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

- Copies (#4478): 2 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-22: copies 1 -> 2, the in-use accounts, with their list (#4478, skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
