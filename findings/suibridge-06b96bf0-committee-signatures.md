---
id: suibridge-06b96bf0-committee-signatures
format: 2
title: "Second Sui bridge pays its vault on committee keys a quantum computer can forge"
status: confirmed
severity: "MEDIUM"
justification: "Forged keys of 4 members release the vault; an upgrade that at least 6 of the 17 members sign fixes it."
category: "quantum-exposure"
pattern: PQ-5
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  name: "SuiBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x06b96bf0c3b455fb058713188d43e4e4f48759ba#code
  proxy_of: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: "funds-loss"
action: "Upgrade the bridge and committee to check a post-quantum signature or proof; new ECDSA keys do not help."
evidence_level: "executed"
checks:
- id: transfer-verified
  source: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  file: "contracts/SuiBridge.sol"
  line: 61
  has: "verifyMessageAndSignatures(message, signatures, BridgeUtils.TOKEN_TRANSFER)"
  says: "transferBridgedTokensWithSignatures runs only after the message's signatures are verified"
  for: [what, evidence-1]
- id: committee-call
  source: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  file: "contracts/utils/MessageVerifier.sol"
  line: 41
  has: "committee.verifySignatures(signatures, message);"
  says: "the verification is the committee contract's verifySignatures"
  for: [what, evidence-1]
- id: pays-vault
  source: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  file: "contracts/SuiBridge.sol"
  line: 260
  has: "vault.transferERC20(tokenAddress, recipientAddress, amount);"
  says: "the verified transfer pays the signed recipient from the vault"
  for: [what, evidence-1]
- id: guards
  source: "0x59665fea2aaaab35b7afddbb5753770d618f34fa"
  file: "contracts/SuiBridge.sol"
  line: 249
  has: "private whenNotPaused limitNotExceeded(sendingChainID, tokenID, amount)"
  says: "the payout also needs the bridge unpaused and the limiter's daily cap"
  for: [notes]
- id: committee-impl
  storage: "0x6ca573c3042f09c89b0ad93df532198f1be439e2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000001757944e10325e8f44e8cff4974dcc3857411b37"
  says: "the committee is a proxy to the verified BridgeCommittee"
  for: [notes]
- id: ecdsa
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  line: 92
  has: "(signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);"
  says: "each signature is recovered with ECDSA"
  for: [what, evidence-2]
- id: stake
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: "contracts/BridgeCommittee.sol"
  line: 105
  has: "require(approvalStake >= requiredStake, \"BridgeCommittee: Insufficient stake amount\");"
  says: "the recovered members' stake must reach the message type's threshold"
  for: [what, evidence-2]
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
- id: upgrade-nonce
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  fn: "nonces(uint8)(uint64)"
  args: [5]
  is: 0
  says: "no signed upgrade of the bridge has run"
  for: [notes]
- id: forged-release
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  data: "0xbeb0d55c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e94be96f9c3d8c697d3cd250b0fd440a8857d457656b4dd42fcb07776cb5fd322303a158b519c4f61656c4c2e63d1deee0184754685734c40930bf8d608dc59b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000492058b4eb690bdcea24184b050c9aaffbbd7ea96fb6c7a15ed024141d6f1cf904e80a14000000000000000000000000000000000000beef000000000000000400000000005a06e000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x"
  override: {"0x6ca573c3042f09c89b0ad93df532198f1be439e2": {"stateDiff": {"0xb119059081bfb287ed5b1d9f629dc49951bbc4491acd9c2d5f60c87fb00fcb4a": "0x0000000000000000000000000000000000000000000000000000000000002328"}}}
  says: "a transfer signed by one test key that holds the stake pays the vault's 5.9 USDT, sent from an unrelated account at the block"
  for: [what, evidence-3, notes]
