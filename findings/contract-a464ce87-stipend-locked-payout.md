---
id: contract-a464ce87-stipend-locked-payout
format: 2
title: 'Coin game pays winners only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner pays a winning bet, by transfer; a coded winner makes the call revert and can''t claim its win.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa464ce87d6ae47c23254f9bb431274cdc4164625"
  name: Game
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa464ce87d6ae47c23254f9bb431274cdc4164625#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3fb8e882a6372fb9438b419c043f546e49383d4b"
value:
  usd: 251
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you bet with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xa464ce87d6ae47c23254f9bb431274cdc4164625'
  fn: pay(uint256,bytes32)
  says: 'the code has pay(uint256,bytes32), the function that stores and pays'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x3fb8e882a6372fb9438b419c043f546e49383d4b'
  data: '0x00000000'
  from: '0x3fb8e882a6372fb9438b419c043f546e49383d4b'
  override:
    '0x3fb8e882a6372fb9438b419c043f546e49383d4b':
      code: '0x36600557005b7372e2d1a26e9369cd22b5c6bc9a41f6867b39a46031611fe0527f8e6bee9700000000000000000000000000000000000000000000000000000000610000527f0000010311752bd26e3f14a443ac02e263ef3f66efb0ab5df471a88ff2c34c05610020527f4fdccd4f00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073a464ce87d6ae47c23254f9bb431274cdc41646255af161200052611fe0517372e2d1a26e9369cd22b5c6bc9a41f6867b39a4603103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000173c4410b3b3000'
  says: 'the owner''s pay sends a stored bettor 0.1046 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x3fb8e882a6372fb9438b419c043f546e49383d4b'
  data: '0x00000000'
  from: '0x3fb8e882a6372fb9438b419c043f546e49383d4b'
  override:
    '0x3fb8e882a6372fb9438b419c043f546e49383d4b':
      code: '0x36600557005b7372e2d1a26e9369cd22b5c6bc9a41f6867b39a46031611fe0527f8e6bee9700000000000000000000000000000000000000000000000000000000610000527f0000010311752bd26e3f14a443ac02e263ef3f66efb0ab5df471a88ff2c34c05610020527f4fdccd4f00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073a464ce87d6ae47c23254f9bb431274cdc41646255af161200052611fe0517372e2d1a26e9369cd22b5c6bc9a41f6867b39a4603103612020526040612000f3'
    '0x72e2d1a26e9369cd22b5c6bc9a41f6867b39a460':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  call: '0xa464ce87d6ae47c23254f9bb431274cdc4164625'
  fn: owner()(address)
  is: '0x3fb8e882a6372fb9438b419c043f546e49383d4b'
  says: 'the owner is 0x3fb8e882'
  for: [justification, evidence-1, notes]
- id: round
  call: '0xa464ce87d6ae47c23254f9bb431274cdc4164625'
  fn: roundNumber()(uint256)
  is: 259
  says: 'the last round is 259'
  for: [evidence-2, notes]
- id: owner-takes
  call: '0xa464ce87d6ae47c23254f9bb431274cdc4164625'
  data: '0x5e318e07000000000000000000000000000000000000000000000000025203839e720000'
  from: '0x3fb8e882a6372fb9438b419c043f546e49383d4b'
  is: '0x'
  says: 'the owner''s withdrawFees can take 0.1672 ETH, nearly the whole balance, at the block'
  for: [notes]
- id: payee-code
  code: '0x72e2d1a26e9369cd22b5c6bc9a41f6867b39a460'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa464ce87d6ae47c23254f9bb431274cdc4164625']
  is: 167254067893084160
  says: 'the contract holds 0.1673 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a631-5b89-72d1-9867-e512c78ced02, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay is owner-only and reverts on a refused transfer (push-coded); the ABI has no bettor claim; owner-takes shows withdrawFees reaches the whole balance"
  claims: "3a9541076eb536a8adbe970ba0b35e655472c71ba26c03b66e62274c5aa8a9ee"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "e001ec0bc658d9b7d442220f3c7fc87059060c6b8c3393e3cdbe45a02c6a869d"
related: []
---

## What happens

Players bet on heads or tails in this game, and its owner then pays each winning bet, one call at a time, with transfer. If the winner's account has code that can't take the 2,300-gas stipend, the call reverts, and the winner has no function to claim its win.

## Evidence

- [pay](https://etherscan.io/address/0xa464ce87d6ae47c23254f9bb431274cdc4164625#code) is for the owner alone; it pays the stored bettor with transfer, so a refusal reverts it.
- [The contract](https://etherscan.io/address/0xa464ce87d6ae47c23254f9bb431274cdc4164625#code) holds 0.1673 ETH. A bet of the last round, 259, can still be paid: 0.1046 ETH to 0x72e2d1a2.

## Reviewer notes

### Mechanism

Etherscan's verified source: sendBet stores a bet and its bettor (line 1184). startSettlementProcess, onlyOwner, closes the round, and pay(round, bet), onlyOwner, pays one bet with transfer (line 1238). A refusal reverts that call only; other bets can still be paid. The owner's withdrawFees can take nearly the whole balance, an unpaid win included; nothing obliges it to pay a winner.

At the block: balance 0.1673 ETH, round 259 settled in block 5,648,494 (May 2018). The owner is 0x3fb8e882. New rounds need the owner to open them and an outside random-number service to answer. The simulated payee is 0x72e2d1a2 (no code); whether its side won that round is not checked, because the code doesn't check it either.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by the bettor: none; the published ABI has no such function.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5021: confirmed by a second reader; the owner's withdrawal of the balance read at the block and noted.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
