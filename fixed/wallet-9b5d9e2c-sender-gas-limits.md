---
id: wallet-9b5d9e2c-sender-gas-limits
format: 2
title: Wallet withdrawals sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real withdrawal had 703 gas spare, below the 3,100 EIP-8151 adds; the sender sets the limit and
  can raise it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b5d9e2c2e1e96986603be922bc44304d6aca898'
  name: Wallet
  code: verified
  code_url: https://etherscan.io/address/0x9b5d9e2c2e1e96986603be922bc44304d6aca898#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3293087c440b8663fbe04190de132f71dfd8d29'
value:
  usd: 10131
  whose: users
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Re-estimate withdraw gas limits under EIP-8151 wherever withdraw transactions are built, before it activates.
evidence_level: executed
checks:
- id: tx
  tx: '0xbc878ba2a0fa7b9d90ef280e7f920ff3887a45fea55c9526dd01cca4e72afa28'
  to: '0x9b5d9e2c2e1e96986603be922bc44304d6aca898'
  ok: true
  says: a direct withdraw with gas limit 156,009; it succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rp-today
  replay: '0xbc878ba2a0fa7b9d90ef280e7f920ff3887a45fea55c9526dd01cca4e72afa28'
  run: today
  ok: true
  says: it passes as sent on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: rp-8151
  replay: '0xbc878ba2a0fa7b9d90ef280e7f920ff3887a45fea55c9526dd01cca4e72afa28'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it fails at its sender's gas limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0x562992bd6aea2fb68871369faf4f300a6d5f51b3'
  is: empty
  says: the sender is a plain account that sets its own gas limit
  for:
  - action
  - justification
- id: sendnonce
  nonce: '0x562992bd6aea2fb68871369faf4f300a6d5f51b3'
  is: 12
  says: the sender has nonce 12 at the block
  for:
  - notes
