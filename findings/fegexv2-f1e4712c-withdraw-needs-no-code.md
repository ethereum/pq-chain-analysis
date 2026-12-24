---
id: fegexv2-f1e4712c-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot get their FEG back'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the user can take its balance out, and the call refuses an account with code unless the controller lists it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf1e4712c44b24d5633972a6b0edca99b967d989e"
  name: "FEGexV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf1e4712c44b24d5633972a6b0edca99b967d989e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 497
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  file: fegex 2.sol
  line: 682
  has: require(isContract(msg.sender) == false, 'Unapproved contracts are not allowed to interact with the swap');
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  file: fegex 2.sol
  line: 664
  has: codehash := extcodehash(account)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdrawtoken
  source: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  file: fegex 2.sol
  line: 867
  has: function withdrawToken(uint256 amt) external noContract
  says: withdrawToken carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  file: fegex 2.sol
  line: 874
  has: _pushUnderlying(tokenIn, msg.sender, amt);
  says: the balance is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  data: '0x50baa62200000000000000000000000000000000000000000000000bf76f3667f0bf0adf'
  from: '0x50a95d3a50554fc86152df3e98bb2c0f5e575246'
  is: 0x
  says: an account without code can call withdrawToken for 220,743,714,080.64 FEG
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  data: '0x50baa62200000000000000000000000000000000000000000000000bf76f3667f0bf0adf'
  from: '0x50a95d3a50554fc86152df3e98bb2c0f5e575246'
  override:
    '0x50a95d3a50554fc86152df3e98bb2c0f5e575246':
      code: '0x00'
  reverts_with: Unapproved contracts are not allowed to interact with the swap
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  fn: userBalanceInternal(address)(uint256,uint256)
  args:
  - '0xb7319f02a88186bf13dd00be20255c7786a612e2'
  is:
  - 7759924336351241850
  - 0
  says: 0xb7319f02 has 7,759,924,336.35 FEG in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0xb7319f02a88186bf13dd00be20255c7786a612e2'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  data: '0x50baa6220000000000000000000000000000000000000000000000006bb0ca11f01fe67a'
  from: '0xb7319f02a88186bf13dd00be20255c7786a612e2'
  reverts_with: Unapproved contracts are not allowed to interact with the swap
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  data: '0x50baa6220000000000000000000000000000000000000000000000006bb0ca11f01fe67a'
  from: '0xb7319f02a88186bf13dd00be20255c7786a612e2'
  override:
    '0xb7319f02a88186bf13dd00be20255c7786a612e2':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x389999216860ab8e0175387a0c90e5c52522c945'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  is: 1985535247860107779947
  says: the contract holds 1.986 trillion FEG
  for:
  - whose
  - notes
- id: exit-withdrawwrap
  source: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  file: 'fegex 2.sol'
  line: 878
  has: 'function withdrawWrap(uint256 amt) external noContract nonReentrant'
  says: withdrawWrap, the wrap balance's exit, carries the same check
  for:
  - notes
- id: gate-paytoken
  source: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  file: 'fegex 2.sol'
  line: 1318
  has: 'external noContract nonReentrant'
  says: PayToken, which moves a balance to a payee, carries the same check
  for:
  - notes
- id: gate-sellsmart
  source: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  file: 'fegex 2.sol'
  lines:
  - 1137
  - 1140
  has: 'noContract nonReentrant'
  says: SELLSmart, which moves a balance, carries the same check
  for:
  - notes
- id: gate-addliquidity
  source: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  file: 'fegex 2.sol'
  lines:
  - 888
  - 889
  has: 'noContract nonReentrant'
  says: addBothLiquidity, which moves a balance, carries the same check
  for:
  - notes
- id: gate-removeliquidity
  source: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  file: 'fegex 2.sol'
  lines:
  - 916
  - 917
  has: 'noContract nonReentrant'
  says: removeBothLiquidity, which moves a balance, carries the same check
  for:
  - notes

- id: credited
  call: '0xf1e4712c44b24d5633972a6b0edca99b967d989e'
  fn: userBalanceInternal(address)(uint256,uint256)
  args:
  - '0x1e5c8533c4c2395c4479d915565ccc014fcc1d5b'
  is:
  - 670629110
  - 42690000926253
  says: 0x1e5c8533, which never sent the contract a transaction, has 0.670629 FEG in it
  for:
  - notes
- id: head-code
  code: '0xb7319f02a88186bf13dd00be20255c7786a612e2'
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
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdrawToken and the other balance moves, the delegated user's refusal and the FEG balance re-run at the block; the holder counts match totalSupply1."
  claims: "e55ebab44c947989ee7bcf3a3a612649cb419e100f45ce70b6d99152569b647f"
- who: "skylenet:T-01a2a10b-8d43-760d-810c-bfceb75812c9, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gate on withdrawToken refuses a coded caller and pays only the caller; refused and cleared show a delegated holder; credited backs the recounted 115 balances"
  claims: "585bd348094264998b260357bf2edb6b773cdbf5ce94b3707b65a9f0876f9050"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "7233a847ab3abde2635b3c2833d1d15f5a1d971ae43696446e1e285ffdb1e63c"
related: []
---

## What happens

FEGexV2 keeps the FEG that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its FEG back. Some accounts with a balance already have code.

## Evidence

- [withdrawToken](https://etherscan.io/address/0xf1e4712c44b24d5633972a6b0edca99b967d989e#code) refuses a caller that has code. The other functions that move a balance carry the same check.
- [An account](https://etherscan.io/address/0xb7319f02a88186bf13dd00be20255c7786a612e2) with 7,759,924,336.35 FEG in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdrawToken carries a check that reads the caller's code size, and pays only the caller. Every function that moves a balance, including withdrawWrap, PayToken, SELLSmart and the liquidity functions, carries the same check. The controller can put an account on a list that the check lets pass (addWhiteListContract), so it can let a refused user out; nothing obliges it to.

At the block, 115 accounts have a balance, 1,773,634,855,552.5 FEG in all; 9 of them have code, all of it EIP-7702 delegations, with 7,913,153,889.56 FEG. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 9 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x50a95d3a, which has no code, can call withdrawToken, and is refused once it has one byte of code. 0xb7319f02 is refused as it is.
- Every account that ever sent the contract a transaction, moved a token with it, or appears in its events, calls or storage was listed, and its balance and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4734: recounted from every account the contract's events, calls and storage name: 115 accounts have a balance, not 111; the 4 missing hold 1.10 FEG and have no code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 115 accounts; at 26,699,774, 10 have EIP-7702 delegations: 0x6358b872eafef5ff0959ed28bccd51171811f99f, 0xac1c51c08621fc84e10e9d246642d1c69833d810, 0x5146beb219f0602a422a3b40a5c777da571a2dbe, 0x5ca883d2fccfba0d25a265f811a4324ebe14d9a5, 0x13806cde4d60a62c342878dbb7df144e7527f350, 0x75cedcafd9d7dc69f70a8276810fa23b24d9c372, 0x7d1aa791676df4151248f1fdae50f3a164c3585e, 0xb7319f02a88186bf13dd00be20255c7786a612e2, 0xf5b85b1a7ec0685a1dc349aa04dd36a6eb5efb5f, 0xafddace11a0d0d7f37c67385724d3f4056199d64.
