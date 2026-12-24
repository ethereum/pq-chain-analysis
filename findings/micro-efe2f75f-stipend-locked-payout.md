---
id: micro-efe2f75f-stipend-locked-payout
format: 2
title: 'Micro pays its bettors only by sends that its owner triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner triggers payouts and refunds, by unchecked send; a coded bettor is passed over and gets nothing.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xefe2f75faae72e08a7aa8aa1d9cc644a000a3fd6"
  name: "Micro"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xefe2f75faae72e08a7aa8aa1d9cc644a000a3fd6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 300
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you bet with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0xefe2f75faae72e08a7aa8aa1d9cc644a000a3fd6'
  file: Micro.sol
  line: 278
  has: 'bets[numberOfBets] = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xefe2f75faae72e08a7aa8aa1d9cc644a000a3fd6'
  file: Micro.sol
  line: 363
  has: 'if (!(bets[i].send(share))) emit SendError(roundID, bets[i], share); // Send an SendError event if something goes wrong'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xaf161a2c4ad3153af7cd510c1ed58631a3ac451119074ff35b14496de8d22da2'
  to: '0xefe2f75faae72e08a7aa8aa1d9cc644a000a3fd6'
  ok: true
  says: 'the real payout, in block 6,186,755'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x3a4b8867b83958565b64be5c018e0ea758a259c7'
  data: '0x00000000'
  from: '0x3a4b8867b83958565b64be5c018e0ea758a259c7'
  at: 6186754
  override:
    '0x3a4b8867b83958565b64be5c018e0ea758a259c7':
      code: '0x3415600657005b730a53765848ecb8ccd820781fc47c9c95bfcf3c3631611fe0527fe8878b1100000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073efe2f75faae72e08a7aa8aa1d9cc644a000a3fd65af161200052611fe051730a53765848ecb8ccd820781fc47c9c95bfcf3c363103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016c43fd0869d91b'
  says: 'the owner''s wakeUpProxy pays a stored bettor 0.1025 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x3a4b8867b83958565b64be5c018e0ea758a259c7'
  data: '0x00000000'
  from: '0x3a4b8867b83958565b64be5c018e0ea758a259c7'
  at: 6186754
  override:
    '0x3a4b8867b83958565b64be5c018e0ea758a259c7':
      code: '0x3415600657005b730a53765848ecb8ccd820781fc47c9c95bfcf3c3631611fe0527fe8878b1100000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073efe2f75faae72e08a7aa8aa1d9cc644a000a3fd65af161200052611fe051730a53765848ecb8ccd820781fc47c9c95bfcf3c363103612020526040612000f3'
    '0x0a53765848ecb8ccd820781fc47c9c95bfcf3c36':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xefe2f75faae72e08a7aa8aa1d9cc644a000a3fd6']
  is: 200000000000000052
  says: 'the contract holds 0.2 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: wakeUpProxy and returnBets are owner-only and pay bettors by unchecked send; push pays 0.1025 ETH and coded bettor gets nothing; 0.2 ETH held; owner can withdraw."
  claims: "7d7b583678cb279f78b97aa15d317ac41adc1148e1bacf84c18010a8e8149c53"
related: []
---

## What happens

Micro pools small bets, places them together on Etheroll, and splits a win among the bettors with send when its owner fetches it. If a bettor's account has code that can't take the 2,300-gas stipend, its share is only logged as an error and stays in the contract.

## Evidence

- [distributeWinnings and returnBets](https://etherscan.io/address/0xefe2f75faae72e08a7aa8aa1d9cc644a000a3fd6#code) run only in the owner's calls; they pay stored bettors by send and only log a failure.
- [The contract](https://etherscan.io/address/0xefe2f75faae72e08a7aa8aa1d9cc644a000a3fd6#code) holds 0.2 ETH. Its owner can take the whole balance; the last payout to bettors was in block 6,186,755.

## Reviewer notes

### Mechanism

The fallback stores msg.sender for each bet of a fixed size (line 278). Once a round is full, roll() sends the pool to Etheroll through a proxy, and wakeUpProxy(), only for the owner, brings a win back and pays each bettor its share by send (line 363); returnBets(), only for the owner, refunds a round the same way. A failed send emits SendError, the round is then reset, and no debt is recorded.

The owner's path: ownerWithdraw() sends the whole balance to the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.2 ETH. The last payout was in block 6,186,755 (August 2018). Dormant: a round has to fill, and winnings depend on Etheroll; the owner's refund path does not.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 6,186,755), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the bettor can make: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