- id: wd
  source: '0x9b5d9e2c2e1e96986603be922bc44304d6aca898'
  file: contracts/Wallet.sol
  line: 209
  has: function withdraw(
  says: withdraw, the function the transaction called
  for:
  - action
  - what
- id: rec
  source: '0x9b5d9e2c2e1e96986603be922bc44304d6aca898'
  file: contracts/Wallet.sol
  line: 222
  has: require(ecrecover(ethhash, v, r, s) == admin, "no auth withdraw");
  says: a withdrawal needs the admin's signature, recovered with ecrecover
  for:
  - evidence-2
  - what
- id: allgas
  bytecode: '0x9b5d9e2c2e1e96986603be922bc44304d6aca898'
  has: 9060019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x9b5d9e2c2e1e96986603be922bc44304d6aca898'
  fn: admin()(address)
  is: '0xb3293087c440b8663fbe04190de132f71dfd8d29'
  says: the admin key is 0xb3293087...8d29
  for:
  - evidence-2
  - what
- id: admincode
  code: '0xb3293087c440b8663fbe04190de132f71dfd8d29'
  is: empty
  says: the admin's account has no code
  for:
  - what
- id: adminnonce
  nonce: '0xb3293087c440b8663fbe04190de132f71dfd8d29'
  is: 0
  says: the admin key has nonce 0
  for:
  - what
- id: paused
  call: '0x9b5d9e2c2e1e96986603be922bc44304d6aca898'
  fn: paused()(bool)
  is: false
  says: the wallet is not paused at the block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - justification
  - what
- id: dep715
  call: '0x9b5d9e2c2e1e96986603be922bc44304d6aca898'
  data: '0x27971f6400000000000000000000000000000000000000000000000000000000000002cb'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002cb000000000000000000000000562992bd6aea2fb68871369faf4f300a6d5f51b3000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000002faf08000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000001935d7e000000000000000000000000000000000000000000000000000000006afc50bf000000000000000000000000000000000000000000000000000000000000000f6465706f7369742d313130343432360000000000000000000000000000000000'
  says: 'getInlog(715): 50 USDT deposited by 0x5629…51b3, the failing transaction''s sender, at block 26,434,942'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9b5d9e2c, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''A real withdrawal left 703 gas of its limit'' is false: the receipt shows 150,334 of
    156,009 used (5,675 unused, after refunds). Write: ''A real withdrawal''s gas limit was only 703 above the least
    that lets it pass; under EIP-8151 recovering the untouched admin costs up to 3,100 more, and its replay fails.''
    (703 = 156,009 − 155,306, eth_call bisect at block 26,435,108: 155,306 passes, 155,305 reverts with ''SafeERC20:
    low-level call failed''.); evidence-1: say ''passes with no less than 155, (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Wallet: a withdrawal signed by the admin key 0xb329...8d29 (no code, cold: +3,100) recovers by ecrecover
    with no fixed gas; withdrawal 0xbc878ba2 (limit 156,009; smallest passing 155,306 by author''s and refuter''s
    bisects; 703 spare) fails in the EIP-8151 replay. Not paused; the sender, also the recipient, sets the limit.
    LOW PQ-18, liveness, users (recorded deposits, e.g. the sender''s own), candidate (no more-gas run). Refuter
    objected to two wordings and whose; the reader fixed them (whose users rather than mixed: the owner sweep shows
    control, not ownership) and resubmitted ACCEPTED.'
related: []
---

## What happens

Wallet pays out a withdrawal signed by its admin key, recovering the signature with ecrecover and no fixed gas amount. A real withdrawal's limit was only 703 above the least that passes; under EIP-8151 recovering the untouched admin costs up to 3,100 more, and its replay fails.

## Evidence

- [A real withdrawal](https://etherscan.io/tx/0xbc878ba2a0fa7b9d90ef280e7f920ff3887a45fea55c9526dd01cca4e72afa28) passes with no less than 155,306 of its 156,009 gas limit and fails when replayed under EIP-8151.
- [Wallet](https://etherscan.io/address/0x9b5d9e2c2e1e96986603be922bc44304d6aca898#code) checks the admin's signature with ecrecover; no gas amount is fixed in code.

## Reviewer notes

### Mechanism

withdraw (Wallet.sol lines 209-245) builds the hash of id, token, recipient, amount and expiration, recovers it with the ecrecover builtin and requires the admin (line 222), then marks the id spent and pays the recipient. The recovery compiles to a STATICCALL to address 1 with GAS. Replay 0xbc878ba2a0fa7b9d90ef280e7f920ff3887a45fea55c9526dd01cca4e72afa28 (block 26,435,109) is a direct withdraw of 54,538,210 USDT units by its own recipient 0x562992bd6aea2fb68871369faf4f300a6d5f51b3 (no code, nonce 12), limit 156,009, 150,334 used (after refunds), empty access list. The admin 0xb3293087c440b8663fbe04190de132f71dfd8d29 has no code and nonce 0 and is not otherwise touched, so EIP-8151 charges the cold 3,100 surcharge. Smallest passing limit by eth_call bisect at block 26,435,108 (not re-runnable): 155,306, so 703 spare. The study's eip8151 run reverts at 155,860 used. No eip8151_more_gas run is in the dossier, so that more gas fixes it rests on the code fixing no gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery's STATICCALL forwards all but 1/64 of the remaining gas, so this is not a fixed-gas card.
- Ruled out: the eip8151_signer_delegated run reverts at the same 155,860 gas as the eip8151 run, so it is the gas limit, not the signer; the admin key notice is the separate card wallet-9b5d9e2c-rotate-signer-before-migrating.
- Ruled out: other signed steps in the tight transaction: it is sent to Wallet itself, and its only log comes from USDT 0xdac17f958d2ee523a2206206994597c13d831ec7.

### Questions

- No eip8151_more_gas run of 0xbc878ba2a0fa7b9d90ef280e7f920ff3887a45fea55c9526dd01cca4e72afa28 is in the dossier; if the study has one, please add it so that more gas fixing it rests on a run, not on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
