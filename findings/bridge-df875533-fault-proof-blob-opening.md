---
id: bridge-df875533-fault-proof-blob-opening
format: 2
title: "Chain 4663's bridge loses its ETH if a forged blob opening wins a dispute"
status: confirmed
severity: MEDIUM
justification: "A forged blob opening takes the ETH; the owner's Safe can switch the prover, but a blob-free one must be built."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdf8755334ce7a73ccf6b581c02ea649ae3e864b3"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf8755334ce7a73ccf6b581c02ea649ae3e864b3#code
  proxy_of: "0xc678f7b95a7d1f77c6024c0086301d21402854b1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1232813bdd40aa9d53066a880de78a4be70b90fd"
value:
  usd: 369910231
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the rollup owner set a challenge manager whose prover reads no blob, or upgrade the inbox to refuse blob batches."
evidence_level: executed
checks:
- id: "outbox"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "outbox()(address)"
  is: "0xf0ce991ea4a0d2400a4ab49b20ae333f6dce3de9"
  says: "the rollup writes the states it confirms to this outbox"
  for: [what, notes]
- id: "challenge-manager"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "challengeManager()(address)"
  is: "0x6f38fc91105fc9a43931dca33450ab3315e3d4fa"
  says: "the rollup settles disputes in this contract"
  for: [what, notes, evidence-2]
- id: "proof-entry"
  call: "0x6f38fc91105fc9a43931dca33450ab3315e3d4fa"
  fn: "oneStepProofEntry()(address)"
  is: "0x5087a6fd526efd5c6770d94d0c325de0e2a2c44d"
  says: "the dispute's last step is judged by this contract"
  for: [what, notes, evidence-2]
- id: "prover"
  call: "0x5087a6fd526efd5c6770d94d0c325de0e2a2c44d"
  fn: "proverHostIo()(address)"
  is: "0xe1aafafbde42f043495b39d1a15a58e91c894fbf"
  says: "which reads blob words through this prover"
  for: [what, notes, evidence-2]
- id: "blob-word"
  source: "0xe1aafafbde42f043495b39d1a15a58e91c894fbf"
  file: src/osp/OneStepProverHostIo.sol
  line: 196
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, notes, evidence-2]
- id: "proof-open-to-all"
  source: "0xcaaa9332f940362aeaaadd1b0a59c229c4fd8f79"
  file: "src/challengeV2/EdgeChallengeManager.sol"
  line: 394
  has: "function confirmEdgeByOneStepProof("
  says: "anyone may submit the last step of a dispute"
  for: [notes]
- id: "first-proof-wins"
  source: "0xcaaa9332f940362aeaaadd1b0a59c229c4fd8f79"
  file: "src/challengeV2/libraries/EdgeChallengeManagerLib.sol"
  line: 632
  has: "revert RivalEdgeConfirmed(edgeId, confirmedRivalId);"
  says: "once one side of a step is confirmed, the other cannot be"
  for: [notes]
- id: "dispute-gate"
  source: "0xcaaa9332f940362aeaaadd1b0a59c229c4fd8f79"
  file: "src/challengeV2/EdgeChallengeManager.sol"
  line: 204
  has: "if (whitelistEnabled && !assertionChain.isValidator(msg.sender)) {"
  says: "only a listed validator may open a dispute"
  for: [notes]
- id: "gate-on"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "only listed validators may post a state"
  for: [what, notes]
- id: "validator-1"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "isValidator(address)(bool)"
  args: ["0xa0a1d8cd6f867a583a39232a477ff231afd8ec4c"]
  is: true
  says: "0xa0a1d8cd is a listed validator"
  for: [what, notes]
- id: "validator-1-code"
  code: "0xa0a1d8cd6f867a583a39232a477ff231afd8ec4c"
  is: "empty"
  says: "that validator has no code, so its key is ECDSA"
  for: [what, notes]
- id: "validator-2"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "isValidator(address)(bool)"
  args: ["0x992d8d50548fcccaf11147a9a692c496011c8aa0"]
  is: true
  says: "0x992d8d50 is a listed validator"
  for: [what, notes]
- id: "validator-2-code"
  code: "0x992d8d50548fcccaf11147a9a692c496011c8aa0"
  is: "empty"
  says: "that validator has no code, so its key is ECDSA"
  for: [what, notes]
- id: "confirm-period"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "confirmPeriodBlocks()(uint64)"
  is: 45818
  says: "a posted state waits 45,818 blocks, about 6.4 days"
  for: [notes]
- id: "idle-limit"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "validatorAfkBlocks()(uint64)"
  is: 201600
  says: "if the validators stay idle for 201,600 blocks, the list can be lifted"
  for: [notes]
