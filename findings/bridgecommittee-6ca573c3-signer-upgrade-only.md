---
id: bridgecommittee-6ca573c3-signer-upgrade-only
format: 2
title: "Second Sui bridge's vault locks if enough committee members take real code"
status: confirmed
severity: "HIGH"
justification: "Users can't make a member vouch; if enough move, the vault's money locks unless the members sign an upgrade first."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  name: "BridgeCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ca573c3042f09c89b0ad93df532198f1be439e2#code
  proxy_of: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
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
impact: "funds-locked"
unfixed: third-party
action: "Replace a member's key through an upgrade the committee signs before that member moves its account to real code."
evidence_level: "source"
checks:
- id: sui-src
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  line: 9
  has: "This contract manages the committee members of the SuiBridge"
  says: "the verified source says it holds the committee of the Sui bridge"
  for: [what]
- id: impl
  storage: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000001757944e10325e8f44e8cff4974dcc3857411b37"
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
  storage: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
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
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "nonces(uint8)(uint64)"
  args: [5]
  is: 0
  says: "no signed upgrade of the committee has run"
  for: [notes]
- id: config-set
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "config()(address)"
  is: "0x72246ae097e1380f8474df16b6044e8cbd68170b"
  says: "the config is set, so initializeConfig is closed"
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
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: 0
  says: "address 0 has no stake, so the stake check reverts"
  for: [what]
- id: zero-not-blocklisted
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "blocklist(address)(bool)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: false
  says: "address 0 passes the blocklist test and reaches the no-stake revert"
  for: [what]
- id: bridge-committee
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  fn: "committee()(address)"
  is: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  says: "the second bridge asks this committee"
  for: [what, evidence-3, notes]
- id: vault
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  fn: "vault()(address)"
  is: "0x2f7d56e20e3e43714171a3776b77c87d2434a468"
  says: "the vault the second bridge pays from"
  for: [what, notes]
- id: vault-owner
  call: "0x2f7d56e20e3e43714171a3776b77c87d2434a468"
  fn: "owner()(address)"
  is: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  says: "the bridge owns the vault, which pays only on the bridge's call"
  for: [what, notes]
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2f7d56e20e3e43714171a3776b77c87d2434a468"]
  is: 2800000
  says: "the vault holds 2.8 USDC"
  for: [what, notes]
- id: vault-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2f7d56e20e3e43714171a3776b77c87d2434a468"]
  is: 5900000
  says: "the vault holds 5.9 USDT"
  for: [what, notes]
- id: unpaused
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  fn: "paused()(bool)"
  is: false
  says: "the second bridge is not paused at the block"
  for: [notes]
- id: claim-tx
  tx: "0xaaefa00adddeba4872122eefecb9384d1e20dffdf47b01004402c28a4e116fdb"
  to: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  ok: true
  says: "a transfer the members signed was claimed through the second bridge on 2025-04-16"
  for: [evidence-3, notes]
- id: created
  tx: "0xba6fc8a261746d79ba17a368533f52c03a7a220ec80f30f883c2ed7a8f1ace15"
  ok: true
  says: "the committee was created and initialized with 17 members in this transaction"
  for: [notes]
- id: s01
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x11a596f574eb3f3a65994ddba6bdcce29b6d4923"]
  is: 409
  says: "a member written at the committee's creation holds 409 stake units"
  for: [notes]
- id: s02
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4357672d65ea125e91c4b651fed929d7100b69de"]
  is: 300
  says: "a member written at the committee's creation holds 300 stake units"
  for: [notes]
- id: s03
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc324103041624df259ee0750ebc8775c95a20114"]
  is: 384
  says: "a member written at the committee's creation holds 384 stake units"
  for: [notes]
- id: s04
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x51d1a20ff9ef689bd1a1072e7a63e0d8d6e6152a"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [notes]
- id: s05
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7bc8b35ddb0a7fcc86120807fa92ca4ac17a63f3"]
  is: 936
  says: "a member written at the committee's creation holds 936 stake units"
  for: [notes]
- id: s06
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xe0e8591cead59c941ef665c51d94826fdbe929a6"]
  is: 390
  says: "a member written at the committee's creation holds 390 stake units"
  for: [notes]
