---
id: bankrolllending-f7a542a7-signed-shortcut-lost
format: 2
title: Edgeless lenders with real code lose signed withdrawals, not direct ones
status: confirmed
severity: INFORMATIONAL
justification: 'Only casino wallets send the signed withdrawal, for no pay, so a lender cannot vouch; its own withdraw stays open.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  name: BankrollLending
  project: edgeless
  code: verified
  code_url: https://etherscan.io/address/0xf7a542a7f61d6479e8c63b8c43943df32262d71d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Before lenders' accounts take real code, tell them to use withdraw, which pays the same stake without a
  signature.
evidence_level: source
checks:
- id: for-fn
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 320
  - 323
  has: function withdrawFor(address to, uint value, uint index, uint8 v, bytes32 r, bytes32 s) public onlyAuthorized
    withdrawPhase{ address from = ecrecover(keccak256(to, value, cycle), v, r, s); makeWithdrawal(from, to, value,
    index);
  says: withdrawFor is onlyAuthorized and withdraws for the address recovered from the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 433
  - 436
  has: require(casino.authorized(msg.sender));
  says: onlyAuthorized refuses a sender the casino does not list as authorized
  for:
  - evidence-1
  - justification
  - what
- id: debit
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 332
  - 343
  has: uint newStake = safeSub(stakes[from], value);
  says: a withdrawal is subtracted from the stake of the recovered address or of the caller
  for:
  - action
  - evidence-1
  - evidence-2
  - what
  - whose
- id: pay
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 344
  - 345
  has: assert(token.transfer(to, safeSub(value, withdrawGasCost)));
  says: both withdrawals pay the same amount through the same internal function
  for:
  - action
- id: safesub
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 45
  - 48
  has: assert(b <= a);
  says: a debit above the stake reverts
  for:
  - notes
- id: zero-stake
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: stakes(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: address(0), which an empty recovery gives, has no stake to debit
  for:
  - what
- id: direct
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 307
  - 309
  has: function withdraw(address to, uint value, uint index) public withdrawPhase{ makeWithdrawal(msg.sender, to,
    value, index);
  says: withdraw debits the caller's own stake in the same phase and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct-tx
  tx: '0x5717cf5035727a0bae1162ff0adb595e55321d9ebac62af8b0b9fd3254bada0d'
  to: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  ok: true
  says: a lender's own withdraw call succeeded in block 8,124,742
  for:
  - evidence-2
- id: stakes-map
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 82
  - 83
  has: mapping(address => uint) public stakes;
  says: the contract keeps a stake per user
  for:
  - what
  - whose
- id: add-deposit
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 221
  - 229
  has: assert(token.transferFrom(to, address(this), value));
  says: a user's deposit moves the user's tokens in and records the stake
  for:
  - what
- id: token
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: token()(address)
  is: '0x801f67ec764459f9ec3cb9d6b998547f2de6ed3f'
  says: the token staked here
  for:
  - what
- id: symbol
  call: '0x801f67ec764459f9ec3cb9d6b998547f2de6ed3f'
  fn: symbol()(string)
  is: T-EDG
  says: the staked token's symbol is T-EDG
  for:
  - what
- id: token-name
  call: '0x801f67ec764459f9ec3cb9d6b998547f2de6ed3f'
  fn: name()(string)
  is: T-Edgeless
  says: the staked token's name is T-Edgeless
  for:
  - notes
- id: held
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: tokenBalance()(uint256)
  is: '10'
  says: the contract holds 10 T-EDG (the token has 0 decimals)
  for:
  - notes
- id: cycle
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: cycle()(uint256)
  is: '89'
  says: the current cycle is 89
  for:
  - what
- id: initial
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: initialStakes(uint256)(uint256)
  args:
  - '89'
  is: '0'
  says: cycle 89 has no initial stake, which is the deposit phase
  for:
  - what
- id: phase
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 421
  - 430
  has: if (initialStakes[cycle] == 0) { return StatePhases.deposit;
  says: a cycle with no initial stake is in the deposit phase
  for:
  - what
- id: withdraw-phase
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 457
  - 460
  has: require(getPhase() == StatePhases.withdraw);
  says: both withdrawals run only in the withdraw phase
  for:
  - what
- id: holders
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: numHolders()(uint256)
  is: '0'
  says: no lender is listed at the block
  for:
  - what
- id: total
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: totalStakes()(uint256)
  is: '0'
  says: the stakes on the contract add up to 0
  for:
  - what
- id: casino
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: casino()(address)
  is: '0x764280456ae178591e037e36b01f69a52d9327a7'
  says: the casino whose authorized list decides who can send withdrawFor
  for:
  - notes
- id: owner
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: owner()(address)
  is: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  says: the owner at the block
  for:
  - what
- id: owner-auth
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorized(address)(bool)
  args:
  - '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: true
  says: the owner is an authorized casino wallet
  for:
  - what
- id: owner-code
  code: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: empty
  says: the owner is a plain key account
  for:
  - what
- id: restart
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 237
  - 288
  has: function useAsBankroll() public onlyAuthorized depositPhase {
  says: useAsBankroll, closeCycle and updateUserShares, each open to an authorized wallet, take a cycle from deposit
    to withdraw
  for:
  - what
- id: assign
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: batchAssignment(address[],uint256[])()
  args:
  - - '0x52f03591af575a6b38e9759ff570359890dbd6ec'
  - - 5
  from: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: 0x
  says: at the block the owner can still assign a stake to a lender
  for:
  - what
- id: bankroll-call
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: useAsBankroll()()
  from: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: 0x
  says: at the block the owner can still call useAsBankroll
  for:
  - notes
- id: no-1271
  bytecode: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: team
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 5
  - 9
  has: Allows EDG token holders to lend the Edgeless Casino tokens for the bankroll.
  says: the source says the contract lends tokens to the Edgeless Casino
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: an account with real code recovers only if its own code vouched in the transaction; a 7702 delegation still
    recovers
  for:
  - justification
  - what
- id: "pays"
  source: "0xf7a542a7f61d6479e8c63b8c43943df32262d71d"
  file: "BankrollLending.sol"
  line: 345
  has: "assert(token.transfer(to, safeSub(value, withdrawGasCost)));"
  says: "the gas cost is held back in the contract, not paid to the sender"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7a542a7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Edgeless''s bankroll-lending contract (test token T-EDG): the lender signs a withdrawal, only a wallet
    the casino authorises can send it, and withdraw does the same directly in the same phase: PQ-19, INFORMATIONAL,
    liveness, no-vouch. Dormant: a new cycle is in its deposit phase and the owner can run it on. The refuter agreed.
    Mine: ''can send'', since no signed withdrawal is shown. A second issue, the casino''s key whose signature lenders
    submit to deposit, is replaceable by its owner''s direct call and is listed on the task.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Edgeless's bankroll-lending contract (test token T-EDG): the lender signs a withdrawal, only a wallet the casino authorises can send it, and withdraw d"
  claims: "91650d406d29f8ae05f592c403eb9622e3195442fa6455986ddc90db6a4488dc"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. A casino wallet sends the call and earns nothing: the gas cost stays in the contract, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "47881b42eec923228c02b2357bd573ab469ed260fa7364cee47d07eee9df5bf8"
related: [bankrolllending-f7a542a7-rotate-signer-before-migrating]
---

## What happens

Lenders can stake T-EDG tokens for a casino. Only casino wallets can send withdrawals that lenders sign, and they are paid nothing for it, so a lender with real code cannot vouch there. Its own withdraw needs no signature. Both are dormant: no lender is listed in this phase.

## Evidence

- [withdrawFor](https://etherscan.io/address/0xf7a542a7f61d6479e8c63b8c43943df32262d71d#code) can be sent only by an authorized casino wallet and debits the address recovered from the signature.
- [withdraw](https://etherscan.io/address/0xf7a542a7f61d6479e8c63b8c43943df32262d71d#code) debits the caller with no signature; [a lender used it](https://etherscan.io/tx/0x5717cf5035727a0bae1162ff0adb595e55321d9ebac62af8b0b9fd3254bada0d).

## Reviewer notes

### Mechanism

withdrawFor (BankrollLending.sol 320-323) is onlyAuthorized (433-436) and takes the lender from ecrecover(keccak256(to, value, cycle), v, r, s). makeWithdrawal (332-346) debits that address and pays `to`. For a lender with real code the recovery gives address(0), whose stake is 0, so safeSub (45-48) asserts and the call reverts for any value above 0. An EIP-7702 delegation still recovers. Only a casino wallet can send withdrawFor. The gas cost it deducts stays in the contract, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The direct call: withdraw (307-309) runs the same makeWithdrawal for msg.sender, in the same phase, with the same gas-cost deduction and no signature. State: cycle 89 has no initial stake, which is the deposit phase (421-430), so both withdrawals revert at the block. No lender is listed and totalStakes is 0. Not closed: the owner is an authorized casino wallet with no code; it can assign stakes (194-208), and useAsBankroll, closeCycle and updateUserShares, all open to authorized wallets, lead back to the withdraw phase. The token is T-Edgeless (T-EDG). The contract holds 10 of them, owed to no listed lender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: withdraw needs no signature and runs in the same phase (307-309); the payout is a token transfer (345).
- Ruled out: an ERC-1271 path: neither selector is in the runtime code, and the recovered address is used directly (321-322).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover in the source (321), and the calls in the runtime code forward the remaining gas.
- Ruled out: a path closed for good or a retired copy: useAsBankroll and batchAssignment both pass at the block when the owner sends them.
- Ruled out: whose: the stakes are the lenders' deposits; the 10 T-EDG left at the block belong to no listed lender.
- Ruled out: whether withdrawFor was ever sent is not shown here; the card says only that casino wallets can send it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: a casino wallet sends the call and earns nothing: the gas cost stays in the contract, so it stays no-vouch.
