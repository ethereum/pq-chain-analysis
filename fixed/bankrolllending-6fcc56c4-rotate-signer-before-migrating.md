---
id: bankrolllending-6fcc56c4-rotate-signer-before-migrating
format: 2
title: Edgeless test casino must replace a deposit signer before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: A casino wallet with real code can no longer sign deposits; the casino's owner can authorize another
  wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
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
action: Before a casino wallet that signs deposits takes real code, authorize another wallet on the casino and sign
  deposits with it.
evidence_level: source
checks:
- id: test
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 1
  - 3
  has: Test & Staging servers.
  says: the first line of the source says the contract is for test and staging servers
  for:
  - what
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
- id: deposit
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 177
  - 182
  has: require(verifySignature(msg.sender, allowedMax, v, r, s));
  says: deposit needs a signature over the caller and its cap
  for:
  - evidence-1
  - what
- id: verify
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 409
  - 412
  has: return casino.authorized(signer);
  says: the recovered signer must be authorized on the casino
  for:
  - action
  - evidence-1
  - justification
  - what
- id: add-deposit
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 214
  - 228
  has: assert(token.transferFrom(to, address(this), value));
  says: a deposit within the cap moves the lender's tokens in and records the stake
  for:
  - evidence-1
  - what
  - whose
- id: dep-phase
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 436
  - 439
  has: require(getPhase() == StatePhases.deposit);
  says: deposit runs only in the deposit phase
  for:
  - what
- id: phase
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 418
  - 427
  has: '} else if (finalStakes[cycle] == 0) {'
  says: a cycle with an initial stake and no final stake is in the bankroll phase; with no initial stake, in the
    deposit phase
  for:
  - what
- id: close-src
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 254
  - 257
  has: finalStakes[cycle] = safeSub(value, safeMul(updateGasCost, numHolders)/100);
  says: closeCycle, open to an authorized wallet, sets the final stake
  for:
  - what
- id: next-src
  source: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  file: BankrollLending.sol
  lines:
  - 243
  - 247
  has: cycle = safeAdd(cycle, 1);
  says: startNextCycle, open to an authorized wallet, starts a new cycle once the final stake is set
  for:
  - what
- id: only-owner-c
  source: '0x764280456ae178591e037e36b01f69a52d9327a7'
  file: EdgelessCasino.sol
  lines:
  - 47
  - 50
  has: require(msg.sender == owner);
  says: onlyOwner on the casino is a plain caller check
  for:
  - evidence-2
- id: authorize
  source: '0x764280456ae178591e037e36b01f69a52d9327a7'
  file: EdgelessCasino.sol
  lines:
  - 126
  - 136
  has: function authorize(address addr) public onlyOwner { authorized[addr] = true; }
  says: the casino's owner adds and removes authorized wallets by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: receiver-src
  source: '0x764280456ae178591e037e36b01f69a52d9327a7'
  file: EdgelessCasino.sol
  lines:
  - 314
  - 318
  has: require(allowedReceiver[receiver]);
  says: the casino pays its bankroll only to allowed receivers
  for:
  - notes
- id: casino
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: casino()(address)
  is: '0x764280456ae178591e037e36b01f69a52d9327a7'
  says: the casino this contract asks
  for:
  - notes
- id: owner
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: owner()(address)
  is: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  says: the owner of this contract at the block
  for:
  - what
