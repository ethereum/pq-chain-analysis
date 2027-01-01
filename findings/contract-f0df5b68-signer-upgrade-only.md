---
id: contract-f0df5b68-signer-upgrade-only
format: 2
title: "A third Sui bridge's ETH locks if enough committee members take real code"
status: confirmed
severity: HIGH
justification: "Users can't make a member vouch; if enough move, deposited ETH locks unless the members sign an upgrade first."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871#code
  proxy_of: "0x63cda4940f5a08786f53103efc8bb86adb625aee"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Replace a member's key through an upgrade the committee signs before that member moves its account to real code."
evidence_level: executed
checks:
- id: sui-src
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  line: 9
  has: "This contract manages the committee members of the SuiBridge"
  says: "the verified source says it holds the committee of the Sui bridge"
  for: [what]
- id: impl
  storage: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000063cda4940f5a08786f53103efc8bb86adb625aee"
  says: "the committee runs the verified BridgeCommittee code"
  for: [evidence-1, evidence-2]
- id: ecdsa
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  line: 92
  has: "(signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);"
  says: "each signature is recovered with ECDSA"
  for: [what, evidence-1, justification]
- id: no-stake
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  line: 95
  has: "require(committeeStake[signer] > 0, \"BridgeCommittee: Signer has no stake\");"
  says: "a recovered address without stake makes the whole check revert"
  for: [what, justification]
- id: stake-sum
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  lines: [102, 105]
  has: "require(approvalStake >= requiredStake, \"BridgeCommittee: Insufficient stake amount\");"
  says: "the signers' stake is summed and must reach the threshold"
  for: [what, evidence-1]
- id: transfer-threshold
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/utils/BridgeUtils.sol"
  line: 58
  has: "uint32 public constant TRANSFER_STAKE_REQUIRED = 3334;"
  says: "a transfer needs 3,334 stake units"
  for: [what, notes]
- id: set-once
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  lines: [30, 51]
  has: "committeeStake[committee[i]] = stake[i];"
  says: "members and their stake are written in initialize, the only place that writes them"
  for: [what, evidence-1, action]
- id: initialized
  storage: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  slot: "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "initialize has run and cannot run again"
  for: [what, action]
- id: upgrade-path
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  lines: [45, 58]
  has: "_upgradeAuthorized = true;"
  says: "upgradeWithSignatures verifies an UPGRADE message signed by the committee and authorizes the upgrade"
  for: [what, evidence-2, justification, action]
- id: authorize
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 71
  has: "require(_upgradeAuthorized, \"CommitteeUpgradeable: Unauthorized upgrade\");"
  says: "no upgrade goes through without that signed authorization"
  for: [what, evidence-2, action]
- id: upgrade-threshold
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/utils/BridgeUtils.sol"
  line: 61
  has: "uint32 public constant UPGRADE_STAKE_REQUIRED = 5001;"
  says: "an upgrade needs signatures worth 5,001 stake units"
  for: [what, evidence-2, justification, action]
- id: upgrade-nonce
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "nonces(uint8)(uint64)"
  args: [5]
  is: 0
  says: "no signed upgrade of the committee has run"
  for: [notes]
- id: ecrecover-gas
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "dependencies/@openzeppelin-contracts-5.0.1/utils/cryptography/ECDSA.sol"
  line: 142
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the recovery uses Solidity's ecrecover, which forwards all gas"
  for: [notes]
- id: tryrecover-zero
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "dependencies/@openzeppelin-contracts-5.0.1/utils/cryptography/ECDSA.sol"
  lines: [142, 145]
  has: "return (address(0), RecoverError.InvalidSignature, bytes32(0));"
  says: "an empty ecrecover result is returned as address(0), not skipped"
  for: [what]
- id: zero-no-stake
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: 0
  says: "address 0 has no stake, so the stake check reverts"
  for: [what]
- id: zero-not-blocklisted
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "blocklist(address)(bool)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: false
  says: "address 0 passes the blocklist test and reaches the no-stake revert"
  for: [what]
- id: bridge-committee
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  fn: "committee()(address)"
  is: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  says: "the bridge asks this committee"
  for: [what, evidence-3, notes]
- id: vault
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  fn: "vault()(address)"
  is: "0x9008343c8ab905118ee7e9cfbd5d28557966ab3a"
  says: "the vault the bridge pays from"
  for: [what, notes]
