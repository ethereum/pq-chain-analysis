---
id: bankrolllending-f7a542a7-rotate-signer-before-migrating
format: 2
title: Edgeless's test casino must replace a deposit signer before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed deposits stop if the signer takes real code; the casino's owner can authorize another key
  directly.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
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
action: Before a signing wallet's account takes real code, authorize another key on the casino and sign deposits
  with it.
evidence_level: source
checks:
- id: deposit
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 180
  - 185
  has: require(verifySignature(msg.sender, allowedMax, v, r, s));
  says: deposit is open to any caller and reverts unless the casino signed for that caller
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 412
  - 415
  has: "address signer = ecrecover(keccak256(to, value, cycle), v, r, s);\n    return casino.authorized(signer);"
  says: the recovered address must be on the casino's authorized list
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: pull
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 221
  - 229
  has: assert(token.transferFrom(to, address(this), value));
  says: a deposit moves the lender's tokens in and records the lender's stake
  for:
  - what
  - whose
- id: stakes
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 307
  - 309
  has: makeWithdrawal(msg.sender, to, value, index);
  says: a lender takes back its own stake with withdraw, without a signature
  for:
  - whose
- id: phase
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 421
  - 430
  has: "if (initialStakes[cycle] == 0) {\n      return StatePhases.deposit;"
  says: a cycle with no initial stake is in the deposit phase
  for:
  - what
- id: deposit-phase
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 439
  - 442
  has: require(getPhase() == StatePhases.deposit);
  says: deposit runs only in the deposit phase
  for:
  - what
