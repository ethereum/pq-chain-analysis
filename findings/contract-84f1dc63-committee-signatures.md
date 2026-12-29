---
id: contract-84f1dc63-committee-signatures
format: 2
title: "Third Sui bridge pays its vault on committee keys a quantum computer can forge"
status: confirmed
severity: MEDIUM
justification: "Forged keys of 4 members release the vault; an upgrade that at least 6 of the 17 members sign fixes it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x84f1dc6301254b46297479b08d3a8277a94b98cd#code
  proxy_of: "0x19b48b1113316717b6a3c8d1e5e4a78fa120fa91"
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
impact: funds-loss
action: "Upgrade the bridge and committee to check a post-quantum signature or proof; new ECDSA keys do not help."
evidence_level: executed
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
  storage: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000063cda4940f5a08786f53103efc8bb86adb625aee"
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
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  fn: "nonces(uint8)(uint64)"
  args: [5]
  is: 0
  says: "no signed upgrade of the bridge has run"
  for: [notes]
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
  for: [justification, notes]
- id: s02
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4357672d65ea125e91c4b651fed929d7100b69de"]
  is: 300
  says: "a member written at the committee's creation holds 300 stake units"
  for: [justification, notes]
- id: s03
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc324103041624df259ee0750ebc8775c95a20114"]
  is: 384
  says: "a member written at the committee's creation holds 384 stake units"
  for: [justification, notes]
- id: s04
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x51d1a20ff9ef689bd1a1072e7a63e0d8d6e6152a"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [justification, notes]
- id: s05
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7bc8b35ddb0a7fcc86120807fa92ca4ac17a63f3"]
  is: 936
  says: "a member written at the committee's creation holds 936 stake units"
  for: [justification, notes]
- id: s06
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xe0e8591cead59c941ef665c51d94826fdbe929a6"]
  is: 390
  says: "a member written at the committee's creation holds 390 stake units"
  for: [justification, notes]
- id: s07
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa2dfae69d4e970c968d7b4d511feef95821c4271"]
  is: 279
  says: "a member written at the committee's creation holds 279 stake units"
  for: [justification, notes]
- id: s08
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xbbf210f219deeb109630b8177cca2a40967e6bda"]
  is: 392
  says: "a member written at the committee's creation holds 392 stake units"
  for: [justification, notes]
- id: s09
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x4bf149a0eddd6027d32395472f768dd8ad63ee28"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [justification, notes]
- id: s10
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x616b2cd60a1ace2edbf91855798d0246e24408e4"]
  is: 933
  says: "a member written at the committee's creation holds 933 stake units"
  for: [justification, notes]
- id: s11
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x7be1258f76e219e8732ec08779e36bad16876a75"]
  is: 371
  says: "a member written at the committee's creation holds 371 stake units"
  for: [justification, notes]
- id: s12
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xadb10a0633975323a826adbd7f95cd318040e156"]
  is: 713
  says: "a member written at the committee's creation holds 713 stake units"
  for: [justification, notes]
- id: s13
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xa0d57b9524246af94bbeae579c532674681f81aa"]
  is: 353
  says: "a member written at the committee's creation holds 353 stake units"
  for: [justification, notes]
- id: s14
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x56f57cbb652552fb1807edf02d91015f5115e2e5"]
  is: 500
  says: "a member written at the committee's creation holds 500 stake units"
  for: [justification, notes]
- id: s15
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xc03032f50fc20fdaaddba1acf7aceb03f01eed43"]
  is: 1000
  says: "a member written at the committee's creation holds 1000 stake units"
  for: [justification, notes]
- id: s16
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0x5958ca9b079709b12c7baef282be2349f6ebce27"]
  is: 415
  says: "a member written at the committee's creation holds 415 stake units"
  for: [justification, notes]
- id: s17
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "committeeStake(address)(uint16)"
  args: ["0xd74e0da18b9a89b8d82465a0583a395008186a59"]
  is: 328
  says: "a member written at the committee's creation holds 328 stake units"
  for: [justification, notes]
- id: bridge-impl
  storage: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000019b48b1113316717b6a3c8d1e5e4a78fa120fa91"
  says: "the bridge runs the implementation 0x19b48b11"
  for: [what, evidence-1, notes]
- id: created
  tx: "0x9ab525eb11e3b55bd6ed9e7c03269568cf8feb4355755b1bdbcf30f0f2154ea7"
  ok: true
  says: "the committee was created and initialized with 17 members in this transaction"
  for: [justification, notes]
- id: same-code-bridge
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000019b48b1113316717b6a3c8d1e5e4a78fa120fa910000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001e2900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001fdb0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5e136800cc8e155fe8472c98b81997f0607b2a4052e9c87ae83ee3c58821e778"
  says: "the bridge's code, its own address zeroed where it stands in it, hashes to this"
  for: [what, evidence-1, justification, action, notes]