- id: owner-c
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: owner()(address)
  is: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  says: the casino's owner at the block, the same account
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: empty
  says: the owner is an account with no code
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
- id: zero-auth
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorized(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address(0), which an empty recovery gives, is not authorized
  for:
  - what
- id: auth-call
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorize(address)()
  args:
  - '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  from: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: 0x
  says: at the block the casino's owner can still authorize a wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth-other
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorize(address)()
  args:
  - '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  from: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  reverts: true
  says: another caller is refused
  for:
  - evidence-2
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
  says: 'cycle 576 has no final stake: the bankroll phase'
  for:
  - what
- id: initial-next
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: initialStakes(uint256)(uint256)
  args:
  - '577'
  is: '0'
  says: cycle 577 has no initial stake, so it would open in the deposit phase
  for:
  - what
- id: update-gas
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: updateGasCost()(uint256)
  is: '0'
  says: nothing is subtracted from the final stake when the cycle closes
  for:
  - what
- id: dep-reverts
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: deposit(uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '1'
  - '1'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  reverts: true
  says: a deposit call reverts at the block (with a placeholder signature; the phase reads show that any would)
  for:
  - what
- id: close-call
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: closeCycle(uint256)()
  args:
  - '1000'
  from: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: 0x
  says: at the block the owner can close the cycle
  for:
  - what
- id: held
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: tokenBalance()(uint256)
  is: '49995'
  says: the contract holds 49,995 T-EDG
  for:
  - notes
- id: holders
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: numHolders()(uint256)
  is: '9'
  says: nine lenders are listed at the block
  for:
  - notes
- id: lender-stake
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: stakes(address)(uint256)
  args:
  - '0x97ac972f784ca9949a6974f329a288b4e1b0184c'
  is: '3000'
  says: a listed lender has a stake of 3,000 T-EDG on record
  for:
  - whose
- id: receiver
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: allowedReceiver(address)(bool)
  args:
  - '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  is: true
  says: the casino still allows its bankroll to be paid to this contract
  for:
  - notes
- id: receiver-newer
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: allowedReceiver(address)(bool)
  args:
  - '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  is: true
  says: the casino allows the later deployment too
  for:
  - notes
- id: not-auth
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorized(address)(bool)
  args:
  - '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  is: false
  says: this contract is not itself an authorized casino wallet
  for:
  - notes
- id: not-auth-newer
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorized(address)(bool)
  args:
  - '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  is: false
  says: nor is the later deployment
  for:
  - notes
- id: cycle-before
  call: '0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a'
  fn: cycle()(uint256)
  is: '576'
  at: 7975300
  says: this contract was already at cycle 576 at block 7,975,300
  for:
  - notes
- id: newer-before
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: cycle()(uint256)
  is: '1'
  at: 7975300
  says: the later deployment was at its first cycle at block 7,975,300
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: an account with real code recovers only if its own code vouched in the transaction; a 7702 delegation still
    recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: s-6fcc56c4, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Edgeless''s test casino lending, older version: idle, not retired (the casino still allows its bankroll
    to be paid here). The casino''s owner replaces the signing wallet with authorize: covered. The refuter agreed.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Edgeless's test casino lending, older version: idle, not retired (the casino still allows its bankroll to be paid here). The casino's owner replaces th"
  claims: "e78e7b76ee6bdf651b0c4a0219e5907109287cdc0b17286e1f7e3c09f33860b9"
related: [bankrolllending-6fcc56c4-signed-shortcut-lost]
---

## What happens

Edgeless's test casino: lenders stake T-EDG test tokens up to a cap signed by a casino wallet. If that wallet takes real code, deposits it signs fail; the casino's owner can authorize another by a direct call. Deposits are closed at present, and the owner can reopen them.

## Evidence

- [deposit](https://etherscan.io/address/0x6fcc56c41bfdb62fd09bb208c0de9dcc40efeb1a#code) recovers the signer of the lender's cap and asks the casino whether it is authorized.
- [authorize](https://etherscan.io/address/0x764280456ae178591e037e36b01f69a52d9327a7#code) on the casino lets its owner add a wallet with a direct call and no signature.

## Reviewer notes

### Mechanism

deposit (177-182) runs only in the deposit phase and requires verifySignature(msg.sender, allowedMax, v, r, s). verifySignature (409-412) recovers the signer of keccak256(to, value, cycle) and returns casino.authorized(signer). For a signer with real code that has not vouched, the recovery gives address(0), which the casino does not authorize, so the deposit reverts. An EIP-7702 delegation still recovers. The lender sends deposit; the key is the casino's.

Replacement: authorize and deauthorize on the casino (its lines 126-136) are onlyOwner with a plain msg.sender check. The casino's owner has no code, and authorize passes for it at the block. No upgrade and no signature are needed, so this is covered: no unfixed.

State: cycle 576 has an initial stake and no final stake, the bankroll phase (418-427), so deposit reverts. Dormant, not closed: closeCycle passes at the block for the owner, an authorized wallet; it sets a final stake above 0 (updateGasCost is 0), startNextCycle (243-247) then only needs that, and cycle 577 has no initial stake, which is the deposit phase.

In use, not retired: the casino still lists this address as an allowed receiver of its bankroll, which is how stakes come back here. It lists the later deployment too, beside it, not in its place.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a retired copy: the casino names no current lending contract. Its allowedReceiver list, which withdrawBankroll requires (casino, 314-318), holds this address and the later 0xf7a542a7f61d6479e8c63b8c43943df32262d71d alike at the block. authorized is false for both, and neither needs it: deposit asks about the signer, not about the lending contract. This one still lists nine lenders and holds T-EDG. Its cycle has stood at 576 since the later one was in its first cycle, so it is idle.
- Ruled out: a path closed for good: the revert of deposit comes from the phase, which the owner can move on with closeCycle and startNextCycle.
- Ruled out: a third party who loses with no remedy: the lender submits the signature, but the casino's owner replaces the key by a plain direct call.
- Ruled out: a direct call for the same act: batchAssignment (191-205) lets an authorized wallet credit tokens the contract already holds, without a signature. It does not pull a lender's tokens or let the lender act, so it is not the same deposit.
- Ruled out: a failed recovery accepted as a match: the casino does not authorize address(0).
- Ruled out: the lender's own signature in withdrawFor (317-320): another issue, which has its own card.
- Ruled out: whether a signed deposit was ever sent, and which casino wallet signs: not shown here, so the card does not say it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