- id: "grace"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "challengeGracePeriodBlocks()(uint64)"
  is: 14400
  says: "a state that won a dispute waits 14,400 more blocks"
  for: [notes]
- id: "send-root"
  source: "0xab7a44ce7e66963d2116dce74ab63eef88266c82"
  file: "src/rollup/RollupCore.sol"
  line: 297
  has: "outbox.updateSendRoot(sendRoot, blockHash);"
  says: "confirming a state writes its withdrawals root to the outbox"
  for: [what, notes]
- id: "blob-batch"
  tx: "0xa9654e8f46a1bd453b7432b9ee28b5361f279f66ba88bada0b5a985c17d5c2f1"
  to: "0xbd0d173eeb87d57a09521c24388a12789f33ba96"
  ok: true
  says: "the chain posted a batch as three blobs two blocks before the block"
  for: [what, notes, evidence-3]
- id: "batch-poster"
  call: "0xbd0d173eeb87d57a09521c24388a12789f33ba96"
  fn: "isBatchPoster(address)(bool)"
  args: ["0xdaa526086787d9debe1d7f3ffdb1fe50cf8687f4"]
  is: true
  says: "the sender of that batch is the chain's batch poster"
  for: [justification, action, notes]
- id: "calldata-batch"
  selector: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  fn: addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)
  says: "that implementation takes a batch poster's batch as calldata: blobs can stop with no contract change"
  for: [justification, action, notes]
- id: "switch"
  call: "0x552603b4bc1f5e896af2854548d6380f45f1b4bf"
  data: "0xbca8c7b500000000000000000000000023a19d23e89166adedbdcb432518ab01e4272d9400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000024b7626e73000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  from: "0x7ae50886c7ea0394613aa7dcc287a5c9650784b6"
  is: "0x"
  says: "the team's Safe can name another dispute contract in one call"
  for: [notes, evidence-3]
- id: "safe-threshold"
  call: "0x7ae50886c7ea0394613aa7dcc287a5c9650784b6"
  fn: "getThreshold()(uint256)"
  is: 7
  says: "that Safe acts on seven signatures"
  for: [notes, evidence-3]
- id: "no-root"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f0ce991ea4a0d2400a4ab49b20ae333f6dce3de900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000066408635a9500000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000008000000000000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000323bb2b2cc30c97dfc58000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000248730d7c8f7045b29b117a84a4602066ba39cc9a26c99051b4ddb3b5ecb55a8d22577c13700000000000000000000000000000000000000000000000000000000"
  says: "with no such state confirmed, the outbox refuses the withdrawal"
  for: [notes]