- id: same-twin-bridge
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000059665fea2aaaab35b7afddbb5753770d618f34fa0000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001e2900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001fdb0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5e136800cc8e155fe8472c98b81997f0607b2a4052e9c87ae83ee3c58821e778"
  says: "so does the code of the verified contract the source lines are read at: the same code"
  for: [what, evidence-1, justification, action, notes]
- id: same-code-committee
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000063cda4940f5a08786f53103efc8bb86adb625aee00000000000000000000000000000000000000000000000000000000000011bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011e4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000013940000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x6fa43c0bf7d89638021159f9d2fa358c23f87198598faf62e9560a3d33eaa1db"
  says: "the committee's code, its own address zeroed where it stands in it, hashes to this"
  for: [what, evidence-2, notes]
- id: same-twin-committee
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000001757944e10325e8f44e8cff4974dcc3857411b3700000000000000000000000000000000000000000000000000000000000011bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011e4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000013940000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x6fa43c0bf7d89638021159f9d2fa358c23f87198598faf62e9560a3d33eaa1db"
  says: "so does the code of the verified contract the source lines are read at: the same code"
  for: [what, evidence-2, notes]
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
  for: [notes]
- id: usdt-decimals
  call: "0x01683e3dbc127f4140f9ddf01ab22ba2a798cb5a"
  fn: "tokenSuiDecimalOf(uint64)(uint8)"
  args: [4]
  is: 9
  says: "the config gives USDT nine decimals on Sui, more than its six here, so its transfers revert"
  for: [notes]
- id: config
  call: "0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871"
  fn: "config()(address)"
  is: "0x01683e3dbc127f4140f9ddf01ab22ba2a798cb5a"
  says: "the config of this set; it is set, so initializeConfig is closed"
  for: [notes]
- id: deposit
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  data: "0x9449ebd20000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111"
  from: "0x28c6c06298d514db089934071355e5743bf21d60"
  value: 1000000000000000
  is: "0x"
  says: "an ordinary account can deposit ETH at the block"
  for: [what, notes]