- id: vault-owner
  call: "0x9008343c8ab905118ee7e9cfbd5d28557966ab3a"
  fn: "owner()(address)"
  is: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  says: "the bridge owns the vault, which pays only on the bridge's call"
  for: [what, notes]
- id: unpaused
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [notes]
- id: s01
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x11a596f574eb3f3a65994ddba6bdcce29b6d4923"]
  is: 409
  says: "a member written at the committee's creation holds 409 stake units"
  for: [notes]
- id: s02
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4357672d65ea125e91c4b651fed929d7100b69de"]
  is: 300
  says: "a member written at the committee's creation holds 300 stake units"
  for: [notes]
- id: s03
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc324103041624df259ee0750ebc8775c95a20114"]
  is: 384
  says: "a member written at the committee's creation holds 384 stake units"
  for: [notes]
- id: s04
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x51d1a20ff9ef689bd1a1072e7a63e0d8d6e6152a"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [notes]
- id: s05
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7bc8b35ddb0a7fcc86120807fa92ca4ac17a63f3"]
  is: 936
  says: "a member written at the committee's creation holds 936 stake units"
  for: [notes]
- id: s06
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xe0e8591cead59c941ef665c51d94826fdbe929a6"]
  is: 390
  says: "a member written at the committee's creation holds 390 stake units"
  for: [notes]
- id: s07
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa2dfae69d4e970c968d7b4d511feef95821c4271"]
  is: 279
  says: "a member written at the committee's creation holds 279 stake units"
  for: [notes]
- id: s08
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xbbf210f219deeb109630b8177cca2a40967e6bda"]
  is: 392
  says: "a member written at the committee's creation holds 392 stake units"
  for: [notes]
- id: s09
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4bf149a0eddd6027d32395472f768dd8ad63ee28"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [notes]
- id: s10
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x616b2cd60a1ace2edbf91855798d0246e24408e4"]
  is: 933
  says: "a member written at the committee's creation holds 933 stake units"
  for: [notes]
- id: s11
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7be1258f76e219e8732ec08779e36bad16876a75"]
  is: 371
  says: "a member written at the committee's creation holds 371 stake units"
  for: [notes]
- id: s12
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xadb10a0633975323a826adbd7f95cd318040e156"]
  is: 713
  says: "a member written at the committee's creation holds 713 stake units"
  for: [notes]
- id: s13
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa0d57b9524246af94bbeae579c532674681f81aa"]
  is: 353
  says: "a member written at the committee's creation holds 353 stake units"
  for: [notes]
- id: s14
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x56f57cbb652552fb1807edf02d91015f5115e2e5"]
  is: 500
  says: "a member written at the committee's creation holds 500 stake units"
  for: [notes]
- id: s15
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc03032f50fc20fdaaddba1acf7aceb03f01eed43"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [notes]
- id: s16
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x5958ca9b079709b12c7baef282be2349f6ebce27"]
  is: 415
  says: "a member written at the committee's creation holds 415 stake units"
  for: [notes]
- id: s17
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xd74e0da18b9a89b8d82465a0583a395008186a59"]
  is: 328
  says: "a member written at the committee's creation holds 328 stake units"
  for: [notes]
- id: c01
  code: "0x11a596f574eb3f3a65994ddba6bdcce29b6d4923"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c02
  code: "0x4357672d65ea125e91c4b651fed929d7100b69de"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c03
  code: "0xc324103041624df259ee0750ebc8775c95a20114"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c04
  code: "0x51d1a20ff9ef689bd1a1072e7a63e0d8d6e6152a"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c05
  code: "0x7bc8b35ddb0a7fcc86120807fa92ca4ac17a63f3"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c06
  code: "0xe0e8591cead59c941ef665c51d94826fdbe929a6"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c07
  code: "0xa2dfae69d4e970c968d7b4d511feef95821c4271"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c08
  code: "0xbbf210f219deeb109630b8177cca2a40967e6bda"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c09
  code: "0x4bf149a0eddd6027d32395472f768dd8ad63ee28"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c10
  code: "0x616b2cd60a1ace2edbf91855798d0246e24408e4"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c11
  code: "0x7be1258f76e219e8732ec08779e36bad16876a75"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c12
  code: "0xadb10a0633975323a826adbd7f95cd318040e156"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c13
  code: "0xa0d57b9524246af94bbeae579c532674681f81aa"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c14
  code: "0x56f57cbb652552fb1807edf02d91015f5115e2e5"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c15
  code: "0xc03032f50fc20fdaaddba1acf7aceb03f01eed43"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c16
  code: "0x5958ca9b079709b12c7baef282be2349f6ebce27"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: c17
  code: "0xd74e0da18b9a89b8d82465a0583a395008186a59"
  is: "empty"
  says: "this member's account has no code"
  for: [notes]
