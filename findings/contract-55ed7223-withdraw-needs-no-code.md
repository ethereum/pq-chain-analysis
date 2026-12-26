---
id: contract-55ed7223-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their NERD back'
status: confirmed
severity: INFORMATIONAL
justification: 'The calls that return a stake refuse an account with code; 13 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb777aee78f9711d8618458b3e12855d6a5cc3b95"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: exit
  selector: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  fn: withdraw(uint256)
  says: the code has withdraw(uint256), the staker's exit
  for:
  - what
  - evidence-1
  - justification
  - action
- id: exit-all
  selector: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  fn: withdrawAll()
  says: the code has withdrawAll()
  for:
  - what
  - evidence-1
- id: size
  bytecode: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  has: 3b15159056
  says: the code reads the caller's code size (EXTCODESIZE)
  for:
  - notes
- id: plain-stake
  call: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  data: '0x6a911f57000000000000000000000000778bef270bd30aa69f38477e71405c873b0801020000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000152ebedeb7bfe3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  says: 0x778bef27 has 6,252 NERD in its position 0
  for:
  - notes
- id: plain
  call: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x778bef270bd30aa69f38477e71405c873b080102'
  is: 0x
  says: that staker, without code, can withdraw the position
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x778bef270bd30aa69f38477e71405c873b080102'
  override:
    '0x778bef270bd30aa69f38477e71405c873b080102':
      code: '0x00'
  reverts_with: Not contract
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-1
- id: their-code
  code: '0xa2068d327bec74fe935ffb0f387ee0bed27d03b7'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  data: '0x6a911f57000000000000000000000000a2068d327bec74fe935ffb0f387ee0bed27d03b70000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000017ab639c295eee800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  says: 0xa2068d32 has 6,986 NERD in its position 0
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa2068d327bec74fe935ffb0f387ee0bed27d03b7'
  reverts_with: Not contract
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa2068d327bec74fe935ffb0f387ee0bed27d03b7'
  override:
    '0xa2068d327bec74fe935ffb0f387ee0bed27d03b7':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xed1273928ba97eed7b49e82c2f39d512d7591112'
  fn: balanceOf(address)(uint256)
  args:
  - '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  is: 1141193000000000000000000
  says: the contract holds 1,141,193 NERD
  for:
  - whose
  - notes
- id: emergency
  selector: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  fn: emergency(address)
  says: the code has emergency(address)
  for:
  - notes
- id: emergency-owner
  call: '0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b'
  data: '0x45941ee0000000000000000000000000ed1273928ba97eed7b49e82c2f39d512d7591112'
  from: '0xb777aee78f9711d8618458b3e12855d6a5cc3b95'
  is: 0x
  says: the owner can call emergency(NERD)
  for:
  - notes
- id: head-code
  code: '0xa2068d327bec74fe935ffb0f387ee0bed27d03b7'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f89-b152-75ad-822a-5dce49778d0e, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode gate on withdraw, withdrawAll and claim, the delegated staker's refusal and the NERD balance re-run at the block; no other call returns a stake."
  claims: "817fdf8361e303975132423723090f7e2a563df7b33b0d98c69f656ab70a5bae"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "cd3dfdaab50f0f3250acbeebaca68de40ef60e4e5fed8553512d9e6ca5839399"
related: []
---

## What happens

This pool keeps the NERD that users stake and gives it back only to the staker itself. The calls that do so refuse an account that has code. A staker whose account moves to code can no longer get its NERD back. 13 accounts with a stake already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x55ed722399c4f602b610c5d5e1ec4d5c62f0580b#code) refuse a caller that has code. The decompiled code shows no other call that returns a stake to its owner.
- [A staker](https://etherscan.io/address/0xa2068d327bec74fe935ffb0f387ee0bed27d03b7) with 6,986 NERD in one position already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

The source is not verified. withdraw(uint256) takes the number of one of the caller's positions, withdrawAll() all of them; both require that the caller has no code ("Not contract") and pay only the caller. The view 0x6a911f57(address,uint256) returns a position. The owner has an emergency(address) call (only the owner) that the decompiled code shows moving a token's balance to the owner, so it could repay a refused user by hand; nothing obliges it to.

At the block, 83 accounts have 1,141,193 NERD staked; 13 of them have code, all of it EIP-7702 delegations, with 179,718 NERD. The contract holds 1,141,193 NERD. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 13 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as read-only calls at the block: 0x778bef27, which has no code, can withdraw a position, and is refused once it has one byte of code. 0xa2068d32 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and all its positions and its code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 83 accounts; at 26,699,774, 13 have EIP-7702 delegations: 0x3d7164c118cd4f7ed28acdf5db62f2a7b7a15f22, 0xab18913e732754d2977348f2c824f6bc32b216e4, 0x68c5ec544fcc5ce9686ae063ff184556d74bc6f7, 0xc7af5fbf04f26d2e61cfffb0b3372935179b05fd, 0x5d1f54362b83c3e7e2d57f0ba858399b921ef7bd, 0xc1b615f77f350e598faede0a1a43549800f81881, 0xa2068d327bec74fe935ffb0f387ee0bed27d03b7, 0x1ff9a7f53f6dcc39bb8ec419f16af067aa370a4a, 0xed53036f802e2b6adbb62f0824bcc33ccc6017af, 0xe297fbed1407dad6d8c2fad606ef15a5cb3d2041, 0xe537f01ddfd271408ac65b2a4a938fc9fdf292b2, 0xcd8dfde5c0af50e7a904251e7c5f6c31f699303e, 0xfeed92282fc1ed20fdc0ad6a618cb1b08d3e1846.
