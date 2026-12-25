---
id: splitter-8e8b3ac3-stipend-locked-payout
format: 2
title: 'One payee''s code locks all three shares of a splitter'
status: confirmed
severity: INFORMATIONAL
justification: 'All three shares leave in one call by transfer; if one payee''s code refuses it, nobody is paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8e8b3ac3b3f37fee0fb0632022b197a41ec76ad8"
  name: "splitter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e8b3ac3b3f37fee0fb0632022b197a41ec76ad8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2399
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Call Payout before any of the three accounts takes code that refuses 2,300 gas; the payees can''t be changed.'
evidence_level: source
checks:
- id: record
  source: '0x8e8b3ac3b3f37fee0fb0632022b197a41ec76ad8'
  file: browser/contract.sol
  line: 9
  has: 'address[] recipients = [0x2D925F20FcFDB9FAfdB5D70788E12434805Ab35c,'
  says: 'the three payees are written into the code'
  for: [what, evidence-1, whose]
- id: push
  source: '0x8e8b3ac3b3f37fee0fb0632022b197a41ec76ad8'
  file: browser/contract.sol
  line: 41
  has: 'payable(recipients[0]).transfer(splitAmount1);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b732d925f20fcfdb9fafdb5d70788e12434805ab35c31611fe0527f354d7e4000000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000738e8b3ac3b3f37fee0fb0632022b197a41ec76ad85af161200052611fe051732d925f20fcfdb9fafdb5d70788e12434805ab35c3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000008e1bc9bf0400000'
  says: 'a third party''s Payout pays the first wallet 0.64 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b732d925f20fcfdb9fafdb5d70788e12434805ab35c31611fe0527f354d7e4000000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000738e8b3ac3b3f37fee0fb0632022b197a41ec76ad85af161200052611fe051732d925f20fcfdb9fafdb5d70788e12434805ab35c3103612020526040612000f3'
    '0x2d925f20fcfdb9fafdb5d70788e12434805ab35c':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x2d925f20fcfdb9fafdb5d70788e12434805ab35c'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x8e8b3ac3b3f37fee0fb0632022b197a41ec76ad8']
  is: 1600000000000000000
  says: 'the contract holds 1.6 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: Payout is public and pays the three fixed recipients by transfer (41-43); push runs back it; no setter or other way out"
  claims: "bd69bd63c5da125303501dea181c0f05c3dfaf9ab4ae9f3bb9057071abb6d4ee"
related: []
---

## What happens

This splitter pays three wallets fixed in its code, 40%, 30% and 30%, in one call anyone can make, each with transfer. If one of the three accounts has code that can't take the 2,300-gas stipend, the call reverts for all: one payee's code locks the other two shares too.

## Evidence

- [Payout](https://etherscan.io/address/0x8e8b3ac3b3f37fee0fb0632022b197a41ec76ad8#code) is open to anyone; it pays all three wallets with transfer in one call, so one refusal reverts the whole payout.
- [The contract](https://etherscan.io/address/0x8e8b3ac3b3f37fee0fb0632022b197a41ec76ad8#code) holds 1.6 ETH, which can be paid out now: 0.64 ETH to 0x2d925f20 and 0.48 ETH to each of the other two.

## Reviewer notes

### Mechanism

The three recipients are written into the code (line 9), with no setter and no other function that sends ETH. Payout() sends 40% to the first (line 41) and 30% to each of the others. A refusal reverts the call. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out). The contract was read for the 1 to 10 ETH tier and left out as the operator's own wallets; the rulings of 2026-12-22 on #4338 (02:09, payees fixed in the code count; 04:48) put it back in.

Whose money: the three payees'. Who they are is not established.

At the block: balance 1.6 ETH; the simulated payee is 0x2d925f20 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner or a setter: neither exists.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
