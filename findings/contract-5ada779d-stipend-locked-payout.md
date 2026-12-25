---
id: contract-5ada779d-stipend-locked-payout
format: 2
title: 'A coin-flip game pays wins only by a transfer in the oracle''s callback'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the oracle''s callback pays a win, by transfer, and it runs once; a coded winner loses its win and its stake.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5ada779d7afd59989b34b9ec76dde75d3868a232"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5ada779d7afd59989b34b9ec76dde75d3868a232#code
  proxy_of:
  copies: 2
  family: '0x276c9b5353de5826bf72de2a1d7ff4f06e928f3eae62fa663d1f818ee92664e5'
  upgradeable: "no"
  admin: "0xc5b221ac9a50f95611a39ede3a363fa661a5069d"
value:
  usd: 38
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: bytecode
checks:
- id: fn-1fe543e3
  bytecode: '0x5ada779d7afd59989b34b9ec76dde75d3868a232'
  has: '0x631fe543e3'
  says: 'the oracle''s callback, rawFulfillRandomWords'
  for: [what, evidence-1, justification]
- id: fn-e086e5ec
  bytecode: '0x5ada779d7afd59989b34b9ec76dde75d3868a232'
  has: '0x63e086e5ec'
  says: 'the owner''s withdrawal, withdrawETH()'
  for: [notes]
- id: push-plain
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  data: '0x00000000'
  from: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  override:
    '0x271682deb8c4e0901d1a1550ad2e64d568e69909':
      code: '0x36600557005b73c8d8d70173f00d738c66b08c01a4b0deda09dcb931611fe0527f1fe543e3c0ed65aadcd6058a36d39bba7349f2cd5b406f9e075237916d67cb3b610000527f738e73e300000000000000000000000000000000000000000000000000000000610020527f0000004000000000000000000000000000000000000000000000000000000000610040527f0000000100000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080526000600061008460007f0000000000000000000000000000000000000000000000000000000000000000735ada779d7afd59989b34b9ec76dde75d3868a2325af161200052611fe05173c8d8d70173f00d738c66b08c01a4b0deda09dcb93103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000597a2b8699b454'
  says: 'Chainlink''s callback pays the stored player 0.0252 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  data: '0x00000000'
  from: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  override:
    '0x271682deb8c4e0901d1a1550ad2e64d568e69909':
      code: '0x36600557005b73c8d8d70173f00d738c66b08c01a4b0deda09dcb931611fe0527f1fe543e3c0ed65aadcd6058a36d39bba7349f2cd5b406f9e075237916d67cb3b610000527f738e73e300000000000000000000000000000000000000000000000000000000610020527f0000004000000000000000000000000000000000000000000000000000000000610040527f0000000100000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080526000600061008460007f0000000000000000000000000000000000000000000000000000000000000000735ada779d7afd59989b34b9ec76dde75d3868a2325af161200052611fe05173c8d8d70173f00d738c66b08c01a4b0deda09dcb93103612020526040612000f3'
    '0xc8d8d70173f00d738c66b08c01a4b0deda09dcb9':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: subscription
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args: [846]
  is: [8566974472557687328, 4, '0xc780e679b4ca9c9cc72b50a39e5ee06316af6d52', ['0x900d669bc82d4ad79d1d00244ff6309323914ca5', '0x5155ddf109c239dac6122365080dfc63e6d16d86', '0x9f2170aaafa7242f3987978d70a4eadc32730e6e', '0x5ada779d7afd59989b34b9ec76dde75d3868a232']]
  says: 'the subscription holds 8.567 LINK and serves this contract'
  for: [evidence-2, notes]
- id: payee-code
  code: '0xc8d8d70173f00d738c66b08c01a4b0deda09dcb9'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5ada779d7afd59989b34b9ec76dde75d3868a232']
  is: 25255599655612726
  says: 'the contract holds 0.0253 ETH'
  for: [evidence-2, whose, notes]
- id: commitment
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getCommitment(uint256)(bytes32)
  args: ['0x132dcaf51397683c3aac5b3fb684a6918d35371d557146fbb2eb99163a6880b2']
  is: '0x4b986b94e1ac238e7027a1c64479798b9d77eb5bb89a971598ea313daef49389'
  says: 'the last request is still unfulfilled'
  for: [notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x735ada779d7afd59989b34b9ec76dde75d3868a2323f739f2170aaafa7242f3987978d70a4eadc32730e6e3f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: '1 other address has this contract''s code hash'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e26-699c-76e3-beaf-c64f7d5f23fa, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded show the callback pays the stored player 0.0252 ETH by stipend transfer and pays nothing once it has code; subscription 846 is funded and the last request's commitment is set."
  claims: "db12a1ddbc4258c9f31519a0317e3b63a110c0faa47a507032704fe3f6f39b7a"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0x9f2170aa have the parent's code hash at block 26,660,000 (other-copies); the callback's stipend send and unfulfilled request still pass."
  claims: "1abf07be34225372c39e5b6e8820e477467275474fc683d9ddbee39109c35a2c"
related: []
---

## What happens

This game lets card holders bet ETH on a coin flip. Only Chainlink's callback pays a win, with transfer. If the player's account has code that can't take the 2,300-gas stipend, the callback fails and is not repeated, so the game never finishes and the stake stays in the contract.

## Evidence

- [The callback](https://etherscan.io/address/0x5ada779d7afd59989b34b9ec76dde75d3868a232#code) can be sent only by Chainlink's coordinator and pays the stored player double its bet with a 2,300-gas transfer.
- [The contract](https://etherscan.io/address/0x5ada779d7afd59989b34b9ec76dde75d3868a232#code) holds 0.0253 ETH, the stakes of two bets, from blocks 18,370,147 and 18,370,377, that got no answer.

## Reviewer notes

### Mechanism

play stores the player and the bet and asks Chainlink VRF v2 for a number. rawFulfillRandomWords (0x1fe543e3) pays an ETH win with a CALL that carries the 2,300-gas stipend before it marks the game as finished. The coordinator only records whether the callback succeeded, so a refused win is never paid. The game has the same functions as the verified FloridaManFlip (0x5155ddf1).

The owner can withdraw the ETH (0xe086e5ec). Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.0253 ETH; the contract has made 11 requests and none was fulfilled, the last (block 18,370,377) with its commitment still set. Subscription 846 holds 8.57 LINK and serves this contract; the VRF v2 coordinator still answers (its last fulfilment was in block 26,428,818). The simulation runs the callback for the request from block 18,370,147 with a win; its player is 0xc8d8d701 (no code). Dormant since October 2023.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code (`other-copies`).
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim or refund by the player in the decompiled code: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-23: #4478: `copies` is 2: 0x9f2170aa runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
