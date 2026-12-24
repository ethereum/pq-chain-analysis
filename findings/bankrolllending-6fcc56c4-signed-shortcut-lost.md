---
id: bankrolllending-6fcc56c4-signed-shortcut-lost
format: 2
title: Edgeless test lenders with real code lose signed withdrawals, not direct ones
status: confirmed
severity: INFORMATIONAL
justification: Casino wallets send signed withdrawals and earn nothing, so a lender with real code cannot vouch; direct withdraw stays.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  name: BankrollLending
  project: edgeless
  code: verified
  code_url: https://etherscan.io/address/0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a#code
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
action: Before lenders' accounts take real code, tell them only their own withdraw will work, once reopened and
  as far as the tokens held allow.
evidence_level: source
checks:
- id: for-fn
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 317
  - 320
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
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 430
  - 433
  has: require(casino.authorized(msg.sender));
  says: onlyAuthorized refuses a sender the casino does not list as authorized
  for:
  - evidence-1
  - justification
  - what
- id: debit
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 329
  - 340
  has: uint newStake = safeSub(stakes[from], value);
  says: a withdrawal is subtracted from the stake of the recovered address or of the caller
  for:
  - evidence-1
  - evidence-2
  - what
  - whose
- id: pay
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 341
  - 342
  has: assert(token.transfer(to, safeSub(value, withdrawGasCost)));
  says: both withdrawals pay `to` through the same internal function; the sender receives nothing
  for:
  - what
  - justification
  - notes
- id: safesub
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 42
  - 45
  has: assert(b <= a);
  says: a debit above the stake reverts
  for:
  - what