- id: set-casino
  source: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  file: BankrollLending.sol
  lines:
  - 120
  - 122
  has: function setCasinoAddress(address casinoAddr) public onlyOwner {
  says: the owner can point the contract at another casino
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
- id: authorize
  source: '0x764280456ae178591e037e36b01f69a52d9327a7'
  file: EdgelessCasino.sol
  lines:
  - 126
  - 136
  has: function authorize(address addr) public onlyOwner {
  says: authorize puts an address on the casino's authorized list; only the caller is checked
  for:
  - action
  - evidence-3
  - justification
  - what
- id: only-owner
  source: '0x764280456ae178591e037e36b01f69a52d9327a7'
  file: EdgelessCasino.sol
  lines:
  - 47
  - 50
  has: require(msg.sender == owner);
  says: onlyOwner is a plain check of the caller
  for:
  - action
  - evidence-3
  - justification
  - what
- id: casino
  call: '0xf7a542a7f61d6479e8c63b8c43943df32262d71d'
  fn: casino()(address)
  is: '0x764280456ae178591e037e36b01f69a52d9327a7'
  says: the casino whose authorized list decides which signatures count
  for:
  - evidence-2
- id: casino-owner
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: owner()(address)
  is: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  says: the casino's owner at the block
  for:
  - what
- id: owner-auth
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorized(address)(bool)
  is: true
  args:
  - '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  says: the owner is an authorized casino wallet
  for:
  - notes
- id: zero-auth
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorized(address)(bool)
  is: false
  args:
  - '0x0000000000000000000000000000000000000000'
  says: address(0), which an empty recovery gives, is not authorized
  for:
  - what
- id: owner-can
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorize(address)()
  is: 0x
  args:
  - '0x52f03591af575a6b38e9759ff570359890dbd6ec'
  from: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  says: at the block the casino's owner can call authorize
  for:
  - action
  - evidence-3
  - what
- id: others-cannot
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorize(address)()
  args:
  - '0x52f03591af575a6b38e9759ff570359890dbd6ec'
  reverts: true
  from: '0x52f03591af575a6b38e9759ff570359890dbd6ec'
  says: authorize refuses another caller
  for:
  - notes
- id: owner-code
  code: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: empty
  says: the casino's owner is a plain key account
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
  is: '0'
  args:
  - '89'
  says: cycle 89 has no initial stake
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: an account with real code recovers only if its own code vouched in the transaction; a 7702 delegation still
    recovers
  for:
  - justification
  - what
- id: test-casino
  source: '0x764280456ae178591e037e36b01f69a52d9327a7'
  file: EdgelessCasino.sol
  lines:
  - 1
  - 3
  has: The test edgeless casino contract v2
  says: the verified source of the casino this contract trusts calls it the test casino
  for:
  - what
- id: test-token
  call: '0x801f67ec764459f9ec3cb9d6b998547f2de6ed3f'
  fn: name()(string)
  is: T-Edgeless
  says: the staked token is T-Edgeless, not Edgeless
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7a542a7, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card must say this is a test deployment: the casino''s verified source says ''The
    test edgeless casino contract v2'' and the token is T-Edgeless. Say: Edgeless''s test casino: lenders stake
    T-EDG test tokens with a signature from a wallet the casino authorizes.; title: name it a test casino, and do
    not say Edgeless ''must authorize a new key'': the owner''s key is already authorized. Say: Edgeless''s test
    casino must replace a deposit signer before it takes real code. (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Edgeless''s test casino lending: deposits need a signature of a key the casino authorizes; its owner
    replaces it with authorize, so covered. The refuter''s point that this is a test deployment is taken.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Edgeless's test casino lending: deposits need a signature of a key the casino authorizes; its owner replaces it with authorize, so covered. The refuter"
  claims: "cac129160f25bc1dccd209693cd8a1a44cedff5ed4c33efaf94472239ec6b2f2"
related: [bankrolllending-f7a542a7-signed-shortcut-lost]
---

## What happens

On Edgeless's test casino, lenders can deposit T-EDG test tokens with a signature from a wallet the casino authorizes. If that wallet takes real code, its signatures fail and those deposits revert. The casino's owner can authorize another key directly. Deposits are open at this date.

## Evidence

- [deposit](https://etherscan.io/address/0xf7a542a7f61d6479e8c63b8c43943df32262d71d#code) requires a signature over the sender, the allowed maximum and the cycle.
- [verifySignature](https://etherscan.io/address/0xf7a542a7f61d6479e8c63b8c43943df32262d71d#code) recovers the signer and asks the casino whether it is authorized.
- [authorize](https://etherscan.io/address/0x764280456ae178591e037e36b01f69a52d9327a7#code) on the casino adds a key when its owner calls it, with no signature.

## Reviewer notes

### Mechanism

deposit (BankrollLending.sol 180-185) has no sender list: the lender calls it. verifySignature (412-415) takes the signer from ecrecover(keccak256(to, value, cycle), v, r, s), where to is the caller and value the allowed maximum, and returns casino.authorized(signer). For a signer with real code the recovery gives address(0), which the casino does not authorize, so the require at line 181 reverts. An EIP-7702 delegation still recovers.

Replacing the key: authorize and deauthorize on the casino are onlyOwner, a plain caller check. The casino's owner is the same account as this contract's owner; it has no code at the block and an authorize call from it passes, while one from another account reverts. The owner can also point this contract at another casino (120-122). So the key is replaced by a direct call, before or after the signer moves, and the amended text covers the card.

State: cycle 89 has no initial stake, which is the deposit phase (421-430, 439-442), so the signed path is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unfixed, third-party: lenders send the signature and cannot make the signer vouch, but the casino's owner replaces the key with a direct call behind a plain caller check.
- Ruled out: a key fixed in the code or replaced by signatures: authorize takes an address and checks only the caller.
- Ruled out: a closed or dormant path: the current cycle is in its deposit phase.
- Ruled out: an empty recovery that passes: the casino does not authorize address(0) at the block.
- Ruled out: an ERC-1271 path: the recovered address goes straight to the casino's list (413-414).
- Ruled out: batchAssignment as a replacement: an authorized wallet uses it to assign tokens the contract already holds (187-208), so it does not pull a lender's own tokens as deposit does.
- Ruled out: funds locked: this check guards deposits; withdraw takes no signature (307-309). The lender's own signature in withdrawFor is a separate issue with its own card.
- Ruled out: which authorized wallet signs deposits in practice is not shown here: the owner is authorized, and other wallets may be.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
