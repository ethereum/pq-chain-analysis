---
id: bridgevault-2f7d56e2-committee-signatures
format: 2
title: "Second Sui bridge vault pays out on committee keys a quantum computer can forge"
status: confirmed
severity: "MEDIUM"
justification: "Forged keys of 4 members empty this vault; a bridge upgrade that at least 6 of the 17 members sign fixes it."
category: "quantum-exposure"
pattern: PQ-5
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x2f7d56e20e3e43714171a3776b77c87d2434a468"
  name: "BridgeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2f7d56e20e3e43714171a3776b77c87d2434a468#code
  proxy_of:
  copies: 5
  family: '0xe1747f7aa64a57db936e98df9006ff2d5596e3a5ac6fd6ddff5ccde0e359b498'
  upgradeable: "no"
  admin: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-loss"
action: "Move the committee to post-quantum signatures and upgrade the bridge, which owns this vault, to check them."
evidence_level: "executed"
checks:
- id: vault
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  fn: "vault()(address)"
  is: "0x2f7d56e20e3e43714171a3776b77c87d2434a468"
  says: "the vault the second bridge pays from"
  for: [what, evidence-1]
- id: vault-owner
  call: "0x2f7d56e20e3e43714171a3776b77c87d2434a468"
  fn: "owner()(address)"
  is: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  says: "the bridge owns the vault, which pays only on the bridge's call"
  for: [what, evidence-1, notes]
- id: transfer-verified
  source: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  file: "contracts/SuiBridge.sol"
  line: 61
  has: "verifyMessageAndSignatures(message, signatures, BridgeUtils.TOKEN_TRANSFER)"
  says: "transferBridgedTokensWithSignatures runs only after the message's signatures are verified"
  for: [what, evidence-2]
- id: pays-vault
  source: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  file: "contracts/SuiBridge.sol"
  line: 260
  has: "vault.transferERC20(tokenAddress, recipientAddress, amount);"
  says: "the verified transfer pays the signed recipient from the vault"
  for: [what, evidence-2, notes]
- id: bridge-committee
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  fn: "committee()(address)"
  is: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  says: "the second bridge asks this committee"
  for: [evidence-2, notes]
- id: committee-impl
  storage: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000001757944e10325e8f44e8cff4974dcc3857411b37"
  says: "the committee is a proxy to the verified BridgeCommittee"
  for: [evidence-2]
- id: ecdsa
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  line: 92
  has: "(signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);"
  says: "each signature is recovered with ECDSA"
  for: [what, evidence-2, justification]
- id: transfer-threshold
  source: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  file: "contracts/utils/BridgeUtils.sol"
  line: 58
  has: "uint32 public constant TRANSFER_STAKE_REQUIRED = 3334;"
  says: "a transfer needs 3,334 stake units"
  for: [what, evidence-2]
- id: upgrade-path
  source: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 45
  has: "function upgradeWithSignatures(bytes[] memory signatures, BridgeUtils.Message memory message)"
  says: "the bridge is upgraded only by a message the committee signs"
  for: [justification, action, notes]
- id: upgrade-threshold
  source: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  file: "contracts/utils/BridgeUtils.sol"
  line: 61
  has: "uint32 public constant UPGRADE_STAKE_REQUIRED = 5001;"
  says: "an upgrade needs more than half of the committee's stake"
  for: [justification, action]
- id: upgrade-runs
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  data: "0xfa72a6d0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000414759e2f8625cd4f3026621a0db93155736ed97f84599f2bb81ae02288d0f101d7ce56c2da04535033b3c930aaefe0784d7875e686bf3a01e331474dc170c820a1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000006b96bf0c3b455fb058713188d43e4e4f48759ba00000000000000000000000059665fea2aaaab35b7afddbb5753770d618f34fa00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x6ca573c3042f09c89b0ad93df532198f1be439e2": {"stateDiff": {"0xf524eed3ac2b33d5af76a48f82f9c314fe4136438985e43f09f4efbdc3dd5838": "0x0000000000000000000000000000000000000000000000000000000000001389"}}}
  is: "0x"
  says: "with a test key given 5,001 stake units, an upgrade of the bridge that it signed goes through"
  for: [justification, action, notes]
- id: upgrade-short
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  data: "0xfa72a6d0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000414759e2f8625cd4f3026621a0db93155736ed97f84599f2bb81ae02288d0f101d7ce56c2da04535033b3c930aaefe0784d7875e686bf3a01e331474dc170c820a1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000006b96bf0c3b455fb058713188d43e4e4f48759ba00000000000000000000000059665fea2aaaab35b7afddbb5753770d618f34fa00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x6ca573c3042f09c89b0ad93df532198f1be439e2": {"stateDiff": {"0xf524eed3ac2b33d5af76a48f82f9c314fe4136438985e43f09f4efbdc3dd5838": "0x0000000000000000000000000000000000000000000000000000000000001388"}}}
  reverts_with: "Insufficient stake amount"
  says: "with 5,000 units the same upgrade is refused"
  for: [justification, action, notes]
