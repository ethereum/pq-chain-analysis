---
id: contract-aca8c892-signed-shortcut-lost
format: 2
title: eBED holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  project: enso
  code: bytecode
  code_url: https://etherscan.io/address/0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243#code
  proxy_of: '0xbe90d1bae4a0cff0f90bb0567bacf7106687cc78'
  copies: 1
  upgradeable: 'yes'
  admin: '0x223be12a735de582e2001307be250cbda57b361a'
value:
  usd: 19805
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell eBED holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000be90d1bae4a0cff0f90bb0567bacf7106687cc78'
  says: the address is an EIP-1967 proxy of the strategy code at 0xbe90d1ba
  for:
  - evidence-1
  - what
- id: name
  call: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  fn: name()(string)
  args: []
  is: Enso Bankless BED Index
  says: the chain names this strategy token Enso Bankless BED Index
  for:
  - project
  - what
- id: symbol
  call: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  fn: symbol()(string)
  args: []
  is: eBED
  says: the token's symbol is eBED
  for:
  - action
  - what
- id: supply
  call: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  fn: totalSupply()(uint256)
  args: []
  is: '253220070244167680048'
  says: the token's supply is 253.22 shares
  for:
  - what
  - whose
- id: dpi
  call: '0x1494ca1f11d487c2bbe4543e90080aeba4ba3c2b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  is: '50342404040843916859'
  says: the strategy holds 50.34 DPI
  for:
  - what
- id: dpi-sym
  call: '0x1494ca1f11d487c2bbe4543e90080aeba4ba3c2b'
  fn: symbol()(string)
  args: []
  is: DPI
  says: the token at 0x1494ca1f is DPI
  for:
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  is: '21914173'
  says: the strategy holds 0.21914173 WBTC
  for:
  - what
- id: wbtc-sym
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: symbol()(string)
  args: []
  is: WBTC
  says: the token at 0x2260fac5 is WBTC
  for:
  - what
- id: typehash
  bytecode: '0xbe90d1bae4a0cff0f90bb0567bacf7106687cc78'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the strategy code holds the standard EIP-2612 Permit typehash
  for:
  - what
- id: no-1271
  bytecode: '0xbe90d1bae4a0cff0f90bb0567bacf7106687cc78'
  has: 1626ba7e
  absent: true
  says: the strategy code has no ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xbe90d1bae4a0cff0f90bb0567bacf7106687cc78'
  has: 20c13b0b
  absent: true
  says: the strategy code has no legacy isValidSignature selector
  for:
  - what
- id: permit-ok
  call: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c18ca83873111dd9eadbcef9d072bc8189531acdb3349d35fd0d677416bac1c6f3f64771e74c1f88aaf35901a6202a52fd8f0129f84f1c30cfe9efe4b5f6de862'
  from: '0x0000000000000000000000000000000000005678'
  is: 0x
  says: a permit signed by the named owner's ECDSA key succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-safe
  call: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  data: '0xd505accf000000000000000000000000ee0e85c384f7370ff3eb551e92a71a4afc1b259f0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c18ca83873111dd9eadbcef9d072bc8189531acdb3349d35fd0d677416bac1c6f3f64771e74c1f88aaf35901a6202a52fd8f0129f84f1c30cfe9efe4b5f6de862'
  from: '0x0000000000000000000000000000000000005678'
  reverts_with: Invalid signature
  says: the same signature naming the Safe, which has code, is refused
  for:
  - evidence-1
  - justification
  - what
- id: approve-plain
  call: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x0000000000000000000000000000000000005678'
  is: 'true'
  says: approve works from a plain address with no signature
  for:
  - action
  - justification
  - what
- id: manager
  call: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  fn: manager()(address)
  args: []
  is: '0xee0e85c384f7370ff3eb551e92a71a4afc1b259f'
  says: the strategy's manager is the Safe 0xee0e85c3
  for:
  - evidence-1
  - whose
- id: fee-slot
  storage: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  slot: '0xc'
  is: '0x000000000000000000000000ee0e85c384f7370ff3eb551e92a71a4afc1b259f'
  says: the strategy's fee recipient slot also holds the Safe 0xee0e85c3
  for:
  - whose
- id: safe-balance
  call: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee0e85c384f7370ff3eb551e92a71a4afc1b259f'
  is: '6376085922736953016'
  says: the Safe holds 6.38 of the 253.22 shares
  for:
  - whose
- id: lm-balance
  call: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c6d898ac945e493d25751ea43be2c8beb881d8c'
  is: '181851423468731764343'
  says: LiquidityMigrationV2 0x0c6d898a holds 181.85 of the shares
  for:
  - whose
- id: lm-staked
  source: '0x0c6d898ac945e493d25751ea43be2c8beb881d8c'
  file: contracts/migration/LiquidityMigrationV2.sol
  line: 22
  has: mapping (address => mapping (address => uint256)) public staked; // user -> lp -> stake
  says: LiquidityMigrationV2 records each user's stake
  for:
  - whose