- id: forged-release
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  data: "0xbeb0d55c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041d3811797500035ccabb383e95efa17c60bf09eda739b8ea052b70dd357e11f02658969f9ef9e50658b975d6938ad4d09b101cc32fd343c0439e85bbaf5a88d8e01000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000492058b4eb690bdcea24184b050c9aaffbbd7ea96fb6c7a15ed024141d6f1cf904e80a1400000000000000000000000000000000000beef000000000000000020000000005f5e10000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871": {"stateDiff": {"0xbd28d2386d8c85723040342425cf368448a6f139a4e2a8d568f367849ee447e9": "0x0000000000000000000000000000000000000000000000000000000000000d06"}}, "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2": {"stateDiff": {"0x4a7da29050ec7a0a432f604b65c14a2379cc35d38b16401ab652af88edd4694d": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"}}}
  is: "0x"
  says: "with 1 WETH in the vault, an ETH transfer signed by one test key given 3,334 stake units pays out, sent by a stranger"
  for: [what, evidence-3, notes]
- id: forged-short
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  data: "0xbeb0d55c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041d3811797500035ccabb383e95efa17c60bf09eda739b8ea052b70dd357e11f02658969f9ef9e50658b975d6938ad4d09b101cc32fd343c0439e85bbaf5a88d8e01000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000492058b4eb690bdcea24184b050c9aaffbbd7ea96fb6c7a15ed024141d6f1cf904e80a1400000000000000000000000000000000000beef000000000000000020000000005f5e10000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871": {"stateDiff": {"0xbd28d2386d8c85723040342425cf368448a6f139a4e2a8d568f367849ee447e9": "0x0000000000000000000000000000000000000000000000000000000000000d05"}}, "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2": {"stateDiff": {"0x4a7da29050ec7a0a432f604b65c14a2379cc35d38b16401ab652af88edd4694d": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"}}}
  reverts_with: "Insufficient stake amount"
  says: "with 3,333 units the same transfer is refused"
  for: [evidence-3, notes]
- id: forged-refused
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  data: "0xbeb0d55c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041d3811797500035ccabb383e95efa17c60bf09eda739b8ea052b70dd357e11f02658969f9ef9e50658b975d6938ad4d09b101cc32fd343c0439e85bbaf5a88d8e01000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000492058b4eb690bdcea24184b050c9aaffbbd7ea96fb6c7a15ed024141d6f1cf904e80a1400000000000000000000000000000000000beef000000000000000020000000005f5e10000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2": {"stateDiff": {"0x4a7da29050ec7a0a432f604b65c14a2379cc35d38b16401ab652af88edd4694d": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"}}}
  reverts_with: "Signer has no stake"
  says: "with the real committee the same transfer is refused"
  for: [evidence-3, notes]
- id: upgrade-runs
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  data: "0xfa72a6d0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000410380757d1f1144c8f971ece209bb324cbbd0817ba12a9c989a375c7ed7c79a1505b9566ef57345d0c42b12053664568a594f96bb909db7ae3ce8df0b540f1fac0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000084f1dc6301254b46297479b08d3a8277a94b98cd00000000000000000000000019b48b1113316717b6a3c8d1e5e4a78fa120fa9100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871": {"stateDiff": {"0xbd28d2386d8c85723040342425cf368448a6f139a4e2a8d568f367849ee447e9": "0x0000000000000000000000000000000000000000000000000000000000001389"}}}
  is: "0x"
  says: "with a test key given 5,001 stake units, an upgrade of the bridge that it signed goes through"
  for: [justification, action, notes]
- id: upgrade-short
  call: "0x84f1dc6301254b46297479b08d3a8277a94b98cd"
  data: "0xfa72a6d0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000410380757d1f1144c8f971ece209bb324cbbd0817ba12a9c989a375c7ed7c79a1505b9566ef57345d0c42b12053664568a594f96bb909db7ae3ce8df0b540f1fac0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000084f1dc6301254b46297479b08d3a8277a94b98cd00000000000000000000000019b48b1113316717b6a3c8d1e5e4a78fa120fa9100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xf0df5b68ec4d28d67dcefc0e85d57d3bb20ef871": {"stateDiff": {"0xbd28d2386d8c85723040342425cf368448a6f139a4e2a8d568f367849ee447e9": "0x0000000000000000000000000000000000000000000000000000000000001388"}}}
  reverts_with: "Insufficient stake amount"
  says: "with 5,000 units the same upgrade is refused"
  for: [justification, action, notes]
- id: created-members
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4cfcc6e4e3ccbf0499ecdc9a2664bfddad4296e2/reading-6281/members.txt"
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge pays its vault on committee ECDSA stake 3,334 (4 of 17); upgrade only via upgradeWithSignatures (5,001 passes, 5,000 refused); forged-release pays out; MEDIUM like the restart set; usd 0."
  claims: "cd7a990beb14574e50179191e46c236e7bc422d8a86befaf11ebc5b86f9eabea"
related: []
---

## What happens

This third Sui bridge pays transfers from Sui out of its vault, which is empty but takes ETH deposits. It pays on ECDSA signatures of its own 17-member committee worth 3,334 of 9,703 stake units, at least 4 members. A quantum computer that recovers those keys can release any ETH deposited.

## Evidence

- In the [verified source](https://sourcify.dev/#/lookup/0x59665fea2aaaab35b7afddbb5753770d618f34fa) of the same code, a transfer runs only after the committee verifies its signatures, then the vault pays the signed recipient.
- The [committee](https://routescan.io/address/0x1757944e10325e8f44e8cff4974dcc3857411b37#code) recovers each signature with ECDSA and needs 3,334 stake units.
- With 1 WETH in the [vault](https://etherscan.io/address/0x9008343c8ab905118ee7e9cfbd5d28557966ab3a), an ETH transfer signed by one test key given that stake pays out at the block; with the real committee it is refused.

## Reviewer notes

### Mechanism

transferBridgedTokensWithSignatures (SuiBridge.sol 55-103) runs the verifyMessageAndSignatures modifier (61), which calls the committee's verifySignatures (MessageVerifier.sol 41). The committee 0xf0df…f871 recovers each signature with ECDSA.tryRecover, adds the stake of members not blocklisted and requires the type's threshold. The bridge then has its vault 0x9008…ab3a pay the recipient. The bridge runs 0x19b4…fa91, the same code as the verified SuiBridge 0x5966…34fa but for its own address, and the committee likewise. The EIP-1967 admin slot is empty; upgrades are UUPS, authorised only by upgradeWithSignatures (5,001 units), and none has run. Rated MEDIUM at step 3: the fix is an upgrade that several members sign.

### Checks

- Its deployer made it at blocks 22,266,145 to 22,266,157 with a wrong setting: the config gives USDC and USDT nine Sui decimals, so their transfers revert (`usdc-decimals`, `usdt-decimals`). About half an hour later the same account deployed the restart set, 0x06b9…59ba, with six. Nobody has called this bridge since. The census ruled it in use (#6281): it is initialized, not paused, takes ETH deposits (`deposit`) and releases on the committee's signatures.
- Members: the creation transaction names 17, with 9,703 units (s01-s17), the same keys and stakes as the restart set's committee. A transfer takes at least 4 of them (3,936 units), an upgrade at least 6 (5,582).
- Path: the ETH release was run with 1 WETH written to the empty vault, from an unrelated account (`forged-release`); it needs 3,334 units (`forged-short`).
- Value: the bridge, the committee and the vault hold nothing at the block.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26438999 and filed for #6281: the census ruled that the set is in use.
