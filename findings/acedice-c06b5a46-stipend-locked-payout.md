---
id: acedice-c06b5a46-stipend-locked-payout
format: 2
title: 'AceDice drops an expired bet''s refund when the bettor''s code refuses it'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet, by unchecked send; a coded bettor''s refund is only logged and becomes the house''s.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc06b5a46c0028f4b79f25d70e185155a0b471596"
  name: "AceDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc06b5a46c0028f4b79f25d70e185155a0b471596#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xae113b2fa9df869e45f9578ea8b02e0bc30ed7ac"
value:
  usd: 29
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Bettors: refund an expired bet before the account takes code that can''t take 2,300 gas. Team: keep a failed refund owed.'
evidence_level: source
checks:
- id: record
  source: '0xc06b5a46c0028f4b79f25d70e185155a0b471596'
  file: AceDice.sol
  line: 305
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xc06b5a46c0028f4b79f25d70e185155a0b471596'
  file: AceDice.sol
  line: 582
  has: 'if (beneficiary.send(amount)) {'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73ae113b2fa9df869e45f9578ea8b02e0bc30ed7ac31611fe0527fe1fdb4b461eadb618c87dea1cc3f32c18ab653688176c39f7cd1129bd520be6b610000527f3cddc60200000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073c06b5a46c0028f4b79f25d70e185155a0b4715965af161200052611fe05173ae113b2fa9df869e45f9578ea8b02e0bc30ed7ac3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a third party''s refund pays the stored bettor 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73ae113b2fa9df869e45f9578ea8b02e0bc30ed7ac31611fe0527fe1fdb4b461eadb618c87dea1cc3f32c18ab653688176c39f7cd1129bd520be6b610000527f3cddc60200000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073c06b5a46c0028f4b79f25d70e185155a0b4715965af161200052611fe05173ae113b2fa9df869e45f9578ea8b02e0bc30ed7ac3103612020526040612000f3'
    '0xae113b2fa9df869e45f9578ea8b02e0bc30ed7ac':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0xae113b2fa9df869e45f9578ea8b02e0bc30ed7ac'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc06b5a46c0028f4b79f25d70e185155a0b471596']
  is: 19200000000000000
  says: 'the contract holds 0.0192 ETH'
  for: [evidence-2, whose, notes]
- id: parent-code
  code: '0x70d28b8d6c19f3074a3edf3033f0defa7a4ce4df'
  is: contract
  bytes: 19516
  says: 'the carded AceDice contract has the same code size'
  for: [notes]
- id: frees
  source: '0xc06b5a46c0028f4b79f25d70e185155a0b471596'
  file: AceDice.sol
  line: 557
  has: 'lockedInBets -= uint128(diceWinAmount);'
  says: 'a refund releases the bet''s locked amount before the send'
  for: [what, justification, notes]
- id: withdraw
  source: '0xc06b5a46c0028f4b79f25d70e185155a0b471596'
  file: AceDice.sol
  line: 195
  has: 'jackpotSize + lockedInBets + withdrawAmount <= address(this).balance'
  says: 'withdrawFunds keeps back only the jackpot and the locked bets'
  for: [what, justification, notes]
- id: owner
  call: '0xc06b5a46c0028f4b79f25d70e185155a0b471596'
  fn: owner()(address)
  is: '0xae113b2fa9df869e45f9578ea8b02e0bc30ed7ac'
  says: 'the owner is 0xae113b2f, the simulated bettor'
  for: [notes, whose]
- id: same-size
  code: '0xc06b5a46c0028f4b79f25d70e185155a0b471596'
  is: contract
  bytes: 19516
  says: 'the runtime code is 19,516 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0x70d28b8d6c19f3074a3edf3033f0defa7a4ce4df'
  has: '600360006101000a81548173ffffffffffffffffffffffffffffffffffffffff'
  says: 'the parent''s code has this contract''s 32 bytes at offset 9,758'
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refundBet is open to anyone; it frees lockedInBets (557) and sends by unchecked send (582); withdrawFunds keeps back only jackpot and locked bets (195; bettor is owner: operator"
  claims: "f5137a76b1ae38be7c517ffbe88a77c789e385b97ec5d295437077306b0df586"
related: [acedice-70d28b8d-stipend-locked-payout]
---

## What happens

AceDice takes bets that the house settles. Once a bet has expired, anyone can call refundBet, which closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes, the stake is no longer owed, and the house can withdraw it.

## Evidence

- [refundBet](https://etherscan.io/address/0xc06b5a46c0028f4b79f25d70e185155a0b471596#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0xc06b5a46c0028f4b79f25d70e185155a0b471596#code) holds 0.0192 ETH. An expired bet of 0.01 ETH by 0xae113b2f can be refunded now.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 305). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 582) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. Refusing it frees the stake for the house: lockedInBets drops first (line 557), and withdrawFunds checks only the jackpot and the locked bets (line 195). settleBet pays a win the same way.

At the block: balance 0.0192 ETH. The simulated bet is 0.01 ETH from 0xae113b2fa9df869e45f9578ea8b02e0bc30ed7ac (no code). The bettor can make the call itself, which works if its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first. The refund needs nobody at the house. The bettor is the contract's owner, so the open bets at the block are the house's own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Same code as 0x70d28b8d, filed: both runtimes are 19,516 bytes and share the 32 bytes at offset 9,758; the full code hashes match at the block, and the verified source text is the same.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Read at the block: the bettor is the contract's owner, so the open bets are the house's own and the value is the operator's.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4546: filed as a candidate under PQ-40: a copy in use of the code of acedice-70d28b8d-stipend-locked-payout, with refundable bets of its own.
- 2026-12-22: #4578: re-rated funds-loss on the lead's ruling (14:55 on #4578): a refused refund is freed for the house to withdraw (lines 557 and 195); the count of open bets is cut to the bet the push runs back.
- 2026-12-22: #4578: the lead ruled (16:30 on #4578) that funds-loss stands; value.whose set to operator, since the bettor is the contract's owner (call check).
- 2026-12-22: #4578: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
