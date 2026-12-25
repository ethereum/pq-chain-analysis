---
id: alchemisteth-6b566554-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot withdraw their WETH from AlchemistEth'
status: confirmed
severity: INFORMATIONAL
justification: 'withdraw, a deposit''s only way out, refuses an account with code; two with over 1 WETH already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6b566554378477490ab040f6f757171c967d03ab"
  name: "AlchemistEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6b566554378477490ab040f6f757171c967d03ab#code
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
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x6b566554378477490ab040f6f757171c967d03ab'
  file: contracts/AlchemistEth.sol
  line: 730
  has: require(!address(msg.sender).isContract() && msg.sender == tx.origin, "Sorry we do not accept contract!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x6b566554378477490ab040f6f757171c967d03ab'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 33
  has: assembly { size := extcodesize(account) }
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: exit
  source: '0x6b566554378477490ab040f6f757171c967d03ab'
  file: contracts/AlchemistEth.sol
  line: 520
  has: function withdraw(uint256 _amount, bool asEth) external nonReentrant noContractAllowed expectInitialized returns (uint256, uint256) {
  says: withdraw takes an amount and pays the depositor
  for:
  - what
  - evidence-1
- id: migrate
  source: '0x6b566554378477490ab040f6f757171c967d03ab'
  file: contracts/AlchemistEth.sol
  line: 398
  has: function migrate(IVaultAdapter _adapter) external expectInitialized onlyGov {
  says: only governance can move the deposits to another vault
  for:
  - notes
- id: plain-stake
  call: '0x6b566554378477490ab040f6f757171c967d03ab'
  data: '0xa1e401a9000000000000000000000000563e051beac60543978fdda1267e5c1746030657'
  is: '0x000000000000000000000000000000000000000000000000d71b0fe0a28e0000'
  says: 0x563e051b has 15.5 WETH on deposit
  for:
  - notes
- id: their-stake
  call: '0x6b566554378477490ab040f6f757171c967d03ab'
  data: '0xa1e401a900000000000000000000000085ff87f383c42e150dd2058195de698512a591df'
  is: '0x0000000000000000000000000000000000000000000000001bc16d674ec80000'
  says: 0x85ff87f3 has 2 WETH on deposit
  for:
  - evidence-2
  - notes
- id: plain
  call: '0x6b566554378477490ab040f6f757171c967d03ab'
  data: '0x38d074360000000000000000000000000000000000000000000000006b8d87f0514700000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x563e051beac60543978fdda1267e5c1746030657'
  is: '0x0000000000000000000000000000000000000000000000006b8d87f0514700030000000000000000000000000000000000000000000000006b8d87f05146ffff'
  says: an account without code withdraws 7.75 WETH, half of its deposit
  for: &id001
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x6b566554378477490ab040f6f757171c967d03ab'
  data: '0x38d074360000000000000000000000000000000000000000000000006b8d87f0514700000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x563e051beac60543978fdda1267e5c1746030657'
  override:
    '0x563e051beac60543978fdda1267e5c1746030657':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: their-code
  code: '0x85ff87f383c42e150dd2058195de698512a591df'
  is: delegation
  says: another account's code is an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x6b566554378477490ab040f6f757171c967d03ab'
  data: '0x38d074360000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x85ff87f383c42e150dd2058195de698512a591df'
  reverts_with: Sorry we do not accept contract!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x6b566554378477490ab040f6f757171c967d03ab'
  data: '0x38d074360000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x85ff87f383c42e150dd2058195de698512a591df'
  override:
    '0x85ff87f383c42e150dd2058195de698512a591df':
      code: 0x
  is: '0x0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
  - evidence-2
- id: emergency
  call: '0x6b566554378477490ab040f6f757171c967d03ab'
  fn: emergencyExit()(bool)
  is: true
  says: the emergency exit flag is on at the block
  for:
  - notes
- id: deposit-paused
  source: '0x6b566554378477490ab040f6f757171c967d03ab'
  file: contracts/AlchemistEth.sol
  line: 490
  has: 'require(!emergencyExit, "emergency pause enabled");'
  says: deposit is paused while the emergency exit flag is on
  for:
  - notes
- id: backing
  call: '0xa258c4606ca8206d8aa700ce2143d7db854d168c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeba649e0010818aa4321088d34bd6162d65e7971'
  is: 55549989415803235990
  says: the vault adapter holds 55.55 shares of the WETH vault behind the deposits
  for:
  - whose
  - notes
- id: share-price
  call: '0xa258c4606ca8206d8aa700ce2143d7db854d168c'
  fn: pricePerShare()(uint256)
  is: 1135246867697019418
  says: one share is worth 1.13525 WETH
  for:
  - notes
- id: head-code
  code: '0x85ff87f383c42e150dd2058195de698512a591df'
  is: delegation
  at: 26691755
  says: at the head the depositor still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller and pays an uncoded one; TokensDeposited accounts sum to totalDeposited; 196 depositors, 16 with code, 192 can withdraw half."
  claims: "f4a099e7395cb69b08fc8548930d9ea08ad8fb5e86658e6eba6c99eb86474bb8"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "f9bdb573adeb6e0cc78dfefaa03d81394d1216358a784e4cea110082e071993e"
related: []
---

## What happens

This Alchemix contract keeps WETH that users deposited and earns with it in a vault. It gives a deposit back only in withdraw, which refuses a caller that has code. A depositor whose account moves to code can no longer take its WETH out. Two depositors with more than 1 WETH already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x6b566554378477490ab040f6f757171c967d03ab#code) refuses a caller that has code, with "Sorry we do not accept contract!".
- [A depositor](https://etherscan.io/address/0x85ff87f383c42e150dd2058195de698512a591df) with 2 WETH on deposit already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

withdraw carries noContractAllowed, which reads the caller's code size and compares the caller with tx.origin. It takes the WETH out of the vault and pays it to the caller. repay and liquidate carry the same check. A deposit that backs a loan can be withdrawn only as far as the loan allows. The emergency exit flag is on at the block; it stops deposits and flush, not withdraw. Governance can move the deposits to another vault with migrate; nothing obliges it to pay a depositor.

At the block, 196 accounts have 53.2656 WETH on deposit; 16 of them have code, but only two of these hold more than 1 WETH and most hold a single wei; 10 have a loan. Half of the deposit could be withdrawn by 192 of them. The contract itself holds no WETH, which is why the value on this card is zero: the deposits sit in a vault, as 55.55 shares worth 63.063 WETH. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the 16 still have EIP-7702 delegations (0xef0100), clearable with their keys; 0x07c6adbb, with no code at the block, has since adopted one and holds 5 wei, making 17; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x563e051b, which has no code, can withdraw half of its deposit, and is refused once it has one byte of code. 0x85ff87f3 is refused as it is.
- withdraw reverts without a reason for an amount of 1 wei; half of a deposit was used instead.
- Every account that emitted TokensDeposited was read at the block (getCdpTotalDeposited, getCdpTotalDebt): 196 have a deposit, and their deposits sum to totalDeposited, 53.2656 WETH. Withdrawing half of each deposit was run for all of them with the caller's code cleared, and 192 succeed.

### History
- 2026-12-24: #5097: at 26,690,000, 196 accounts; at 26,699,774, 17 have EIP-7702 delegations: 0xd7ac4581ef4e2bb6cc3734da183b981bfd0ee2a2, 0x305a41f9582b704224240908d5880393c7c1cfc7, 0xcd684efc2e9491e7d55528b03f0bf2d53e75c09a, 0xdb359e4d3104fd2661d05b3bcbd7562c9da76a71, 0x2cdf675e966ca6c95cede42144f774031991a60a, 0xe49163628cf197e1c3ceb43381a266b074ace73f, 0xf33364a83b6002d5070ec5fa31f5d9eb93572732, 0x187089b33e5812310ed32a57f53b3fad0383a19d, 0x85ff87f383c42e150dd2058195de698512a591df, 0xe126b3e5d052f1f575828f61feba4f4f2603652a, 0xe08753f2caf86cfa29ce24b1ca765f6f3a25a68d, 0x79522998af5ce9895842ab7a6210b5e224c089d2, 0xfdc3e8edd74a90fe971ef7d56a0c66c870b10f5d, 0x40dfc27ca78b6fbcfb78e91d3d2426cf6a281e39, 0x07c6adbb822833e93aa8fb6a24d9cf04365c0868, 0x6289071a919d25e5ae90754e851e6f8507108245, 0x26d83b05c25967f1c1399cf6b7329f065c7a40cc.