- id: unpaused
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  fn: "paused()(bool)"
  is: false
  says: "the second bridge is not paused at the block"
  for: [what]
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2f7d56e20e3e43714171a3776b77c87d2434a468"]
  is: 2800000
  says: "the vault holds 2.8 USDC"
  for: [evidence-3, whose]
- id: vault-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2f7d56e20e3e43714171a3776b77c87d2434a468"]
  is: 5900000
  says: "the vault holds 5.9 USDT"
  for: [evidence-3, whose]
- id: forged-release
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  data: "0xbeb0d55c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e94be96f9c3d8c697d3cd250b0fd440a8857d457656b4dd42fcb07776cb5fd322303a158b519c4f61656c4c2e63d1deee0184754685734c40930bf8d608dc59b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000492058b4eb690bdcea24184b050c9aaffbbd7ea96fb6c7a15ed024141d6f1cf904e80a14000000000000000000000000000000000000beef000000000000000400000000005a06e000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x"
  override: {"0x6ca573c3042f09c89b0ad93df532198f1be439e2": {"stateDiff": {"0xb119059081bfb287ed5b1d9f629dc49951bbc4491acd9c2d5f60c87fb00fcb4a": "0x0000000000000000000000000000000000000000000000000000000000002328"}}}
  says: "a transfer signed by one test key that holds the stake pays the vault's 5.9 USDT, sent from an unrelated account at the block"
  for: [what, notes]
- id: forged-refused
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  data: "0xbeb0d55c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e94be96f9c3d8c697d3cd250b0fd440a8857d457656b4dd42fcb07776cb5fd322303a158b519c4f61656c4c2e63d1deee0184754685734c40930bf8d608dc59b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000492058b4eb690bdcea24184b050c9aaffbbd7ea96fb6c7a15ed024141d6f1cf904e80a14000000000000000000000000000000000000beef000000000000000400000000005a06e000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "BridgeCommittee: Signer has no stake"
  says: "with the real committee the same transfer is refused"
  for: [notes]
- id: s01
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x11a596f574eb3f3a65994ddba6bdcce29b6d4923"]
  is: 409
  says: "a member written at the committee's creation holds 409 stake units"
  for: [justification, notes]
- id: s02
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4357672d65ea125e91c4b651fed929d7100b69de"]
  is: 300
  says: "a member written at the committee's creation holds 300 stake units"
  for: [justification, notes]
- id: s03
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc324103041624df259ee0750ebc8775c95a20114"]
  is: 384
  says: "a member written at the committee's creation holds 384 stake units"
  for: [justification, notes]
- id: s04
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x51d1a20ff9ef689bd1a1072e7a63e0d8d6e6152a"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [justification, notes]
- id: s05
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7bc8b35ddb0a7fcc86120807fa92ca4ac17a63f3"]
  is: 936
  says: "a member written at the committee's creation holds 936 stake units"
  for: [justification, notes]
- id: s06
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xe0e8591cead59c941ef665c51d94826fdbe929a6"]
  is: 390
  says: "a member written at the committee's creation holds 390 stake units"
  for: [justification, notes]
- id: s07
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa2dfae69d4e970c968d7b4d511feef95821c4271"]
  is: 279
  says: "a member written at the committee's creation holds 279 stake units"
  for: [justification, notes]
- id: s08
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xbbf210f219deeb109630b8177cca2a40967e6bda"]
  is: 392
  says: "a member written at the committee's creation holds 392 stake units"
  for: [justification, notes]
- id: s09
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4bf149a0eddd6027d32395472f768dd8ad63ee28"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [justification, notes]
- id: s10
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x616b2cd60a1ace2edbf91855798d0246e24408e4"]
  is: 933
  says: "a member written at the committee's creation holds 933 stake units"
  for: [justification, notes]
- id: s11
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7be1258f76e219e8732ec08779e36bad16876a75"]
  is: 371
  says: "a member written at the committee's creation holds 371 stake units"
  for: [justification, notes]
- id: s12
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xadb10a0633975323a826adbd7f95cd318040e156"]
  is: 713
  says: "a member written at the committee's creation holds 713 stake units"
  for: [justification, notes]
- id: s13
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa0d57b9524246af94bbeae579c532674681f81aa"]
  is: 353
  says: "a member written at the committee's creation holds 353 stake units"
  for: [justification, notes]
- id: s14
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x56f57cbb652552fb1807edf02d91015f5115e2e5"]
  is: 500
  says: "a member written at the committee's creation holds 500 stake units"
  for: [justification, notes]