- id: forged-refused
  call: "0x06b96bf0c3b455fb058713188d43e4e4f48759ba"
  data: "0xbeb0d55c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e94be96f9c3d8c697d3cd250b0fd440a8857d457656b4dd42fcb07776cb5fd322303a158b519c4f61656c4c2e63d1deee0184754685734c40930bf8d608dc59b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000492058b4eb690bdcea24184b050c9aaffbbd7ea96fb6c7a15ed024141d6f1cf904e80a14000000000000000000000000000000000000beef000000000000000400000000005a06e000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "BridgeCommittee: Signer has no stake"
  says: "with the real committee the same transfer is refused"
  for: [evidence-3, notes]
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
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: forged-release pays 5.9 USDT from the vault on one test key's ECDSA signature given stake; BridgeCommittee.sol:92,105 recover and sum stake; upgrade-runs/short show the 5001 fix path"
  claims: "45067f46cde33c23858814deff39e939d9a6b40dcc071e6100c63d47fefc411a"
related: []
---

## What happens

This second Sui bridge pays transfers from Sui out of its vault, which holds 2.8 USDC and 5.9 USDT. It pays on ECDSA signatures of its own 17-member committee worth 3,334 of 9,703 stake units, at least 4 members. A quantum computer that recovers those keys signs any transfer and empties the vault.

## Evidence

- In the [verified source](https://sourcify.dev/#/lookup/0x59665fea2aaaab35b7afddbb5753770d618f34fa), a transfer runs only after the committee verifies its signatures, then the vault pays the signed recipient.
- The [committee](https://routescan.io/address/0x1757944e10325e8f44e8cff4974dcc3857411b37#code) recovers each signature with ECDSA and needs 3,334 stake units; [claims](https://etherscan.io/tx/0xaaefa00adddeba4872122eefecb9384d1e20dffdf47b01004402c28a4e116fdb) carry those signatures.
- A transfer signed by one test key given the stake pays out the [vault](https://etherscan.io/address/0x2f7d56e20e3e43714171a3776b77c87d2434a468)'s 5.9 USDT at the block; with the real committee it is refused.

## Reviewer notes

### Mechanism

transferBridgedTokensWithSignatures (SuiBridge.sol 55-103) runs the verifyMessageAndSignatures modifier (61), which calls the committee's verifySignatures (MessageVerifier.sol 41). BridgeCommittee 0x6ca5…39e2 recovers each signature with ECDSA.tryRecover, adds the stake of members not blocklisted and requires the type's threshold: 3,334 for a transfer. The bridge then checks the sending chain, the nonce, the target chain and the token, and pays from the vault (_transferTokensFromVault, 244-262) while unpaused and under the limiter's cap (249). With keys worth 5,001 a forger also signs an upgrade, a limit change or an unfreeze. The same upgrade path, signed by members worth 5,001 units, is the only fix: at least 6 of the 17 members, which is several (MEDIUM), where the live bridge needs at least 29.

### Checks

- At block 26,438,999: the bridge's committee() and vault(), the committee's implementation slot, the vault's owner, its USDC and USDT, paused() false.
- Path: live at the block. A transfer signed by one test key, with that key given 9,000 stake units in the committee's storage, passes every guard from an unrelated account and pays 5.9 USDT (forged-release); the same call is refused without it (forged-refused).
- In use: initialized, not paused, its vault holds money; a claim went through on 16 April 2025 (claim-tx). Nothing retired it.
- Members: 17 hold 9,703 units; a transfer takes at least 4 (3,936), an upgrade at least 6 (5,582).
- Value: what forged signatures release from the vault, 2.8 USDC and 5.9 USDT (about $9), as escrow, following the live bridge's card. The bridge and the committee hold nothing.
- Admin: the EIP-1967 admin slot is empty; upgrades are UUPS, authorised only by upgradeWithSignatures; no signed upgrade has run.

### History

- 2026-12-28: scaffolded at block 26,438,999 and filed for #6250, from the reading of #6238.
- 2026-12-29: parithosh's reading (#6256): value set to what forged signatures release from the vault (escrow), and the signed upgrade run added.
- 2026-12-29: confirmed for #6276 by a reader outside skylenet.