- id: s07
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa2dfae69d4e970c968d7b4d511feef95821c4271"]
  is: 279
  says: "a member written at the committee's creation holds 279 stake units"
  for: [notes]
- id: s08
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xbbf210f219deeb109630b8177cca2a40967e6bda"]
  is: 392
  says: "a member written at the committee's creation holds 392 stake units"
  for: [notes]
- id: s09
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4bf149a0eddd6027d32395472f768dd8ad63ee28"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [notes]
- id: s10
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x616b2cd60a1ace2edbf91855798d0246e24408e4"]
  is: 933
  says: "a member written at the committee's creation holds 933 stake units"
  for: [notes]
- id: s11
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7be1258f76e219e8732ec08779e36bad16876a75"]
  is: 371
  says: "a member written at the committee's creation holds 371 stake units"
  for: [notes]
- id: s12
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xadb10a0633975323a826adbd7f95cd318040e156"]
  is: 713
  says: "a member written at the committee's creation holds 713 stake units"
  for: [notes]
- id: s13
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa0d57b9524246af94bbeae579c532674681f81aa"]
  is: 353
  says: "a member written at the committee's creation holds 353 stake units"
  for: [notes]
- id: s14
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x56f57cbb652552fb1807edf02d91015f5115e2e5"]
  is: 500
  says: "a member written at the committee's creation holds 500 stake units"
  for: [notes]
- id: s15
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc03032f50fc20fdaaddba1acf7aceb03f01eed43"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [notes]
- id: s16
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x5958ca9b079709b12c7baef282be2349f6ebce27"]
  is: 415
  says: "a member written at the committee's creation holds 415 stake units"
  for: [notes]
- id: s17
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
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
- id: l01
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x11a596f574eb3f3a65994ddba6bdcce29b6d4923"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l02
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4357672d65ea125e91c4b651fed929d7100b69de"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l03
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc324103041624df259ee0750ebc8775c95a20114"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l04
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x51d1a20ff9ef689bd1a1072e7a63e0d8d6e6152a"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l05
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7bc8b35ddb0a7fcc86120807fa92ca4ac17a63f3"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l06
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0xe0e8591cead59c941ef665c51d94826fdbe929a6"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l07
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa2dfae69d4e970c968d7b4d511feef95821c4271"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l08
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0xbbf210f219deeb109630b8177cca2a40967e6bda"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l09
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4bf149a0eddd6027d32395472f768dd8ad63ee28"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l10
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x616b2cd60a1ace2edbf91855798d0246e24408e4"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l11
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7be1258f76e219e8732ec08779e36bad16876a75"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l12
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0xadb10a0633975323a826adbd7f95cd318040e156"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l13
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa0d57b9524246af94bbeae579c532674681f81aa"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l14
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x56f57cbb652552fb1807edf02d91015f5115e2e5"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l15
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc03032f50fc20fdaaddba1acf7aceb03f01eed43"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l16
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x5958ca9b079709b12c7baef282be2349f6ebce27"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: l17
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0xd74e0da18b9a89b8d82465a0583a395008186a59"]
  is: 0
  says: "this member holds no stake in the live committee"
  for: [notes]
- id: upgrade-runs
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  data: "0xfa72a6d000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e41536a1ef848b9d7402be562ff6db9ce22cfed06fd1e80b2b525e9c3a38fc51386126034861c176adfeb4cd7d7c18ddf214874e775bc7d7d0f5089ce6e52c761c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000800000000000000000000000006ca573c3042f09c89b0ad93df532198f1be439e20000000000000000000000001757944e10325e8f44e8cff4974dcc3857411b3700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x6ca573c3042f09c89b0ad93df532198f1be439e2": {"stateDiff": {"0xf524eed3ac2b33d5af76a48f82f9c314fe4136438985e43f09f4efbdc3dd5838": "0x0000000000000000000000000000000000000000000000000000000000001389"}}}
  is: "0x"
  says: "with a test key given 5,001 stake units, an upgrade of the committee that it signed goes through"
  for: [what, evidence-2, justification, action, notes]