- id: created
  tx: "0x9ab525eb11e3b55bd6ed9e7c03269568cf8feb4355755b1bdbcf30f0f2154ea7"
  ok: true
  says: "the committee was created and initialized with 17 members in this transaction"
  for: [what, notes]
- id: same-code-committee
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000063cda4940f5a08786f53103efc8bb86adb625aee00000000000000000000000000000000000000000000000000000000000011bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011e4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000013940000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x6fa43c0bf7d89638021159f9d2fa358c23f87198598faf62e9560a3d33eaa1db"
  says: "the committee's code, its own address zeroed where it stands in it, hashes to this"
  for: [what, evidence-1, evidence-2, justification, action, notes]
- id: same-twin-committee
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000001757944e10325e8f44e8cff4974dcc3857411b3700000000000000000000000000000000000000000000000000000000000011bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011e4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000013940000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x6fa43c0bf7d89638021159f9d2fa358c23f87198598faf62e9560a3d33eaa1db"
  says: "so does the code of the verified contract the source lines are read at: the same code"
  for: [what, evidence-1, evidence-2, justification, action, notes]
- id: vault-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9008343c8ab905118ee7e9cfbd5d28557966ab3a"]
  is: 0
  says: "the vault holds no WETH, the form it keeps ETH in"
  for: [what, notes]
- id: usdc-decimals
  call: "0x01683e3dbc127f4140f9ddf01ab22ba2a798cb5a"
  fn: "tokenSuiDecimalOf(uint64)(uint8)"
  args: [3]
  is: 9
  says: "the config gives USDC nine decimals on Sui, more than its six here, so its transfers revert"
  for: [what, notes]
- id: usdt-decimals
  call: "0x01683e3dbc127f4140f9ddf01ab22ba2a798cb5a"
  fn: "tokenSuiDecimalOf(uint64)(uint8)"
  args: [4]
  is: 9
  says: "the config gives USDT nine decimals on Sui, more than its six here, so its transfers revert"
  for: [what, notes]
- id: config
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "config()(address)"
  is: "0x01683e3dbc127f4140f9ddf01ab22ba2a798cb5a"
  says: "the config of this set; it is set, so initializeConfig is closed"
  for: [what, notes]
- id: deposit
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  data: "0x9449ebd20000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111"
  from: "0x28c6c06298d514db089934071355e5743bf21d60"
  value: 1000000000000000
  is: "0x"
  says: "an ordinary account can deposit ETH at the block"
  for: [what, evidence-3, justification, notes]
- id: upgrade-runs
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  data: "0xfa72a6d00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004186a64b434732531f7ae953e067bf4af125eb49c04a1517d1c81be695f9207e0f7ac84df95973aad35cd3c522a043e4bd8aaece7cce4ebee5f9e7e4caafb1ba0e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000080000000000000000000000000f0df5b68ec4d28d67dcefc0e85d57d3bb20ef87100000000000000000000000063cda4940f5a08786f53103efc8bb86adb625aee00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871": {"stateDiff": {"0xbd28d2386d8c85723040342425cf368448a6f139a4e2a8d568f367849ee447e9": "0x0000000000000000000000000000000000000000000000000000000000001389"}}}
  is: "0x"
  says: "with a test key given 5,001 stake units, an upgrade of the committee that it signed goes through"
  for: [what, evidence-2, justification, action, notes]
- id: upgrade-short
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  data: "0xfa72a6d00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004186a64b434732531f7ae953e067bf4af125eb49c04a1517d1c81be695f9207e0f7ac84df95973aad35cd3c522a043e4bd8aaece7cce4ebee5f9e7e4caafb1ba0e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000080000000000000000000000000f0df5b68ec4d28d67dcefc0e85d57d3bb20ef87100000000000000000000000063cda4940f5a08786f53103efc8bb86adb625aee00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871": {"stateDiff": {"0xbd28d2386d8c85723040342425cf368448a6f139a4e2a8d568f367849ee447e9": "0x0000000000000000000000000000000000000000000000000000000000001388"}}}
  reverts_with: "Insufficient stake amount"
  says: "with 5,000 units the same upgrade is refused"
  for: [what, evidence-2, justification, action, notes]
