---
id: contract-1d368e49-stipend-locked-payout
format: 2
title: 'Unverified game pays a player''s balance only by a 2,300-gas transfer'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner settles a player, by transfer to the player''s address; a player whose code can''t take it is not paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1938
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Settle each player''s balance before the player''s account takes code that can''t accept a 2,300-gas transfer.'
evidence_level: onchain
checks:
- id: settle-selector
  bytecode: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  has: '633831534b'
  says: 'the dispatcher has the settle function 0x3831534b(address,uint256)'
  for: [what, evidence-1]
- id: settle-stipend
  bytecode: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  has: '86169082156108fc029083906000818181858888f1'
  says: 'settle''s payout is a CALL given the 2,300-gas stipend (PUSH2 0x08fc) to the address in its first argument'
  for: [what, evidence-1, justification]
- id: owner
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  fn: _owner()(address)
  is: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  says: 'the owner is 0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  for: [evidence-1, notes]
- id: owner-eoa
  code: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  is: empty
  says: 'the owner is an account with no code'
  for: [notes]
- id: owner-nonce
  nonce: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  is: 44
  says: 'the owner has sent 44 transactions'
  for: [notes]
- id: owner-nonce-after
  nonce: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  is: 44
  at: 11373576
  says: 'the owner had sent the same 44 transactions by block 11,373,576'
  for: [notes]
- id: owner-nonce-before
  nonce: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  is: 43
  at: 11373574
  says: 'its last transaction is in block 11,373,575'
  for: [notes]
- id: player
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  fn: players(address)(string,uint256,address,address,bool)
  args: ['0xba2bde80e2880b924fd4495ae50a3b32ccc7385b']
  is: ['fonship', 500000000000000000, '0xba2bde80e2880b924fd4495ae50a3b32ccc7385b', '0x0000000000000000000000000000000000000000', true]
  says: 'player 0xba2bde80e2880b924fd4495ae50a3b32ccc7385b is active with a 0.5 ETH balance'
  for: [evidence-2, whose, notes]
- id: player-eoa
  code: '0xba2bde80e2880b924fd4495ae50a3b32ccc7385b'
  is: empty
  says: 'that player is an account with no code'
  for: [notes]
- id: joins
  logs: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  topic: '0xe82a89aa5144dccdc5ff470c25dcce08c6831e89ba4539f59884ac2da7ae7dda'
  from: 11053420
  to: 11380000
  count: 39
  says: 'the contract logged 39 joins between its deployment and block 11,380,000'
  for: [notes]
- id: fees
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  fn: _fees()(uint256)
  is: 129021442000000001
  says: 'the owner''s booked fees are 0.129021442 ETH'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d']
  is: 1292698538000000001
  says: 'the contract holds 1.292698538 ETH'
  for: [whose, notes]
- id: no-own-exit
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x1c17a56b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xba2bde80e2880b924fd4495ae50a3b32ccc7385b'
  reverts_with: 'SafeMath: subtraction overflow'
  says: 'the player cannot pull even 1 wei through the caller''s reward withdrawal'
  for: [what, evidence-1, notes]
- id: settle-ok
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x3831534b000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  is: '0x'
  says: 'the owner can settle the player'
  for: [what, evidence-2, justification]
- id: settle-reverts-code
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x3831534b000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  override:
    '0xba2bde80e2880b924fd4495ae50a3b32ccc7385b':
      code: '0x600080fd'
  reverts: true
  says: 'with revert-only code at the player, the same settle reverts'
  for: [what, evidence-2, justification, action]
- id: settle-reverts-sstore
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x3831534b000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  override:
    '0xba2bde80e2880b924fd4495ae50a3b32ccc7385b':
      code: '0x600160005500'
  reverts: true
  says: 'with code at the player that only writes one storage slot, the settle reverts too: the payout gets only the stipend'
  for: [what, justification]
- id: settle-ok-stop
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x3831534b000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  override:
    '0xba2bde80e2880b924fd4495ae50a3b32ccc7385b':
      code: '0x00'
  is: '0x'
  says: 'with code that only stops, it succeeds'
  for: [what, justification]
- id: settle-other
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x3831534b000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not contract owner'
  says: 'nobody but the owner can settle'
  for: [what, evidence-1, justification]
- id: settle-cut-max
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x3831534b000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b000000000000000000000000000000000000000000000000063eb89da4ed0000'
  from: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  is: '0x'
  says: 'the owner can settle with a cut of 0.45 ETH of the 0.5 ETH balance'
  for: [notes]
- id: settle-cut-over
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x3831534b000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b000000000000000000000000000000000000000000000000063eb89da4ed0001'
  from: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  reverts_with: 'SafeMath: subtraction overflow'
  says: 'a cut 1 wei larger reverts: the cut plus a tenth of the balance cannot exceed it'
  for: [notes]