- id: zero-stake
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: stakes(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: address(0), which an empty recovery gives, has no stake to debit
  for:
  - what
- id: direct
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 304
  - 306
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
  tx: '0xed529d3a3bcc38bde4f8482b6c1620895d0ff24c209c46d483ead12f46b94d94'
  to: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  ok: true
  says: a lender's own withdraw call, for 5,000 T-EDG, succeeded in block 7,958,327
  for:
  - evidence-2
- id: stakes-map
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 79
  - 80
  has: mapping(address => uint) public stakes;
  says: the contract keeps a stake per user
  for:
  - what
  - whose
- id: add-deposit
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 218
  - 226
  has: assert(token.transferFrom(to, address(this), value));
  says: a user's deposit moves the user's tokens in and records the stake
  for:
  - what
  - whose
- id: token
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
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
- id: decimals
  call: '0x801f67ec764459f9ec3cb9d6b998547f2de6ed3f'
  fn: decimals()(uint8)
  is: '0'
  says: T-EDG has 0 decimals
  for:
  - notes
- id: held
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: tokenBalance()(uint256)
  is: '49995'
  says: the contract holds 49,995 T-EDG
  for:
  - action
- id: cycle
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: cycle()(uint256)
  is: '576'
  says: the current cycle is 576
  for:
  - what
- id: initial
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: initialStakes(uint256)(uint256)
  args:
  - '576'
  is: '1000'
  says: cycle 576 has an initial stake, so it is past the deposit phase
  for:
  - what
- id: final
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: finalStakes(uint256)(uint256)
  args:
  - '576'
  is: '0'
  says: cycle 576 has no final stake, which is the bankroll phase
  for:
  - what
- id: phase
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 418
  - 427
  has: '} else if (finalStakes[cycle] == 0) { return StatePhases.bankroll;'
  says: a cycle with an initial stake and no final stake is in the bankroll phase
  for:
  - what
- id: withdraw-phase
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 454
  - 457
  has: require(getPhase() == StatePhases.withdraw);
  says: both withdrawals run only in the withdraw phase
  for:
  - what
- id: holders
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: numHolders()(uint256)
  is: '9'
  says: nine lenders are listed at the block
  for:
  - notes
- id: lender
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: stakeholders(uint256)(address)
  args:
  - '8'
  is: '0x97ac972f784ca9949a6974f329a288b4e1b0184c'
  says: the last listed lender
  for:
  - notes
- id: lender-stake
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: stakes(address)(uint256)
  args:
  - '0x97ac972f784ca9949a6974f329a288b4e1b0184c'
  is: '3000'
  says: that lender has a stake of 3,000 T-EDG on record
  for:
  - whose
- id: closed-now
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: withdraw(address,uint256,uint256)()
  args:
  - '0x97ac972f784ca9949a6974f329a288b4e1b0184c'
  - '500'
  - '8'
  from: '0x97ac972f784ca9949a6974f329a288b4e1b0184c'
  reverts: true
  says: a listed lender's withdraw, below its stake, reverts at the block
  for:
  - action
  - what
- id: casino
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: casino()(address)
  is: '0x764280456ae178591e037e36b01f69a52d9327a7'
  says: the casino whose authorized list decides who can send withdrawFor
  for:
  - notes
- id: owner
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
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
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 254
  - 285
  has: totalStakes = finalStakes[cycle]; //enable withdrawals after this method call was processed
  says: closeCycle sets the final stake and updateUserShares then unlocks withdrawals; both are open to an authorized
    wallet
  for:
  - what
- id: close-call
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: closeCycle(uint256)()
  args:
  - '1000'
  from: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: 0x
  says: at the block the owner can still close the cycle
  for:
  - what
- id: newer-casino
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: casino()(address)
  is: '0x764280456ae178591e037e36b01f69a52d9327a7'
  says: the later deployment asks the same casino
  for:
  - notes
- id: newer-token
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: token()(address)
  is: '0x801f67ec764459f9ec3cb9d6b998547f2de6ed3f'
  says: the later deployment uses the same token
  for:
  - notes
- id: newer-owner
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: owner()(address)
  is: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  says: the later deployment has the same owner
  for:
  - notes
- id: no-1271
  bytecode: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: team
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 1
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
- id: r-test
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 1
  - 3
  has: Test & Staging servers.
  says: the first line of the source says the contract is for test and staging servers
  for:
  - what
- id: r-unlock
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 292
  - 295
  has: totalStakes = value;
  says: the owner can also release withdrawals by setting totalStakes directly
  for:
  - what
- id: r-phase
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 418
  - 427
  has: '} else if (totalStakes == 0) { return StatePhases.update;'
  says: after a cycle is closed, any totalStakes above zero opens the withdraw phase
  for:
  - what
- id: r-total
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: totalStakes()(uint256)
  says: no stake is released for withdrawal at the block
  is: '0'
  for:
  - what
- id: r-big-stake
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: stakes(address)(uint256)
  says: one lender's recorded stake is 4,266,676 T-EDG, above everything held
  args:
  - '0x48c6897e02cbde2d7ecf318dff620e9e430a657e'
  is: '4266676'
  for:
  - action
- id: r-lender-auth
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorized(address)(bool)
  says: the lender with the largest recorded stake is not an authorized sender
  args:
  - '0x48c6897e02cbde2d7ecf318dff620e9e430a657e'
  is: false
  for:
  - notes
- id: gas-cost
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: withdrawGasCost()(uint8)
  is: 0
  says: withdrawGasCost is 0 at the block, so the casino wallet that sends earns nothing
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
- who: r-6fcc56c4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 and title: the source says ''Test & Staging servers'' and the token is T-Edgeless; the
    card must say this is a test deployment. Title: Edgeless test lenders with real code lose signed withdrawals,
    not direct ones; what-4: updating the shares is not the only way to reopen; unlockWithdrawals after closeCycle
    does it too. Whole text: Edgeless''s test casino: lenders stake T-EDG test tokens. Only casino wallets can send
    withdrawals that lenders sign, so a lender with real code cannot vouch and t (the card was edited after this
    answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The older Edgeless bankroll contract, for test servers by its own source: the lender signs a withdrawal,
    only a casino wallet sends it, and withdraw does the same directly: PQ-19, INFORMATIONAL, liveness, no-vouch.
    Dormant: the casino can close the stuck cycle and release stakes. Not retired: nothing trusts another version
    in its place. Mine after the refuter''s objections: the title and first sentence say it is a test, ''only casino
    wallets can send'', the right condition for reopening, and that the stakes on record far exceed the tokens held.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. The older Edgeless bankroll contract, for test servers by its own source: the lender signs a withdrawal, only a casino wallet sends it, and withdraw do"
  claims: "6a7875111617e4811112f0e51990fcf9808d8ed4c9618b43017be44ac01ca1e3"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Casino wallets send signed withdrawals and earn nothing, so a lender with real code cannot vouch; direct withdraw stays.; checks re-ran on the node at the block"
  claims: "d27296259a5b992e78dee7a650e859b64b470950e890b2129ba404b5ee17ae8c"
related: [bankrolllending-6fcc56c4-rotate-signer-before-migrating]
---

## What happens

Edgeless's test casino: lenders stake T-EDG test tokens. Only casino wallets send withdrawals that lenders sign and earn nothing (withdrawGasCost is 0). A lender with real code cannot vouch, so they fail. Its own withdraw needs no signature. Both are dormant until the casino releases stakes.

## Evidence

- [withdrawFor](https://etherscan.io/address/0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a#code) can be sent only by an authorized casino wallet and debits the address recovered from the signature.
- [withdraw](https://etherscan.io/address/0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a#code) debits the caller with no signature; [a lender used it](https://etherscan.io/tx/0xed529d3a3bcc38bde4f8482b6c1620895d0ff24c209c46d483ead12f46b94d94).

## Reviewer notes

### Mechanism

withdrawFor (BankrollLending.sol 317-320) is onlyAuthorized (430-433) and takes the lender from ecrecover(keccak256(to, value, cycle), v, r, s). makeWithdrawal (329-343) debits that address and pays `to`. For a lender with real code the recovery gives address(0), whose stake is 0, so safeSub (42-45) asserts and the call reverts for any value above 0. An EIP-7702 delegation still recovers. The lender does not send this call and cannot make the casino wallet run its code first: no-vouch. A lender that is itself an authorized casino wallet can send it and vouch.

The direct call: withdraw (304-306) runs the same makeWithdrawal for msg.sender, in the same phase, with no signature.

State: cycle 576 has an initial stake of 1,000 and no final stake, which is the bankroll phase (418-427), so both withdrawals revert at the block. Nine addresses are listed as lenders. Not closed: the owner is an authorized casino wallet with no code; closeCycle passes for it at the block, and updateUserShares, open to the same wallets, then sets totalStakes, which is the withdraw phase (254-285).

The token is T-Edgeless (T-EDG), unpriced. The contract holds 49,995 (0 decimals); stakes on record are far larger (one lender alone has 4,266,676), so not every stake can be paid. The casino wallet sends the call and earns nothing: withdrawGasCost is 0 at the block (check gas-cost) and the transfer pays `to` (check pay); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: covered by the vouch: only an authorized casino wallet can send withdrawFor (317, 430-433), not the lender who loses it.
- Ruled out: funds locked: withdraw needs no signature and runs in the same phase (304-306); the payout is a token transfer (342).
- Ruled out: an ERC-1271 path: neither selector is in the runtime code, and the recovered address is used directly (318-319).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover in the source (318).
- Ruled out: a path closed for good: closeCycle passes at the block when the owner sends it, and updateUserShares follows.
- Ruled out: a retired copy: a later deployment, 0xf7a542a7f61d6479e8c63b8c43943df32262d71d, has the same casino, token and owner. Nothing read names it as the replacement: this contract stores no successor, still lists lenders with stakes, still holds T-EDG, and its cycle can go on.
- Ruled out: past use of withdrawFor is not shown here; the card says only that casino wallets can send it.
- Sender ruling: the casino wallet that sends withdrawFor earns nothing (checks gas-cost, pay); the lender does not send it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the casino wallet sends and earns nothing; stays no-vouch.
