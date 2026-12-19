---
id: cdexv1-317699f6-signed-shortcut-lost
format: 2
title: CDEXv1 makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker loses signed orders only by moving to real code, and can still post its orders on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  name: CDEXv1
  code: verified
  code_url: https://etherscan.io/address/0x317699f68d66ab45ce70fa1630ba62547c2b3c4f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1345c595e429326367d0d9e10e7cde46b64f3f55'
value:
  usd: 69
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Point makers whose accounts take real code to order(), which posts an order on chain; their signed orders
  stop counting.
evidence_level: source
checks:
- id: signed-order
  source: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  file: CDEXv1.sol
  line: 256
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade() accepts an order posted on chain or one whose ECDSA signature recovers to the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  file: CDEXv1.sol
  lines:
  - 246
  - 248
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker post an order on chain by a direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposits
  source: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  file: CDEXv1.sol
  line: 215
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH sent to deposit() is credited to the depositor
  for:
  - whose
- id: withdraw
  source: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  file: CDEXv1.sol
  lines:
  - 219
  - 222
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw() pays the caller its own balance and takes no signature
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  is: '38000000000000000'
  says: the contract holds 0.038 ETH
  for:
  - whose
- id: dep-1
  call: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xcf552ee5bea8bc217a4e6b165db703d0dae39c47'
  is: '24000000000000000'
  says: one depositor is credited 0.024 ETH
  for:
  - whose
- id: dep-2
  call: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x8976a09c2c2b0f82a0d4d9c67f9de09b9280677c'
  is: '5000000000000000'
  says: another depositor is credited 0.005 ETH
  for:
  - whose
- id: levels-call
  source: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  file: CDEXv1.sol
  line: 270
  has: AccountLevels(accountLevelsAddr).accountLevel(user);
  says: every trade calls accountLevel on accountLevelsAddr when it is non-zero
  for:
  - evidence-2
  - what
- id: levels-addr
  call: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  fn: accountLevelsAddr()(address)
  is: '0x1345c595e429326367d0d9e10e7cde46b64f3f55'
  says: accountLevelsAddr is set to 0x1345...3f55
  for:
  - evidence-2
  - what
- id: levels-empty
  code: '0x1345c595e429326367d0d9e10e7cde46b64f3f55'
  is: empty
  says: 0x1345...3f55 has no code
  for:
  - evidence-2
  - what
- id: extcodesize
  bytecode: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  has: 803b151561173757fe5b60325a03f1
  says: before the accountLevel call the code checks EXTCODESIZE of the target and hits INVALID when it is zero
  for:
  - evidence-2
  - what
- id: set-levels
  source: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  file: CDEXv1.sol
  lines:
  - 186
  - 189
  has: accountLevelsAddr = accountLevelsAddr_;
  says: changeAccountLevelsAddr lets the admin set another accountLevelsAddr
  for:
  - what
- id: admin
  call: '0x317699f68d66ab45ce70fa1630ba62547c2b3c4f'
  fn: admin()(address)
  is: '0x1345c595e429326367d0d9e10e7cde46b64f3f55'
  says: the admin is 0x1345...3f55
  for:
  - what
- id: admin-live
  nonce: '0x1345c595e429326367d0d9e10e7cde46b64f3f55'
  is: 7
  says: the admin account has sent 7 transactions, so its key has been used
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-317699f6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CDEXv1, an EtherDelta-style exchange: trade() fills an order its maker stored on chain with order()
    or signed with ECDSA (no ERC-1271), so a maker whose account takes real code loses only the signed route. A
    migration notice: INFORMATIONAL PQ-19 (was LOW). The card states trading is stopped at the block (accountLevelsAddr
    has no code, so every trade reverts) and that the admin, a used EOA, can restart it with changeAccountLevelsAddr.
    Fix: makers use order(). No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() (CDEXv1.sol:256) takes orders[user][hash] or ecrecover==user, order() (246-248) posts directly; dead levels address is admin-settable (186-189); all checks ok"
  claims: "53c1751ed14d49ccd36d46a57ff4f0c89174b1dcbe3f21f68f07c40b073b7532"
related: []
---

## What happens

CDEXv1 fills an order that its maker posted on chain or signed with ECDSA. A maker whose account takes real code loses the signed way and can still post on chain; an EIP-7702 delegation keeps working. Trades fail at the block: the fee-level address has no code. The admin can change it.

## Evidence

- [trade()](https://etherscan.io/address/0x317699f68d66ab45ce70fa1630ba62547c2b3c4f#code) takes an order if orders[user][hash] is set or ecrecover equals the maker; order() sets that flag.
- Each [trade](https://etherscan.io/address/0x317699f68d66ab45ce70fa1630ba62547c2b3c4f#code) calls accountLevel on accountLevelsAddr, an address without code, and the code stops when the target has none.

## Reviewer notes

### Mechanism

trade() (lines 252-263) hashes the order with sha256(this, ...) and accepts it if orders[user][hash] is set or ecrecover(sha3(prefix, hash), v, r, s) == user, before expiry and within amountGet; tradeBalances (lines 265-279) then moves balances in the internal tokens ledger. order() (lines 246-250) lets a maker set orders[msg.sender][hash] by a direct call. cancelOrder (lines 306-311) uses the same either-or test with msg.sender. No ERC-1271 path. Under EIP-8151 ecrecover returns nothing for a maker whose account has real code, so only its signed orders stop counting. tradeBalances calls AccountLevels(accountLevelsAddr).accountLevel(user) whenever accountLevelsAddr is non-zero (lines 269-270); the compiled code checks EXTCODESIZE of the target and hits INVALID when it is zero. At the block accountLevelsAddr is 0x1345...3f55, an account without code, so every trade reverts, on-chain and signed orders alike. The admin, the same account (nonce 7), can set another address with changeAccountLevelsAddr (lines 186-189), which would restart trading. withdraw (lines 219-224) and withdrawToken pay the caller its own balance without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for makers with code: trade, availableVolume and cancelOrder have none (lines 252-311).
- Ruled out: a path closed for good: trading is stopped only because accountLevelsAddr has no code, and the admin, an account without code that has sent transactions, can replace it with changeAccountLevelsAddr.
- Ruled out: a signature checked later on chain after another party acted on it: the order signature is checked in the same trade call that fills it.
- Ruled out: something failing with nobody migrating: the recovery is a plain ecrecover, and the dossier lists no replay for this code; the one fixed gas amount seen near a call (GAS minus 50) is for the accountLevel call, not the precompile.
- Ruled out: other copies: the dossier lists none; this address is the only one of its code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
