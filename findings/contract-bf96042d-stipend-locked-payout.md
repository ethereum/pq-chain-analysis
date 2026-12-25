---
id: contract-bf96042d-stipend-locked-payout
format: 2
title: 'Dice game refunds an open bet only by a 2,300-gas transfer the COO sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the COO refunds an open bet, by transfer to the stored gambler; a gambler''s code that can''t take it blocks it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbf96042d61937b1686b81557c3a92806f1727ecf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbf96042d61937b1686b81557c3a92806f1727ecf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 21469
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Refund each open bet before its gambler''s account takes code that can''t accept a 2,300-gas transfer.'
evidence_level: onchain
checks:
- id: refund-sel
  selector: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: refundBet(uint256)
  says: 'refundBet is in the dispatcher'
  for: [what, evidence-1]
- id: coo-msg
  bytecode: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  has: '73656e646572206d75737420626520636f6f'
  says: 'the code holds the revert text ''sender must be coo'''
  for: [evidence-1, justification]
- id: stipend
  bytecode: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  has: '85156108fc02'
  says: 'the payment to a bet''s gambler forwards 2,300 gas when value is sent (ISZERO, PUSH2 0x08fc, MUL before the CALL)'
  for: [what, evidence-1, justification, action]
- id: coo
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: cooAddress()(address)
  is: '0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  says: 'the COO is 0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  for: [what, evidence-1, notes]
- id: coo-eoa
  code: '0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  is: empty
  says: 'the COO is an account with no code'
  for: [notes]
- id: coo-nonce
  nonce: '0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  is: 860
  says: 'the COO has sent 860 transactions'
  for: [notes]
- id: coo-nonce-2021
  nonce: '0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  is: 860
  at: 13737979
  says: 'the COO had sent the same 860 transactions by block 13,737,979 (December 2021)'
  for: [notes]
- id: coo-nonce-before
  nonce: '0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  is: 859
  at: 13737978
  says: 'the COO sent its last transaction in block 13,737,979'
  for: [notes]
- id: paused
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: paused()(bool)
  is: false
  says: 'the game is not paused, which refundBet requires'
  for: [notes]
- id: bet-slot
  storage: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  slot: '0x260ec9e354582e57e43e257b175842b3fc428d0bd9633ab85d778455b34c8c75'
  is: '0x00000000000000000000009403ad0102000000000000000006f05b59d3b20000'
  says: 'bet 0x659c0ce7... (slot 5 mapping) is open: 0.5 ETH staked at block 9,700,269, modulo 2, roll under 1'
  for: [evidence-2, whose, notes]
- id: bet-gambler
  storage: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  slot: '0x260ec9e354582e57e43e257b175842b3fc428d0bd9633ab85d778455b34c8c77'
  is: '0x00000000000000000000000009a709df9f5e5487ccea493e79638f1296b88a59'
  says: 'the gambler stored with that bet is 0x09a709df9f5e5487ccea493e79638f1296b88a59'
  for: [evidence-2, whose, notes]
- id: gambler-eoa
  code: '0x09a709df9f5e5487ccea493e79638f1296b88a59'
  is: empty
  says: 'that gambler is an account with no code'
  for: [notes]
- id: locked
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: lockedInBets()(uint256)
  is: 14192244584106369819
  says: '14.192244584106369819 ETH is reserved for open bets'
  for: [whose, notes]
- id: jackpot
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: jackpotSize()(uint256)
  is: 126000000000000000
  says: 'the jackpot is 0.126 ETH'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbf96042d61937b1686b81557c3a92806f1727ecf']
  is: 14318324298891615972
  says: 'the game holds 14.318324298891615972 ETH'
  for: [whose, notes]
- id: refund-ok
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  data: '0xe1fdb4b4659c0ce7e04cc19969d283c7d10d9acb8e11b611c2c6632641b010ff8e52a715'
  from: '0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  is: '0x'
  says: 'the COO can refund bet 0x659c0ce7... to its gambler'
  for: [what, evidence-2, justification]
