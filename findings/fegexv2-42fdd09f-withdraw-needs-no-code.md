---
id: fegexv2-42fdd09f-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot get their INU back'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the user can take its balance out, and the call refuses an account with code unless the controller lists it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x42fdd09fca12359f32e3d36f1700e480ff6ebb49"
  name: "FEGexV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x42fdd09fca12359f32e3d36f1700e480ff6ebb49#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
- id: gate
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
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
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: fegex 2.sol
  line: 664
  has: codehash := extcodehash(account)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdrawtoken
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: fegex 2.sol
  line: 874
  has: function withdrawToken(uint256 amt) external noContract
  says: withdrawToken carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: fegex 2.sol
  line: 881
  has: _pushUnderlying(tokenIn, msg.sender, amt);
  says: the balance is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  data: '0x50baa62200000000000000000000000000000000000000000000000000001e3e33578163'
  from: '0x3be891a598351b050aab90729abcb11a0e54a24d'
  is: 0x
  says: an account without code can call withdrawToken for 33,252.5 INU
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  data: '0x50baa62200000000000000000000000000000000000000000000000000001e3e33578163'
  from: '0x3be891a598351b050aab90729abcb11a0e54a24d'
  override:
    '0x3be891a598351b050aab90729abcb11a0e54a24d':
      code: '0x00'
  reverts_with: Unapproved contracts are not allowed to interact with the swap
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x00f29171d7bcdc464a0758cf3217fe83173772b9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  is: 170862889391607
  says: the contract holds 170,862.89 INU
  for:
  - whose
  - notes
  - evidence-2
- id: whitelist
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: 'fegex 2.sol'
  line: 661
  has: 'if(IsWhiteListContract(account)) {  return false; }'
  says: the check lets an account on the controller's list pass
  for:
  - notes
- id: whitelist-set
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: 'fegex 2.sol'
  lines:
  - 668
  - 669
  has: 'require(msg.sender == _controller);'
  says: only the controller can add an account to that list
  for:
  - notes
- id: exit-withdrawwrap
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: 'fegex 2.sol'
  line: 885
  has: 'function withdrawWrap(uint256 amt) external noContract nonReentrant'
  says: withdrawWrap, the wrap balance's exit, carries the same check
  for:
  - notes
- id: gate-paytoken
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: 'fegex 2.sol'
  lines:
  - 1324
  - 1325
  has: 'external noContract nonReentrant'
  says: PayToken, which moves a balance to a payee, carries the same check
  for:
  - notes
- id: gate-sellsmart
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: 'fegex 2.sol'
  lines:
  - 1144
  - 1147
  has: 'noContract nonReentrant'
  says: SELLSmart, which moves a balance, carries the same check
  for:
  - notes
- id: gate-addliquidity
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: 'fegex 2.sol'
  lines:
  - 895
  - 896
  has: 'noContract nonReentrant'
  says: addBothLiquidity, which moves a balance, carries the same check
  for:
  - notes
- id: gate-removeliquidity
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: 'fegex 2.sol'
  lines:
  - 923
  - 924
  has: 'noContract nonReentrant'
  says: removeBothLiquidity, which moves a balance, carries the same check
  for:
  - notes
- id: held-wrap
  call: '0xf786c34106762ab4eeb45a51b42a62470e9d5332'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  is: 212014496916490752
  says: the contract holds 212.01 Wrap
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdrawToken and the other balance moves, the whitelist controller can set, and the INU and Wrap balances re-run at the block."
  claims: "8f2f36369ffac4bf01ca19ada3854274125153bc455871714655f04187f723a2"
related: []
---

## What happens

FEGexV2 keeps the INU that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its INU back.

## Evidence

- [withdrawToken](https://etherscan.io/address/0x42fdd09fca12359f32e3d36f1700e480ff6ebb49#code) refuses a caller that has code. The other functions that move a balance carry the same check.
- [The contract](https://etherscan.io/address/0x42fdd09fca12359f32e3d36f1700e480ff6ebb49#code) holds 170,862.89 INU. 0x3be891a5 can take out 33,252.5 INU today, but not once its account has code.

## Reviewer notes

### Mechanism

withdrawToken carries a check that reads the caller's code size, and pays only the caller. Every function that moves a balance, including withdrawWrap, PayToken, SELLSmart and the liquidity functions, carries the same check. The controller can put an account on a list that the check lets pass (addWhiteListContract), so it can let a refused user out; nothing obliges it to.

At the block, 3 accounts have 33,252.5 INU and 5 accounts have 136.73 Wrap; none of them has code. The contract holds 170,862.89 INU and 212.01 Wrap. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x3be891a5, which has no code, can call withdrawToken, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved an INU or Wrap token with it was listed, and its balance and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