- id: upgrade-short
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  data: "0xfa72a6d000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e41536a1ef848b9d7402be562ff6db9ce22cfed06fd1e80b2b525e9c3a38fc51386126034861c176adfeb4cd7d7c18ddf214874e775bc7d7d0f5089ce6e52c761c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000800000000000000000000000006ca573c3042f09c89b0ad93df532198f1be439e20000000000000000000000001757944e10325e8f44e8cff4974dcc3857411b3700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x6ca573c3042f09c89b0ad93df532198f1be439e2": {"stateDiff": {"0xf524eed3ac2b33d5af76a48f82f9c314fe4136438985e43f09f4efbdc3dd5838": "0x0000000000000000000000000000000000000000000000000000000000001388"}}}
  reverts_with: "Insufficient stake amount"
  says: "with 5,000 units the same upgrade is refused"
  for: [what, evidence-2, justification, action, notes]
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stakes sum to 9,703; top 4 give 3,936 of 3,334 and top 6 give 5,582 of 5,001; tryRecover zero has no stake, upgrade-runs passes at 5,001, vault reads 2.8 USDC and 5.9 USDT."
  claims: "fba039a4a461c8b9a23daec95862872137fa29e9a4f6247c726b1e4a8c00f06e"
related: []
---

## What happens

This committee checks signatures for a second Sui bridge, whose vault holds 2.8 USDC and 5.9 USDT. Each member's ECDSA signature adds its stake, unless the member has real code. A transfer takes at least 4 members, an upgrade at least 6; only an upgrade replaces one. Users can't make a member vouch.

## Evidence

- [verifySignatures](https://routescan.io/address/0x1757944e10325e8f44e8cff4974dcc3857411b37#code) recovers each signature with ECDSA and adds the stake that initialize gave the recovered member.
- [upgradeWithSignatures](https://routescan.io/address/0x1757944e10325e8f44e8cff4974dcc3857411b37#code) is the only way to change the code and needs member signatures worth 5,001 stake units.
- The second bridge asks this committee, and [a signed transfer](https://etherscan.io/tx/0xaaefa00adddeba4872122eefecb9384d1e20dffdf47b01004402c28a4e116fdb) went through it on 16 April 2025.

## Reviewer notes

### Mechanism

The second Sui bridge (0x06b9…59ba) calls committee() and gets this proxy to BridgeCommittee 0x1757…1b37. verifySignatures recovers each signature with ECDSA.tryRecover (92), requires the recovered address not blocklisted and with stake (94-95), refuses duplicates by index and sums the stake against the type's threshold (105): 3,334 for a transfer, 5,001 for an upgrade. Under EIP-8151 a member with real code does not recover, so including its signature reverts the check; the relayer must leave it out and find other stake. committeeStake is written only in initialize (51), which ran at creation with 17 members holding 9,703 units; no function adds or replaces a member, and the blocklist only disables. upgradeWithSignatures (5,001) sets the flag _authorizeUpgrade requires; the UPGRADE nonce is 0. The bridge-owned vault 0x2f7d…a468 holds 2.8 USDC and 5.9 USDT. Users of the bridge lose when too few members count, and they can't make a member vouch: unfixed third-party. Rated as the live committee's card: users' funds would lock for good, and only an upgrade the members sign first prevents it (HIGH).

### Checks

- Header facts: this address alone, at block 26,438,999. It runs the live committee's code with its own 17 members, none of them a member of the live committee 0xee2d…416f.
- In use: the second bridge asks it, is initialized and not paused, and its vault holds money; a claim went through on 16 April 2025 (claim-tx). Nothing retired it.
- Members: all 17 hold stake, none is blocklisted, all have empty code. A transfer takes at least 4 of them (3,936 units) and an upgrade at least 6 (5,582). If the five largest move, 4,834 units are left and no upgrade can pass; if the eight largest move, 3,206 are left and no transfer can. So the way to a fix can close before transfers stop.
- Ruled out: ERC-1271 or a code-size path for members with code: verifySignatures recovers with ECDSA only (87-105).
- Ruled out: a function that replaces members: initialize has run, initializeConfig is closed (config set).
- Ruled out: fixed gas: Solidity ecrecover in OpenZeppelin ECDSA forwards all gas.

### History

- 2026-12-28: scaffolded at block 26,438,999 and filed for #6250, from the reading of #6238.
- 2026-12-29: parithosh's reading (#6256): a member with real code no longer counts, the member counts stated, and the signed upgrade run added.
- 2026-12-29: member counts stated as minimums, as parithosh suggested on #6266: smaller members need more.