- id: refund-reverts-code
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  data: '0xe1fdb4b4659c0ce7e04cc19969d283c7d10d9acb8e11b611c2c6632641b010ff8e52a715'
  from: '0x59cbaaf0b854f75304a171d44882dabcec14f1f1'
  override:
    '0x09a709df9f5e5487ccea493e79638f1296b88a59':
      code: '0x600080fd'
  reverts: true
  says: 'with revert-only code at the gambler, the same refund reverts'
  for: [what, evidence-2, justification, action]
- id: refund-gambler
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  data: '0xe1fdb4b4659c0ce7e04cc19969d283c7d10d9acb8e11b611c2c6632641b010ff8e52a715'
  from: '0x09a709df9f5e5487ccea493e79638f1296b88a59'
  reverts_with: 'sender must be coo'
  says: 'the gambler cannot refund its own bet'
  for: [what, evidence-1, justification]
- id: settle-gambler
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  data: '0xca722cdc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x09a709df9f5e5487ccea493e79638f1296b88a59'
  reverts_with: 'sender must be coo'
  says: 'settleBet refuses a caller other than the COO'
  for: [what, evidence-1]
- id: refund-ceo
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  data: '0xe1fdb4b4659c0ce7e04cc19969d283c7d10d9acb8e11b611c2c6632641b010ff8e52a715'
  from: '0x0001bc50d7dacc2877c7d027c9386145fad772d2'
  reverts_with: 'sender must be coo'
  says: 'the CEO cannot refund it either'
  for: [evidence-1, notes]
- id: cfo-capped
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: withdrawBalance(uint256)
  args: [1000000000000000000]
  from: '0xd5e03675d872ea6c11f1a705d167856ea9f0187b'
  reverts_with: 'Not enough funds.'
  says: 'the CFO cannot withdraw 1 ETH: its withdrawal is capped below the reserved bets and jackpot'
  for: [notes]
- id: kill-blocked
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  data: '0x41c0e1b5'
  from: '0x0001bc50d7dacc2877c7d027c9386145fad772d2'
  reverts_with: 'All bets should be processed (settled or refunded) before self-destruct.'
  says: 'the CEO''s shutdown, which pays the CFO, is refused while bets are open'
  for: [notes]
- id: ceo
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: ceoAddress()(address)
  is: '0x0001bc50d7dacc2877c7d027c9386145fad772d2'
  says: 'the CEO is 0x0001bc50d7dacc2877c7d027c9386145fad772d2'
  for: [notes]
- id: cfo
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: cfoAddress()(address)
  is: '0xd5e03675d872ea6c11f1a705d167856ea9f0187b'
  says: 'the CFO is 0xd5e03675d872ea6c11f1a705d167856ea9f0187b'
  for: [notes]
- id: setcoo-sel
  selector: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: setCOO(address)
  says: 'setCOO is in the dispatcher'
  for: [notes]
- id: setcoo-ceo
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: 'setCOO(address)()'
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x0001bc50d7dacc2877c7d027c9386145fad772d2'
  is: '0x'
  says: 'the CEO can set a new COO'
  for: [notes]
- id: setcoo-other
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: 'setCOO(address)()'
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'sender must be ceo'
  says: 'nobody else can set the COO'
  for: [notes]
- id: pause-sel
  selector: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: pause()
  says: 'pause is in the dispatcher'
  for: [notes]
- id: unpause-sel
  selector: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  fn: unpause()
  says: 'unpause is in the dispatcher'
  for: [notes]
- id: pause-cfo
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  data: '0x8456cb59'
  from: '0xd5e03675d872ea6c11f1a705d167856ea9f0187b'
  is: '0x'
  says: 'the CFO can pause the game'
  for: [notes]
- id: unpause-ok
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  data: '0x3f4ba83a'
  from: '0x0001bc50d7dacc2877c7d027c9386145fad772d2'
  override:
    '0xbf96042d61937b1686b81557c3a92806f1727ecf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000159cbaaf0b854f75304a171d44882dabcec14f1f1'
  is: '0x'
  says: 'with the pause bit set, the CEO can unpause'
  for: [notes]