- id: created-members
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4cfcc6e4e3ccbf0499ecdc9a2664bfddad4296e2/reading-6281/members.txt"
  says: "that transaction, decoded: 17 members with 9,703 stake units, and no others; 4 are the fewest for a transfer, 6 for an upgrade"
  for: [what, notes]
- id: vault-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9008343c8ab905118ee7e9cfbd5d28557966ab3a"]
  is: 0
  says: "nor any WBTC"
  for: [what, notes]
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9008343c8ab905118ee7e9cfbd5d28557966ab3a"]
  is: 0
  says: "nor any USDC"
  for: [what, notes]
- id: vault-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9008343c8ab905118ee7e9cfbd5d28557966ab3a"]
  is: 0
  says: "nor any USDT"
  for: [what, notes]
- id: vault-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x9008343c8ab905118ee7e9cfbd5d28557966ab3a"]
  is: 0
  says: "nor ETH itself"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 17 stakes sum to 9,703. The four largest reach 3,936, at least the transfer threshold 3,334, and the six largest reach 5,582, at least the upgrade threshold 5,001."
  claims: "25ca4fe797e4005f1fd8caa9711cf320fb05ff6773b885db8ad641dd857d96cb"
related: []
---

## What happens

This committee checks signatures for a third Sui bridge, which takes ETH deposits but is empty. Each member's ECDSA signature adds its stake, unless the member has real code. A transfer takes at least 4 members, an upgrade at least 6; only an upgrade replaces one. Users can't make a member vouch.

## Evidence

- [verifySignatures](https://routescan.io/address/0x1757944e10325e8f44e8cff4974dcc3857411b37#code) recovers each signature with ECDSA and adds the stake that initialize gave the recovered member.
- [upgradeWithSignatures](https://routescan.io/address/0x1757944e10325e8f44e8cff4974dcc3857411b37#code) is the only way to change the code and needs member signatures worth 5,001 stake units.
- The [bridge](https://etherscan.io/address/0x84f1dc6301254b46297479b08d3a8277a94b98cd) asks this committee, is not paused, and takes an ETH deposit from any account in a run at the block.

## Reviewer notes

### Mechanism

The bridge 0x84f1…98cd calls committee() and gets this proxy to 0x63cd…5aee, the same code as the verified BridgeCommittee 0x1757…1b37 but for its own address. verifySignatures recovers each signature with ECDSA.tryRecover (92), requires the recovered address not blocklisted and with stake (94-95), and sums the stake against the type's threshold (105): 3,334 for a transfer, 5,001 for an upgrade. Under EIP-8151 a member with real code does not recover, so the relayer must leave it out and find other stake. committeeStake is written only in initialize (51); no function adds or replaces a member, and the blocklist only disables. Users lose when too few members count, and they can't make a member vouch: unfixed third-party. Rated as the restart set's committee: users' ETH would lock for good, and only an upgrade the members sign first prevents it (HIGH).

### Checks

- Its deployer made it at blocks 22,266,145 to 22,266,157 with a wrong setting: the config gives USDC and USDT nine Sui decimals, so their transfers revert (`usdc-decimals`, `usdt-decimals`). About half an hour later the same account deployed the restart set, 0x06b9…59ba, with six. Nobody has called this bridge since. The census ruled it in use (#6281): it is initialized, not paused, takes ETH deposits (`deposit`) and releases on the committee's signatures.
- Members: the creation transaction names 17, with 9,703 units (s01-s17), the same keys and stakes as the restart set's committee. A transfer takes at least 4 of them (3,936 units), an upgrade at least 6 (5,582). None has code or is blocklisted. If the five largest move, 4,834 units are left and no upgrade can pass; if the eight largest move, 3,206 are left and no transfer can.
- Ruled out: ERC-1271 or a code-size path for members with code: verifySignatures recovers with ECDSA only (87-105).
- Ruled out: a function that replaces members: initialize has run and the config is set.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26438999 and filed for #6281: the census ruled that the set is in use.
- 2026-12-29: checks added that the vault holds none of the bridge's other tokens (batch 36, #6034).