- id: s15
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc03032f50fc20fdaaddba1acf7aceb03f01eed43"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [justification, notes]
- id: s16
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0x5958ca9b079709b12c7baef282be2349f6ebce27"]
  is: 415
  says: "a member written at the committee's creation holds 415 stake units"
  for: [justification, notes]
- id: s17
  call: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  fn: "committeeStake(address)(uint16)"
  args: ["0xd74e0da18b9a89b8d82465a0583a395008186a59"]
  is: 328
  says: "a member written at the committee's creation holds 328 stake units"
  for: [justification, notes]
- id: only-owner
  source: "0x2f7d56e20e3e43714171a3776b77c87d2434a468"
  file: contracts/BridgeVault.sol
  lines: [37, 44]
  has: onlyOwner
  says: "transferERC20 pays any recipient, and only the owner may call it"
  for: [what, evidence-1, notes]
- id: bridge-impl
  storage: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000059665fea2aaaab35b7afddbb5753770d618f34fa"
  says: "the bridge, the vault's owner, runs SuiBridge 0x59665fea"
  for: [evidence-2, notes]
- id: created
  tx: "0xba6fc8a261746d79ba17a368533f52c03a7a220ec80f30f883c2ed7a8f1ace15"
  ok: true
  says: "the committee was created and initialized in this transaction"
  for: [what, justification, notes]
- id: created-members
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/38129dd996022e01adc6b183505d3610e05150ff/reading-6276/members.txt"
  says: "that transaction, decoded: 17 members with 9,703 stake units, and no others; 4 are the fewest for a transfer, 6 for an upgrade"
  for: [what, justification, notes]
- id: set-once
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  lines: [30, 51]
  has: "committeeStake[committee[i]] = stake[i];"
  says: "members and their stake are written in initialize, the only place that writes them"
  for: [what, justification, notes]
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() is the bridge, transferERC20 is onlyOwner (BridgeVault.sol:37-44), forged-release pays from vault with test stake, upgrade at 5,001 runs; s01-s17 give 4/6 members"
  claims: "40277ff1c8e12ac86650b8603d66286608325f059c01507d4db60359b26bdb9a"
related: []
---

## What happens

This vault holds what users bridged through a second Sui bridge, 2.8 USDC and 5.9 USDT, and pays whenever that bridge, its owner, tells it to. The bridge pays transfers from Sui on ECDSA signatures of its own 17-member committee worth 3,334 stake units, at least 4 members, so forged keys empty it.

## Evidence

- The [vault](https://sourcify.dev/#/lookup/0x2f7d56e20e3e43714171a3776b77c87d2434a468) transfers tokens to any recipient its owner, the [second Sui bridge](https://etherscan.io/address/0x06b96bf0c3b455fb058713188d43e4e4f48759ba), names.
- The [bridge](https://sourcify.dev/#/lookup/0x59665fea2aaaab35b7afddbb5753770d618f34fa) pays from it after the [committee](https://routescan.io/address/0x1757944e10325e8f44e8cff4974dcc3857411b37#code) recovers ECDSA signatures worth 3,334 stake units.
- The vault holds 2.8 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x2f7d56e20e3e43714171a3776b77c87d2434a468) and 5.9 USDT.

## Reviewer notes

### Mechanism

BridgeVault.transferERC20 and transferETH are onlyOwner (37-64), and owner() is the second bridge 0x06b9…59ba, which names this address as vault(). SuiBridge.transferBridgedTokensWithSignatures runs verifyMessageAndSignatures, which calls committee 0x6ca5…39e2: each signature is recovered with ECDSA.tryRecover and the members' stake must reach 3,334 for a transfer. The bridge then calls vault.transferERC20 for the signed recipient, while unpaused and under the limiter's cap; keys worth 5,001 also sign an upgrade or a limit change. The vault has no admin of its own and cannot be upgraded: what it pays is decided by the bridge, whose only upgrade path is upgradeWithSignatures signed by the same committee. That upgrade, at 5,001 units, needs at least 6 of the 17 members, which is several: MEDIUM, as for the bridge's entry.

### Checks

- eth_getCode at block 26,438,999: 1,866 bytes; not a proxy, no upgrade selector; owner() is the second bridge.
- Path: live at the block. A transfer signed by one test key given stake by override pays the vault's 5.9 USDT from an unrelated account (forged-release); the same call is refused without it (forged-refused).
- The fix runs: with a test key given 5,001 units an upgrade of the bridge goes through, and with 5,000 it is refused (upgrade-runs, upgrade-short).
- Members: 17 hold 9,703 units, read at the block (s01-s17); a transfer takes at least 4 (3,936), an upgrade at least 6 (5,582).
- Value: the vault's own holdings, 2.8 USDC and 5.9 USDT, users' bridged deposits. The bridge's entry counts the same money as escrow: don't add it up.

### History

- 2026-12-29: scaffolded at block 26,438,999 and filed for #6256, the lead's addition to #6250.