- id: unpause-other
  call: '0xbf96042d61937b1686b81557c3a92806f1727ecf'
  data: '0x3f4ba83a'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xbf96042d61937b1686b81557c3a92806f1727ecf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000159cbaaf0b854f75304a171d44882dabcec14f1f1'
  reverts_with: 'sender must be ceo'
  says: 'nobody else can unpause'
  for: [notes]

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-179, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refundBet is COO-only and pays the stored gambler by 2,300-gas transfer; the COO is live, the gambler is no code; with revert-only code at the gambler it reverts; 14.32 ETH held."
  claims: "89d5c5cce1753887e1072e4f5add87be0c1ce2baf62bd3aa9cd08f424c1381b1"
related:
- contract-bf96042d-rotate-signer-before-migrating
---

## What happens

This dice game holds the stake of each open bet for the gambler who placed it. Only the COO can settle or refund a bet; a refund pays the stake to the stored gambler by a 2,300-gas transfer. If that account has code that can't take the stipend, the refund reverts and the stake stays.

## Evidence

- [Bytecode](https://etherscan.io/address/0xbf96042d61937b1686b81557c3a92806f1727ecf#code): refundBet reverts with 'sender must be coo' for any other caller and pays the bet's stored gambler with 2,300 gas.
- Bet 0x659c0ce7… holds 0.5 ETH for 0x09a709df…: [refundBet](https://etherscan.io/address/0xbf96042d61937b1686b81557c3a92806f1727ecf#code) succeeds from the COO and reverts with revert-only code at the gambler.

## Reviewer notes

### Mechanism

Unverified Dice2Win-style code, read from the disassembly and the decompiled code of its code hash (code/0x6a915396…sol). placeBet (COO-signed commit) stores stake, modulo, roll-under and block in the bets mapping (slot 5) and msg.sender as the gambler two slots on. settleBet and refundBet require msg.sender == cooAddress. settleBet needs the placing block's hash, so it works only within 250 blocks; after that refundBet is the only way out: it clears the bet and pays the full stake to the stored gambler by transfer, which forwards 2,300 gas and reverts the refund on failure, so the bet and its stake stay. The code has three CALLs and no DELEGATECALL or SELFDESTRUCT: this payment, withdrawBalance (CFO only, pays cfoAddress, capped so open bets and the jackpot stay covered) and the CEO's shutdown (pays cfoAddress, refused while bets are open). No gambler withdrawal exists, and no role can pay a gambler at another address.

At block 26,660,000 the game holds 14.318324298891615972 ETH: 14.192244584106369819 ETH reserved for open bets and a 0.126 ETH jackpot. The open bets' stakes belong to the gamblers, the rest to the house: the balance is mixed. Bet 0x659c0ce7e04cc19969d283c7d10d9acb8e11b611c2c6632641b010ff8e52a715 holds 0.5 ETH, staked at block 9,700,269, for 0x09a709df9f5e5487ccea493e79638f1296b88a59, an account with no code. The COO 0x59cbaaf0b854f75304a171d44882dabcec14f1f1 is an account with no code whose nonce has been 860 since block 13,737,979 (December 2021): the path is dormant, but a quiet key is presumed live and can still refund.

Reopening conditions: the CEO 0x0001bc50d7dacc2877c7d027c9386145fad772d2 can set a new COO with setCOO(address) (selector 0x2ba73c15) and unpause the game with unpause() (0x3f4ba83a); the CFO 0xd5e03675d872ea6c11f1a705d167856ea9f0187b can pause it with pause() (0x8456cb59). The game is not paused at the block.

### Checks

- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- refundBet of bet 0x659c0ce7... from the COO returns; with revert-only code at its gambler it reverts; from the gambler or the CEO it reverts.
- The 797 Commit events of this address (blocks 8,689,105 to 9,800,000) were each read in the bets mapping at the block: 34 bets are open, with stakes of 6.91 ETH in all.
- Ruled out: another exit for a stake (see Mechanism).
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path; the COO's signature is checked on placeBet, not refundBet (a separate card).

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant COO does not take it out.
- 2026-12-24: #5097: at 26,690,000, 3 accounts are owed or hold value; no refused account is established at 26,699,774.
