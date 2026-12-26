---
id: royaltysplitter-df9a7c4b-stipend-locked-payout
format: 2
title: 'One payee''s code locks both payees'' shares in a royalty splitter'
status: confirmed
severity: INFORMATIONAL
justification: 'Both shares leave in one call by transfer; if either payee''s code refuses it, neither is paid, and nothing can change.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa"
  name: "royaltySplitter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 34036
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Before either payee''s account takes code that refuses 2,300 gas, call withdraw and point the royalties at a new splitter.'
evidence_level: source
checks:
- id: w1
  source: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  file: royaltySplitter.sol
  line: 229
  has: 'address payable wallet1=payable(0x38201568A7fEce8Da2248461810a9D42FACcf313);'
  says: 'the first payee is fixed in the code'
  for: [what, whose, notes]
- id: w2
  source: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  file: royaltySplitter.sol
  line: 230
  has: 'address payable wallet2=payable(0x010C1B559e332D8aC0796D9B49031044B3FeAdB0);'
  says: 'the second payee is fixed in the code'
  for: [what, whose, notes]
- id: open
  source: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  file: royaltySplitter.sol
  line: 246
  has: 'function withdraw() external {'
  says: 'anyone can call withdraw'
  for: [evidence-1, justification]
- id: pay1
  source: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  file: royaltySplitter.sol
  line: 249
  has: 'payable(wallet1).transfer(walletBalance);'
  says: 'the first payee gets its share by transfer'
  for: [what, evidence-1, justification, action]
- id: pay2
  source: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  file: royaltySplitter.sol
  line: 250
  has: 'payable(wallet2).transfer(balance.sub(walletBalance));'
  says: 'the second payee gets the rest in the same call'
  for: [what, evidence-1, justification, action]
- id: first-push-plain
  call: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  data: '0x3ccfd60b'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  is: '0x'
  says: 'a third party''s withdraw pays both payees today'
  for: [evidence-1, justification, what, action]
- id: first-push-coded
  call: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  data: '0x3ccfd60b'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x38201568a7fece8da2248461810a9d42faccf313':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: 'the same call reverts once that account has code that needs more than 2,300 gas'
  for: [evidence-1, justification, what, action]
- id: second-push-coded
  call: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  data: '0x3ccfd60b'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x010c1b559e332d8ac0796d9b49031044b3feadb0':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: 'the same call reverts once that account has code that needs more than 2,300 gas'
  for: [evidence-1, justification, what, action]
- id: devwallet
  source: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  file: royaltySplitter.sol
  line: 229
  has: '//dev wallet'
  says: 'the code names the first payee the dev wallet'
  for: [whose, notes]
- id: devfee
  source: '0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa'
  file: royaltySplitter.sol
  line: 232
  has: 'uint256 devFee=5; //5%'
  says: 'the first payee takes a 5% dev fee of each withdrawal'
  for: [whose, notes]
- id: w1-code
  code: '0x38201568a7fece8da2248461810a9d42faccf313'
  is: delegation
  says: 'the first payee has an EIP-7702 delegation at the block'
  for: [evidence-2, notes]
- id: w2-code
  code: '0x010c1b559e332d8ac0796d9b49031044b3feadb0'
  is: empty
  says: 'the second payee has no code at the block'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa']
  is: 2352374536999464999
  says: 'the contract holds 2.3524 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is open and pays both fixed wallets by transfer (lines 246-250); code at either reverts both; whose operator: 5% devFee to the dev wallet (229,232), royalties are fees"
  claims: "de63da51876124430e22f3006e9193d3b84d8b7889de25ff44ecf80cd1d45a57"
related: []
---

## What happens

This splitter collects royalties and pays them to two wallets fixed in its code, 5% and 95%, in one call anyone can make, each with transfer. If either wallet's account takes code that can't take the 2,300-gas stipend, the call reverts for both: one payee's code locks the other's share too.

## Evidence

- [withdraw](https://etherscan.io/address/0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa#code) pays both wallets with transfer in one call; with such code at either wallet the whole call reverts.
- [The contract](https://etherscan.io/address/0xdf9a7c4bad39cc914e204d1adab53da21e2fafaa#code) holds 2.3524 ETH, has no owner and no other way to send ETH; the 5% payee already has an EIP-7702 delegation, which takes the transfer.

## Reviewer notes

### Mechanism

withdraw() has no caller check. It computes 5% (devFee) and sends it to wallet1 (0x38201568, commented as the dev wallet), then the rest to wallet2 (0x010c1b55), each with transfer. Either failure reverts the call. The wallets are set in the code with no setter, there is no owner, and nothing else sends ETH.

Whose money: royalties, split as a 5% dev fee to wallet1, which the code calls the dev wallet (lines 229, 232), and the rest to wallet2. Royalties and fees are the operator's money, so `whose` is operator. Who holds each wallet is not established.

At the block: balance 2.3524 ETH. wallet1 has an EIP-7702 delegation to 0x63c0c19a and still takes the transfer; wallet2 has no code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: withdraw succeeds today, and reverts with code that writes storage at either wallet.
- Ruled out: a payee's own withdrawal of its share: withdraw pays both or neither.
- Ruled out: an owner rescue: there is no owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed; whose users -> operator: royalties split as a 5% dev fee to the wallet the code calls the dev wallet and the rest to the second wallet are fees (new checks devwallet, devfee); the deployer and 1.2 ETH sentences and their tx check dropped (#4338 ruling 2).
- 2026-12-24: #5097: at 26,690,000, 2 accounts are owed or hold value; at 26,699,774, 1 has an EIP-7702 delegation: 0x38201568a7fece8da2248461810a9d42faccf313.