- id: result-selector
  bytecode: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  has: '63940ca730'
  says: 'the code has the owner''s other payout 0x940ca730(address,address,uint256)'
  for: [notes]
- id: result-other
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x940ca730000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b000000000000000000000000f436f85a9c26fc71afff2e9dd36c0eee66b8e1de0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not contract owner'
  says: 'the other payout is owner-only too'
  for: [notes]
- id: result-ok
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x940ca730000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b000000000000000000000000f436f85a9c26fc71afff2e9dd36c0eee66b8e1de0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  is: '0x'
  says: 'the owner can run the other payout for two active players'
  for: [notes]
- id: result-reverts-code
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  data: '0x940ca730000000000000000000000000ba2bde80e2880b924fd4495ae50a3b32ccc7385b000000000000000000000000f436f85a9c26fc71afff2e9dd36c0eee66b8e1de0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  override:
    '0xba2bde80e2880b924fd4495ae50a3b32ccc7385b':
      code: '0x600080fd'
  reverts: true
  says: 'it also pays the player in its first argument, and reverts with revert-only code there'
  for: [notes]
- id: transfer-owner-ok
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  fn: 'transferOwnership(address)()'
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x802be31b3c9f28e2e95b3f49e4abc463c847ea26'
  is: '0x'
  says: 'the owner can transfer ownership'
  for: [notes]
- id: transfer-owner-other
  call: '0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d'
  fn: 'transferOwnership(address)()'
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not contract owner'
  says: 'nobody else can transfer ownership'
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
  note: "tools/verify_card.py, another model, from --prepare: settle 0x3831534b is owner-only and pays the player by a 2,300-gas call; the owner is live, the player is no code; with revert-only code or a storage write at the player it reverts."
  claims: "62e7dc53905ed16362d174b68327845d5a83b4428ea2a9bb8a7e2ed0f93bcf2e"
related: []
---

## What happens

This unverified game keeps each player's ETH balance under the player's address. Only the owner settles a player, and it pays the player with a 2,300-gas transfer. If the player's account has code that can't take the stipend, the settle reverts and the balance stays.

## Evidence

- [Settle 0x3831534b](https://etherscan.io/address/0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d#code) is owner-only and pays the player with a 2,300-gas call; a player can't withdraw its balance itself.
- A player holds 0.5 ETH: [settle](https://etherscan.io/address/0x1d368e49de35b515ab8a8c15d38d3a1d391a1c0d#code) succeeds from the owner and reverts with revert-only code at the player.

## Reviewer notes

### Mechanism

Read from bytecode and a decompilation. A payable join (0xa8590321) books msg.value under players[msg.sender] with a name and an active flag. Settle 0x3831534b(address player, uint256 cut) is owner-only: it pays the player its balance less the cut and a tenth, by a CALL with the 2,300-gas stipend to the player's address, books the rest as _fees and clears the player; a failed call reverts the whole settle. The cut plus a tenth may not exceed the balance. 0x940ca730(address,address,uint256) is also owner-only and pays the player in its first argument the same way. The other CALLs are pullFees (owner, _fees only) and 0x1c17a56b, which pays the caller its referral rewards; the player has none. 0xb7d565d0 (owner) moves a player's balance to _fees. There is no player withdrawal, and the payout address is the player's key, not one the owner chooses. Not a proxy. The owner can transfer ownership with transferOwnership(address); no other setting gates settle.

At block 26,660,000 the contract holds 1.292698538 ETH. Player 0xba2bde80e2880b924fd4495ae50a3b32ccc7385b (no code) is active with 0.5 ETH and _fees is 0.129021442 ETH, so the balance is mixed. The owner 0x802be31b3c9f28e2e95b3f49e4abc463c847ea26 has no code and last sent a transaction in block 11,373,575 (December 2020): the path is dormant, but a quiet key is presumed live and can still settle.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Settle of the 0.5 ETH player with no cut from the owner returns; with revert-only code at the player, or code that writes one storage slot, it reverts; with code that only stops it returns; from another caller it reverts with the Ownable message. A cut of 0.45 ETH passes, 1 wei more reverts. 0x940ca730 for two active players returns from the owner, reverts with revert-only code at the first, and reverts from another caller.
- The 39 joins logged up to block 11,380,000 name 31 players; read with players(address) at the block, 21 are active with balances of 1.12064 ETH in total, and about 0.043 ETH is booked to neither players nor fees.
- Ruled out: an own exit (0x1c17a56b from the player reverts; no other CALL pays a player); no upgrade path.
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant owner does not take it out.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
