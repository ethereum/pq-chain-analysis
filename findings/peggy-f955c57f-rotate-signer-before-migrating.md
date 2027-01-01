---
id: peggy-f955c57f-rotate-signer-before-migrating
format: 2
title: "Injective bridge withdrawals lock if enough validators take real code"
status: confirmed
severity: HIGH
justification: "Users can't make a validator vouch; if enough power moves, their money stays unless the live admin Safe upgrades."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3'
  name: Peggy
  project: injective
  code: verified
  code_url: https://etherscan.io/address/0x100dcb8b78c608d148cb207ac3875935dfe6abdc#code
  proxy_of: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4b5dec94b961d06e568f98d69dfeabdf2b25d6bb'
value:
  usd: 4452078
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Have each validator's key replaced by a valset update before its account takes real code, and keep the upgrade Safe ready."
evidence_level: source
checks:
- id: holds-inj
  call: "0xe28b3b32b6c345a34ff64674606124dd5aceca30"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3"]
  is: "94968243174186154547365397"
  says: "the contract holds 95.0 million INJ"
  for: [evidence-3, notes]
- id: sends-inj
  call: "0xe28b3b32b6c345a34ff64674606124dd5aceca30"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000004e8e4ec740955d49824615"
  from: "0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its INJ to anyone"
  for: [evidence-3, notes]
- id: holds-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3"]
  is: "3993443661834"
  says: "the contract holds 4.0 million USDT"
  for: [evidence-3, notes]
- id: sends-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee000000000000000000000000000000000000000000000000000003a1cbca780a"
  from: "0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3"
  is: "0x"
  says: "the token lets the contract send all of its USDT to anyone"
  for: [evidence-3, notes]