- id: lm-claim
  source: '0x0c6d898ac945e493d25751ea43be2c8beb881d8c'
  file: contracts/migration/LiquidityMigrationV2.sol
  lines:
  - 178
  - 185
  has: IERC20(strategy).safeTransfer(msg.sender, amount);
  says: claim pays a staker its strategy shares on its own call
  for:
  - whose
- id: last-log
  logs: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000cc34e60802c9f884ac7c8418dd2b0937cc4245db'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 24039301
  to: 24039301
  count: 1
  says: a holder's shares were burned at block 24,039,301 (2025-12-18)
  for:
  - evidence-2
  - what
- id: last-tx
  tx: '0xcfaa5a798ea5be6ce5410d955ccab9beda087125bec1dca32de6e233339af06f'
  to: '0xaca8c8927d7bc553aeaf9d1c9ea9c1d8c88da243'
  ok: true
  says: that withdrawal was sent straight to the token and succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aca8c892, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Enso ''Bankless BED Index'' strategy token, richest in-use copy of the
    removed HIDDENGEMS). permit is ECDSA-only (no ERC-1271 in proxy, implementation or library) beside approve.
    50.34 DPI and 0.219 WBTC behind 253.22 shares, mostly staked in LiquidityMigrationV2 (users) and some with Enso''s
    Safe. Last transfer found 2025-12-18. INFORMATIONAL PQ-19, liveness, candidate (unverified). Refuter agreed
    with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team enso rests on `name`: Enso Bankless BED Index"
  claims: "e319f39dce96d8b0addb90a0987beb4629aec8931e5fa70a437bb12808d68543"
related: []
---

## What happens

This Enso Bankless BED Index strategy token holds 50.34 DPI and 0.2191 WBTC for its holders. Its permit takes only the named owner's ECDSA signature; a holder whose account takes real code (not an EIP-7702 delegation) loses permit, not approve. Its last transfer found is from 2025-12-18.

## Evidence

- [Strategy code](https://etherscan.io/address/0xbe90d1bae4a0cff0f90bb0567bacf7106687cc78#code): no ERC-1271 selector; a permit naming the Safe that manages it reverts, one signed by the owner's key passes.
- [A holder's withdrawal on 2025-12-18](https://etherscan.io/tx/0xcfaa5a798ea5be6ce5410d955ccab9beda087125bec1dca32de6e233339af06f), sent straight to the token, burned its shares; it is the last transfer found.

## Reviewer notes

### Mechanism

EIP-1967 proxy of unverified Enso strategy code 0xbe90d1bae4a0cff0f90bb0567bacf7106687cc78 (name Enso Bankless BED Index, symbol eBED, 18 decimals). permit (0xd505accf) builds the standard EIP-2612 digest (the Permit typehash is in the code) over DOMAIN_SEPARATOR() and nonces(owner), recovers the signer with ecrecover and reverts with 'Invalid signature' unless it equals the owner named in the call. A permit signed by private key 1 for its own address passes in a call at the block; the same signature naming the Safe 0xee0e85c384f7370ff3eb551e92a71a4afc1b259f reverts. Neither ERC-1271 selector is in the proxy or the strategy code. approve (0x095ea7b3) sets the caller's allowance with no signature. Under EIP-8151 a holder whose account has real code recovers to nothing and loses permit; an EIP-7702 delegation still recovers. The strategy holds 50.342404040843916859 DPI and 0.21914173 WBTC. Of 253.220070244167680048 shares, 181.851 sit in Enso's LiquidityMigrationV2 0x0c6d898ac945e493d25751ea43be2c8beb881d8c (owner: the Safe), which records each staker's amount and pays it out on the staker's own claim call; 6.376 sit with the Safe, the strategy's manager and fee recipient (slot 0xc); the rest is with other holders. Holders also leave by a direct withdrawal on the token: the last transfer found, at block 24,039,301 (2025-12-18), is one sent by 0xcc34e60802c9f884ac7c8418dd2b0937cc4245db.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the proxy's or the strategy's code, and a permit naming the Safe reverts with 'Invalid signature'.
- Ruled out: an unused address: it holds 50.34 DPI and 0.2191 WBTC, priced, for holders other than the operator; my scan of all its logs in 324 windows of 2,000 blocks from 25,791,000 to 26,438,999 found none (the gateway refuses that range as one check), and the scan back found the last one at block 24,039,301, so it is in use but dormant; holders can still withdraw or move shares.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: a failure with nobody migrating: permit with a valid ECDSA signature passes in a call at the block; the dossier lists no replay.
- Ruled out: the removed copy 0xb6550a81e130d98b706fcd3233f5d608dfa3b188 (HIDDENGEMS, same strategy code) was dropped as unused; this address is the copy in use and keeps the card. The same Safe manages both.
- Ruled out: Verified source: none for the proxy or the strategy code; judged from the code's bytes and calls, not the decompiler.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
