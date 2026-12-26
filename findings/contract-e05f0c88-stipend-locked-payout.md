---
id: contract-e05f0c88-stipend-locked-payout
format: 2
title: 'Jackpot dice game pays bettors by transfers its croupier or a refund sends'
status: confirmed
severity: INFORMATIONAL
justification: 'A coded bettor''s win or refund fails and stays with the house; the owner needn''t pay it by hand.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe05f0c88ddfcb48345c77c14a440be1d511f7e09"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe05f0c88ddfcb48345c77c14a440be1d511f7e09#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd8aa0107e29281c1241faf461ce4fd8f358f181a"
value:
  usd: 944
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed payout owed; until then the owner can withdraw the ETH and repay a bettor by hand.'
evidence_level: bytecode
checks:
- id: fn-settlebet
  selector: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  fn: settleBet(uint256,bytes32)
  says: 'the croupier''s settleBet(uint256,bytes32)'
  for: [what, evidence-1, justification]
- id: fn-refundbet
  selector: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  fn: refundBet(uint256)
  says: 'refundBet(uint256)'
  for: [what, notes]
- id: fn-withdrawfunds
  selector: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  fn: withdrawFunds(address,uint256)
  says: 'the owner''s withdrawFunds(address,uint256)'
  for: [evidence-2, notes]
- id: real
  tx: '0xa832281330d2b4f8dde691945f8af8bcbe2899a39d595262776a4faf5c0ea6ba'
  to: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  ok: true
  says: 'the real payout, in block 6,694,591'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xe6484ce616e5505f9b92168a30738a724d0b22d8'
  data: '0x00000000'
  from: '0xe6484ce616e5505f9b92168a30738a724d0b22d8'
  at: 6694590
  override:
    '0xe6484ce616e5505f9b92168a30738a724d0b22d8':
      code: '0x3415600657005b73f47d90a562460acae5c7a2aeab826f0ee25f92c431611fe0527fca722cdc00000000000000000000000000000000ef93c6fd032645f89c1c67fa610000527ff875f0848fa3773ee239ab6445421b2171f92258a16d672bafbb20bc6b79ba1b610020527f9c2d859a00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073e05f0c88ddfcb48345c77c14a440be1d511f7e095af161200052611fe05173f47d90a562460acae5c7a2aeab826f0ee25f92c43103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000b5e620f48000'
  says: 'the croupier''s settleBet pays the stored bettor 0.0002 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xe6484ce616e5505f9b92168a30738a724d0b22d8'
  data: '0x00000000'
  from: '0xe6484ce616e5505f9b92168a30738a724d0b22d8'
  at: 6694590
  override:
    '0xe6484ce616e5505f9b92168a30738a724d0b22d8':
      code: '0x3415600657005b73f47d90a562460acae5c7a2aeab826f0ee25f92c431611fe0527fca722cdc00000000000000000000000000000000ef93c6fd032645f89c1c67fa610000527ff875f0848fa3773ee239ab6445421b2171f92258a16d672bafbb20bc6b79ba1b610020527f9c2d859a00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073e05f0c88ddfcb48345c77c14a440be1d511f7e095af161200052611fe05173f47d90a562460acae5c7a2aeab826f0ee25f92c43103612020526040612000f3'
    '0xf47d90a562460acae5c7a2aeab826f0ee25f92c4':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0xe05f0c88ddfcb48345c77c14a440be1d511f7e09'
  slot: '0x0'
  is: '0x000000000000000000000000d8aa0107e29281c1241faf461ce4fd8f358f181a'
  says: 'the owner is 0xd8aa0107'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe05f0c88ddfcb48345c77c14a440be1d511f7e09']
  is: 629699999999999998
  says: 'the contract holds 0.6297 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: settleBet is croupier-only and pays by transfer, reverting on failure; refundBet pays the same way; push pays 0.0002 ETH and coded bettor reverts; 0.6297 ETH held is the house's."
  claims: "3130c64f82d0f02479b586199293585808766151b3da20031d9d46d6c7b128bc"
related: []
---

## What happens

This dice game stores each bettor, and only its croupier can settle a bet and pay a win. If the bettor's account has code that can't take the 2,300-gas stipend, neither the settlement nor the refund goes through, and the stake and the win stay with the house. The bettor can't claim them.

## Evidence

- [settleBet](https://etherscan.io/address/0xe05f0c88ddfcb48345c77c14a440be1d511f7e09#code) is for the croupier alone; it pays the stored bettor with a 2,300-gas transfer and reverts on a failure.
- [The contract](https://etherscan.io/address/0xe05f0c88ddfcb48345c77c14a440be1d511f7e09#code) holds 0.6297 ETH, the house's. Its owner, 0xd8aa0107, can send free ETH to any address, but nothing obliges it.

## Reviewer notes

### Mechanism

settleBet(uint256,bytes32), only for the croupier 0xe6484ce6, looks a bet up by the hash of the reveal, clears it and pays the stored bettor with a CALL that carries the 2,300-gas stipend; it reverts on a failure. A refusal undoes everything, so the bet stays open and its ETH stays set aside.

The owner's path: withdrawFunds(address,uint256), only the owner 0xd8aa0107, for ETH not set aside. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.6297 ETH. The replayed payout was in block 6,694,591 (November 2018). Dormant until the house takes bets again.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 6,694,591), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the bettor can make: none; refundBet, open to anyone for an expired bet, pays by the same kind of transfer.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