- id: ecdsa
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1263
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: each validator signature is recovered with ecrecover and compared with the validator's stored address
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1313
  has: if (_v[i] != 0) {
  says: a validator with v = 0 is skipped, so its power does not count
  for:
  - what
- id: nomatch
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1323
  has: '"Validator signature does not match."'
  says: a submitted signature that does not recover to the validator reverts the call
  for:
  - what
- id: threshold
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1338
  has: cumulativePower > _powerThreshold,
  says: the signing validators' power must exceed the threshold
  for:
  - evidence-1
  - what
- id: threshold-value
  call: '0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3'
  fn: state_powerThreshold()(uint256)
  is: 2863311530
  says: the power threshold is set
  for:
  - what
- id: batch-sigs
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1492
  has: checkValidatorSignatures(
  says: submitBatch checks the validator signatures
  for:
  - evidence-1
  - what
- id: valset-sigs
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1391
  has: checkValidatorSignatures(
  says: updateValset checks the current validators' signatures
  for:
  - evidence-2
  - what
- id: payout
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1524
  has: IERC20(_tokenContract).safeTransfer(
  says: submitBatch pays tokens out to the batch's destinations
  for:
  - what
  - whose
- id: deposit
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1555
  has: IERC20(_tokenContract).safeTransferFrom(
  says: sendToInjective pulls users' tokens into the bridge
  for:
  - whose
- id: rotate
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  lines:
  - 1349
  - 1358
  has: function updateValset(
  says: updateValset takes a new validator set and the current set's signatures
  for:
  - action
  - evidence-2
  - justification
- id: rotate-store
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1405
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset stores the new validator set's checkpoint
  for:
  - action
  - evidence-2
  - justification
- id: cosmos
  source: '0x100dcb8b78c608d148cb207ac3875935dfe6abdc'
  file: Peggy.sol
  line: 1433
  has: approved by the current Cosmos validator set
  says: the signers are the Cosmos-side validator set, not the team alone
  for:
  - action
- id: paused
  call: '0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: owner
  call: '0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced, so nobody can pause or unpause
  for:
  - notes
- id: admin
  call: '0x4b5dec94b961d06e568f98d69dfeabdf2b25d6bb'
  fn: getProxyAdmin(address)(address)
  args:
  - '0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3'
  is: '0x4b5dec94b961d06e568f98d69dfeabdf2b25d6bb'
  says: the ProxyAdmin is the proxy's admin and can upgrade it
  for:
  - evidence-2
  - what
- id: admin-owner
  call: '0x4b5dec94b961d06e568f98d69dfeabdf2b25d6bb'
  fn: owner()(address)
  is: '0x545a65a9d36ecedceeb7162574859a2a50ecf9ed'
  says: the ProxyAdmin's owner
  for:
  - what
- id: admin-owner-code
  code: '0x545a65a9d36ecedceeb7162574859a2a50ecf9ed'
  is: contract
  bytes: 170
  says: the ProxyAdmin's owner is a contract (170 bytes, a Safe proxy)
  for:
  - what
- id: signer-1
  code: '0xe7f2370b7aa22b96a75ea126d63fbcca1e1b3ea8'
  is: empty
  says: a recovered validator has no code today
  for:
  - justification
- id: signer-2
  code: '0x600bfcada54f7ac717adb1bee91f60008c220b58'
  is: empty
  says: a recovered validator has no code today
  for:
  - justification
- id: signer-3
  code: '0xc0aa00a9d6b7f8eddd160acf5e8c31c96576b551'
  is: empty
  says: a recovered validator has no code today
  for:
  - justification
- id: "who-sends"
  source: "0x100dcb8b78c608d148cb207ac3875935dfe6abdc"
  file: "Peggy.sol"
  line: 1452
  has: ") external nonReentrant whenNotPaused {"
  says: "submitBatch has no gate on its sender: any relayer brings the validators' signatures"
  for: [what, justification, notes]
- id: "batch-tx"
  tx: "0xb4cfe18298fbe534df869778e9ec0eae7d01bd6622888756448d1e0e8e90ae30"
  to: "0xf955c57f9ea9dc8781965feae0b6a2ace2bad6f3"
  ok: true
  says: "a relayer that is not among the validators it lists sent this payout batch, and it succeeded"
  for: [what, evidence-3, notes]
- id: "safe-owners"
  call: "0x545a65a9d36ecedceeb7162574859a2a50ecf9ed"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the ProxyAdmin's owner is a Safe that needs three of its owners"
  for: [justification, notes]
- id: "safe-live"
  call: "0x545a65a9d36ecedceeb7162574859a2a50ecf9ed"
  fn: "nonce()(uint256)"
  is: 10
  says: "that Safe has executed ten transactions"
  for: [justification, notes]
- id: "upgrade"
  call: "0x4b5dec94b961d06e568f98d69dfeabdf2b25d6bb"
  data: "0x99a88ec4000000000000000000000000f955c57f9ea9dc8781965feae0b6a2ace2bad6f3000000000000000000000000100dcb8b78c608d148cb207ac3875935dfe6abdc"
  from: "0x545a65a9d36ecedceeb7162574859a2a50ecf9ed"
  is: "0x"
  says: "the Safe can change the bridge's code"
  for: [justification, action, evidence-3, notes]
- id: "upgrade-other"
  call: "0x4b5dec94b961d06e568f98d69dfeabdf2b25d6bb"
  data: "0x99a88ec4000000000000000000000000f955c57f9ea9dc8781965feae0b6a2ace2bad6f3000000000000000000000000100dcb8b78c608d148cb207ac3875935dfe6abdc"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "caller is not the owner"
  says: "another account cannot"
  for: [notes]
- id: "project"
  source: "0x100dcb8b78c608d148cb207ac3875935dfe6abdc"
  file: Peggy.sol
  line: 1549
  has: "function sendToInjective("
  says: "users deposit to Injective with sendToInjective: the verified source names the chain it serves"
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f955c57f, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: INFORMATIONAL (PQ-17): Injective''s Peggy bridge counts only ECDSA validator signatures for payouts
    and valset changes, so a validator whose account takes real code stops counting (replay 0x532303a4 under signer_code
    reverts, under signer_delegated passes); validators can rotate first through updateValset, and the ProxyAdmin''s
    3-of-5 Safe can upgrade. Its tight-gas valset replay is the sibling PQ-18 row. Refuter agrees; Claude read the
    sheet.'
- who: "skylenet:T-01a2bcc5-a7da-72ae-b313-1e44bd3df342, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Peggy.sol recovers validator signatures with ecrecover and requires power over threshold; updateValset/submitBatch need them, and the live Safe can upgrade via ProxyAdmin."
  claims: "75622ac39e24abb43022b55aac8851e972a044981e5369dd2f5dcaac2f024829"
- who: "skylenet:T-01a2d0ac-c4d9-763e-8797-cb2b059ba4d8, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: Peggy.sol recovers validator signatures with ecrecover above the power threshold, the live Safe can upgrade, and the bridge holds and can send 95.0M INJ and 4.0M USDT."
  claims: "780dc8383cc21a6cfb93a6a6f60f49aed0e9e8d12c4a6fdfdd88bb4f9001983b"
related:
- peggy-f955c57f-validator-signatures
---

## What happens

This bridge pays withdrawals, and changes its validators, only on ECDSA signatures of validators above a power threshold. If enough of them take real code, users' tokens stay locked until the admin Safe upgrades the bridge. Users can't make a validator vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x100dcb8b78c608d148cb207ac3875935dfe6abdc#code) recovers each validator signature with ecrecover and needs their power to exceed the threshold.
- [updateValset](https://etherscan.io/address/0x100dcb8b78c608d148cb207ac3875935dfe6abdc#code) installs a new validator set only when the current set signs it.
- [A relayer](https://etherscan.io/tx/0xb4cfe18298fbe534df869778e9ec0eae7d01bd6622888756448d1e0e8e90ae30) that is no validator sent a payout batch; [the ProxyAdmin](https://etherscan.io/address/0x4b5dec94b961d06e568f98d69dfeabdf2b25d6bb#code) lets one Safe change the code. The bridge holds 95.0 million INJ and 4.0 million USDT.

## Reviewer notes

### Mechanism

Proxy 0xf955 runs Peggy at 0x100d. submitBatch (line 1436) and updateValset (1349) take any sender, check the supplied set against state_lastValsetCheckpoint and call checkValidatorSignatures (1296-1342): verifySig (1253-1264) compares each listed validator with ecrecover, and the powers must exceed state_powerThreshold (2,863,311,530, two thirds of the total). A relayer passes v = 0 to skip a validator, so one with real code just stops counting. Once the rest hold less than the threshold, payouts (1524) and new sets both fail.

Who loses: users who sent tokens to Injective, $4.45M of priced tokens at the block. They and the relayers aren't the signers, and no direct call replaces a validator: unfixed third-party (patterns.md, PQ-17; the same reading as bridgeimplementation-3ee18b22). Ownership is renounced, so nobody can pause or rescue.

Rated HIGH: users' money would lock for good, and an upgrade by a live admin prevents it. The ProxyAdmin 0x4b5d is owned by the Safe 0x545a, three of five plain accounts, ten transactions sent. The census confirmed this reading on #6005 (2026-12-28).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for validators with code: verifySig is pure and only calls ecrecover (line 1263).
- Ruled out: another way out: no function releases tokens without validator signatures; deployERC20 reverts.
- Key state: three validators recovered often in the study's weeks have no code at the block; the full set is stored as a hash only.
- The gas limit of a relayed update is its own card (peggy-f955c57f-sender-gas-limits), forged signatures another (peggy-f955c57f-validator-signatures).
- Not in `value.usd`, at DefiLlama's prices of block 26,738,500, which no check re-runs: INJ $464.5M. So large a holding may not sell at that price.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: users lose and can't make a validator vouch (#6011).
- 2026-12-31: its largest holdings named (#209).