- id: "payout"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000740000000000000000000000000f0ce991ea4a0d2400a4ab49b20ae333f6dce3de900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000066408635a9500000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000008000000000000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000323bb2b2cc30c97dfc58000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000323bb2b2cc30c97dfc58"
  override: {"0xf0ce991ea4a0d2400a4ab49b20ae333f6dce3de9": {"stateDiff": {"0xa23144763dfec2b82e75765cef6dff251aacad58900188c3c1ab6eac3cc17579": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "once a false state is confirmed, one withdrawal takes all 237,219.56 ETH from the bridge"
  for: [what, notes, evidence-1, justification, whose]
- id: "eth-held"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdf8755334ce7a73ccf6b581c02ea649ae3e864b3"]
  is: 237219558622625640873048
  says: "the bridge holds 237,219.56 ETH"
  for: [what, notes, evidence-1, whose]
- id: "pays"
  source: "0xc678f7b95a7d1f77c6024c0086301d21402854b1"
  file: "src/bridge/Bridge.sol"
  line: 50
  has: "(success, returnData) = to.call{value: value}(data);"
  says: "the bridge sends the withdrawal's ETH"
  for: [what, notes, evidence-1]
- id: "allowed-outbox"
  call: "0xdf8755334ce7a73ccf6b581c02ea649ae3e864b3"
  fn: "allowedOutboxes(address)(bool)"
  args: ["0xf0ce991ea4a0d2400a4ab49b20ae333f6dce3de9"]
  is: true
  says: "the bridge obeys that outbox"
  for: [what, notes, evidence-1]
- id: "validators"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "getValidators()(address[])"
  is: ["0xa0a1d8cd6f867a583a39232a477ff231afd8ec4c", "0x992d8d50548fcccaf11147a9a692c496011c8aa0"]
  says: "the whitelist holds exactly these two validators"
  for: [what, notes]
- id: "afk-removes"
  source: "0xedc23dfc7d1e57ec07ea5ff7419634dbae08ed2c"
  file: "src/rollup/RollupUserLogic.sol"
  lines: [64, 67]
  has: "require(_validatorIsAfk(), \"VALIDATOR_NOT_AFK\");"
  says: "anyone may lift the validator whitelist once the validators are idle for 201,600 blocks"
  for: [notes]
- id: "owner"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "owner()(address)"
  is: "0x552603b4bc1f5e896af2854548d6380f45f1b4bf"
  says: "the rollup's owner is the UpgradeExecutor 0x552603b4"
  for: [notes]
- id: "safe-owners"
  call: "0x7ae50886c7ea0394613aa7dcc287a5c9650784b6"
  fn: "getOwners()(address[])"
  is: ["0x640bf0b6b8706f35195d6491cbe347c01b967393", "0x7957e74a59af4404f64b454cdfaf08f7047021dd", "0x0fc5c64074641e677fb86bce80303a2ee64344ac", "0x54fafc2728569b9f6099613482bbc8e47b61e477", "0xb89c85be593e6a8f7e35ac481b5f75fc4036f31c", "0x29631c2da9ab1c0ca1935a463842a9484e34fa17", "0x2584fd737d35be395aa979b18602d0de65f38b2c", "0xe94acaa305ce4df3862585ad0b8ed05c8c808d6a"]
  says: "the Safe has eight owners and acts on seven signatures"
  for: [notes, evidence-3]
- id: "timelock-role"
  call: "0x552603b4bc1f5e896af2854548d6380f45f1b4bf"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xe1e825d15192457d05a251715c3e2cab0f8cf465"]
  is: true
  says: "a timelock also holds the executor role"
  for: [notes]
- id: "timelock-delay"
  call: "0xe1e825d15192457d05a251715c3e2cab0f8cf465"
  fn: "getMinDelay()(uint256)"
  is: 604800
  says: "that timelock waits seven days"
  for: [notes]
- id: "pause-call"
  call: "0x552603b4bc1f5e896af2854548d6380f45f1b4bf"
  data: "0xbca8c7b500000000000000000000000023a19d23e89166adedbdcb432518ab01e4272d94000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000048456cb5900000000000000000000000000000000000000000000000000000000"
  from: "0x7ae50886c7ea0394613aa7dcc287a5c9650784b6"
  is: "0x"
  says: "the Safe can pause the rollup in one call"
  for: [notes, evidence-3]
- id: "inbox"
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: "sequencerInbox()(address)"
  is: "0xbd0d173eeb87d57a09521c24388a12789f33ba96"
  says: "the rollup takes its batches through this inbox"
  for: [notes]
- id: "blob-gate"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [361, 369]
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "a blob batch is accepted only from a listed batch poster"
  for: [notes, justification]
- id: "inbox-owner"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [108, 116]
  has: "if (msg.sender != rollup.owner()) revert NotOwner(msg.sender, rollup.owner());"
  says: "only the rollup owner may change the inbox settings"
  for: [notes]
- id: "set-max-time"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [813, 815]
  has: "function setMaxTimeVariation("
  says: "the owner's setter for time bounds"
  for: [notes]
- id: "set-poster"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [822, 825]
  has: "function setIsBatchPoster("
  says: "the owner's setter for one batch poster"
  for: [notes]
- id: "set-keyset"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [832, 834]
  has: "function setValidKeyset("
  says: "the owner's setter for data-availability keysets"
  for: [notes]
- id: "invalidate-keyset"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [851, 853]
  has: "function invalidateKeysetHash("
  says: "the owner's setter that invalidates a keyset"
  for: [notes]
- id: "set-sequencer"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [864, 867]
  has: "function setIsSequencer("
  says: "the owner's setter for the sequencer flag"
  for: [notes]
- id: "set-poster-manager"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [874, 876]
  has: "function setBatchPosterManager("
  says: "the owner's setter for the poster manager"
  for: [notes]
- id: "set-fee-pricer"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [883, 885]
  has: "function setFeeTokenPricer("
  says: "the owner's setter for the fee pricer"
  for: [notes]
- id: "set-buffer"
  source: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  file: "src/bridge/SequencerInbox.sol"
  lines: [895, 897]
  has: "function setBufferConfig("
  says: "the owner's setter for the delay buffer"
  for: [notes]
- id: "poster-code"
  code: "0xdaa526086787d9debe1d7f3ffdb1fe50cf8687f4"
  is: "empty"
  says: "the batch poster is a plain account, so its key is ECDSA"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae58-076c-724a-bb52-f7110422ce93, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the two validators, 201,600-block AFK lift, rollup owner, 7-of-8 Safe, 7-day timelock and pause call re-read, with the simulated 237,219.56 ETH payout."
  claims: "d82e9f54315d965ea572ccc205696734326f73a5d12b203ff3dad8098ce021f3"
- who: "skylenet:T-01a2ae58-076c-724a-bb52-f7110422ce93, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: validators, dispute delays, blob gate and inbox setters, owner Safe and timelock, and the simulated 237,219.56 ETH payout re-read at the block."
  claims: "28819f490a86b4401fb83dbe827bf0eeb612cb86c4ebb63e076b55001e434ceb"
related: []
---

## What happens

This bridge pays chain 4663's withdrawals from states its rollup confirms. A dispute over a state can turn on one word of blob data, proven by a KZG opening. With the setup secret, a validator's key and a batch poster's key, a quantum attacker forges a word and takes all 237,219 ETH.

## Evidence

- The [bridge](https://etherscan.io/address/0xc678f7b95a7d1f77c6024c0086301d21402854b1#code) sends ETH when the outbox says so, and the outbox pays any withdrawal in a confirmed state. It holds [237,219.56 ETH](https://etherscan.io/address/0xdf8755334ce7a73ccf6b581c02ea649ae3e864b3).
- A dispute's last step reads blob data through a [prover](https://etherscan.io/address/0xe1aafafbde42f043495b39d1a15a58e91c894fbf#code) that accepts a word once precompile 0x0a accepts its KZG proof.
- The chain [posts its batches as blobs](https://etherscan.io/tx/0xa9654e8f46a1bd453b7432b9ee28b5361f279f66ba88bada0b5a985c17d5c2f1). A [7-signature Safe](https://etherscan.io/address/0x7ae50886c7ea0394613aa7dcc287a5c9650784b6) can switch the dispute contract without delay.

## Reviewer notes

### Mechanism

The rollup 0x23a19d23 confirms a state after 45,818 blocks (6.4 days) and writes its root to the outbox 0xf0ce991e, which makes the bridge pay. Only two listed validators, both plain accounts, may post a state or open a dispute, so the attacker needs one of their keys; the list lifts if they stay idle for 201,600 blocks. It posts a false state. When the other validator disputes it, the dispute narrows to one machine step, and the attacker makes that step a read of a blob word. The prover 0xe1aafafb takes the word from a KZG opening, which the setup's secret forges for any value. Anyone may submit the last proof, and the first side proven wins; an honest validator that proves the true word first blocks the forger. The winner waits 14,400 more blocks (2 days). No amount is capped. The batch poster 0xdaa52608 is a plain account, so a forger with its key can post a blob batch of its own. Who can stop it: the owner 0x552603b4 acts for a 7-of-8 Safe at once, a timelock after 7 days; it can pause the rollup or name another dispute contract (setChallengeManager). The inbox 0xbd0d173e takes a blob batch from any listed batch poster; its owner-callable setters (time bounds, posters, keysets, sequencer, poster manager, fee pricer, buffer config) do not refuse them. Rated MEDIUM (R1/R2, the owner, 2026-12-25; the lead's 19:48 ruling on #5409): calldata is no fix; the owner's switch or inbox upgrade needs a prover that reads no blob built first.

### Checks

- eth_getCode at block 26,700,000: 2,201 bytes; EIP-1967 implementation 0xc678f7b95a7d1f77c6024c0086301d21402854b1, admin 0x1232813bdd40aa9d53066a880de78a4be70b90fd; Sourcify verified both (Bridge, TransparentUpgradeableProxy).
- value at block 26,700,000: 237,219.56 ETH + 0 priced tokens = $369,910,231.
- Full dispute on a fork of block 26,700,000: validator 0x992d8d50's key and one forged blob opening confirmed a false state after 45,818 and 14,400 blocks (8 days), and the bridge paid all 237,219.56 ETH. Refused: the real precompile, an account off the list, and the forged step after the true word was proven. A pause by the owner's executor 0x552603b4 stopped it. Limits: a stand-in accepts any opening, shortened proof trees, pending states confirmed, pre-Prague rules.
- The gateway 0x85001cc4 pays on the same states (its own card); the prover's card onestepproverhostio-e1aafafb covers the same money. contract.project is empty: neither source nor chain names a team.

### History

- 2026-12-25: scaffolded at block 26700000.
- 2026-12-25: judgment written for #5394; payouts simulated at the card's block.
- 2026-12-25: full dispute run on a fork by parithosh:01a257b2-46d3 (#5394).
- 2026-12-25: confirmed for #5394: the validator list, Safe owners, timelock delay and pause call re-read; checks added.
- 2026-12-25: re-rated MEDIUM by the lead's 19:48 ruling on #5409: calldata is no fix; the owner's Safe can switch the challenge manager or upgrade the inbox, given a blob-free prover.
