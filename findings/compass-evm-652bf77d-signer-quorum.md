---
id: compass-evm-652bf77d-signer-quorum
format: 2
title: Compass bridge releases tokens on validators' ECDSA keys
status: confirmed
severity: CRITICAL
justification: Forged validator keys release tokens and run calls; nobody can change the check, and the validators' payout isn't a fix.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  name: CompassEVM
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have 12 or more of the 25 validators send what it holds to a bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 105
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: each signature is recovered with ecrecover and compared with the validator address
  for:
  - evidence-1
- id: check
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 110
  - 120
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: a mismatched signature reverts and matching signatures add validator power
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 13
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530'
  says: the power threshold is 2,863,311,530, two thirds of 2^32
  for:
  - evidence-1
  - what
- id: power
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 120
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: the signatures must reach the power threshold or the call reverts
  for:
  - evidence-1
- id: checkpoint
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 155
  has: assert self.last_checkpoint == self.make_checkpoint(consensus.valset), "Incorrect Checkpoint"
  says: the supplied validator set must match the stored checkpoint
  for:
  - evidence-2
- id: update
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 141
  - 164
  has: self.check_validator_signatures(consensus, new_checkpoint)
  says: update_valset installs a new set only on signatures of the current set
  for:
  - evidence-2
  - justification
  - action
- id: anyone
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 137
  has: must supply valid signatures of constant_powerThreshold
  says: the code states that a caller needs only valid signatures
  for:
  - evidence-2
  - what
- id: checkpoint-write
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 159
  - 160
  has: self.last_checkpoint = new_checkpoint
  says: update_valset writes the new checkpoint only after the current set's signatures pass
  for:
  - evidence-2
- id: batch
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 195
  - 215
  has: 'def submit_batch(consensus: Consensus, token: address, args: TokenSendArgs, batch_id: uint256, deadline: uint256):'
  says: users or relayers send the signed batch to this external function
  for:
  - what
- id: batch-pay
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 211
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "Tr fail"
  says: a signed batch transfers tokens to the receivers named in it
  for:
  - what
- id: logic
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 168
  - 183
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_logic_call runs its logic call only after the validator signature check
  for:
  - what
- id: title
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 5
  has: '@title Compass-EVM'
  says: the verified source titles the contract Compass-EVM; the identifier drops the hyphen
  for:
  - name
- id: owner-absent
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: owner()(address)
  reverts: 'true'
  says: the contract has no owner function
  for:
  - what
  - justification
- id: valset-id
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: last_valset_id()(uint256)
  is: 812
  says: the last validator set id at the block is 812
  for:
  - evidence-3
  - what
- id: event-id
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: last_event_id()(uint256)
  is: 550
  says: the last event id at the block is 550
  for:
  - evidence-3
  - what
- id: cp
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: last_checkpoint()(bytes32)
  is: '0xc45d5ffda2dc40b6fe3b1f97f2b308c6d3a1b5f43446a6cd45ebab4d0a0550aa'
  says: the stored checkpoint is set at the block
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  has: 1626ba7e
  absent: 'true'
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: skip
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  has: 'if sig.v != 0:'
  says: a validator that does not sign is skipped, so the others can still reach the threshold
  for:
  - action
  - what
  line: 114
- id: noadmin
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: admin()(address)
  reverts: 'true'
  says: 'admin() reverts: the contract has no admin'
  for:
  - what
  - justification
- id: upd
  tx: '0x3607d266522fb3c4b856bfdf6004aecec67721ab21b10c487ddc37d634e85ab5'
  to: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  ok: 'true'
  says: the last update_valset transaction, mined in June 2024, succeeded
  for:
  - evidence-3
  - what
- id: updlog
  logs: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  topic: '0xb7ca5e46e360950244488bf096bf742a1f63183cf1ee5b3b0c53045b6247bf5b'
  from: 20161683
  to: 20161683
  says: the ValsetUpdated log of that block carries checkpoint 0xc45d..., set 812 and event 550
  for:
  - evidence-3
  - what
  count: 1
  has: c45d5ffda2dc40b6fe3b1f97f2b308c6d3a1b5f43446a6cd45ebab4d0a0550aa
- id: impl-slot
  storage: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - what
  - justification
- id: admin-slot
  storage: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - what
  - justification
- id: noupgrade
  selector: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: upgradeTo(address)
  absent: 'true'
  says: the code has no upgradeTo selector
  for:
  - what
  - justification
- id: noupgrade2
  selector: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: upgradeToAndCall(address,bytes)
  absent: 'true'
  says: the code has no upgradeToAndCall selector
  for:
  - what
  - justification
- id: pay-any
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 211
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "Tr fail"
  says: the signed batch sets the receivers and the amounts, with no cap
  for:
  - justification
  - action
  - notes
- id: pay-all
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  data: '0x0ffc0bdb00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000092000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000003e000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000032c000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf0000000000000000000000006813eb9362372eef6200f3b1dbc3f819671cba690000000000000000000000001eff47bc3a10a45d4b230b5d10e37751fe6aa718000000000000000000000000e1ab8145f7e55dc933d51a18c793f901a3a0b276000000000000000000000000e57bfe9f44b819898f47bf37e5af72a0783e1141000000000000000000000000d41c057fd1c78805aac12b0a94a405c0461a6fbb000000000000000000000000f1f6619b38a98d6de0800f1defc0a6399eb6d30c000000000000000000000000f7edc8fa1ecc32967f827c9043fcae6ba73afa5c0000000000000000000000004cceba2d7d2b4fdce4304d3e09a1fea9fbeb15280000000000000000000000003da8d322cb2435da26e9c9fee670f9fb7fe74e49000000000000000000000000dbc23ae43a150ff8884b02cea117b22d1c3b9796000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000012f895bd0000000000000000000000000000000000000000000000000000000012eeb70d0000000000000000000000000000000000000000000000000000000012d64f8d000000000000000000000000000000000000000000000000000000000f13c843000000000000000000000000000000000000000000000000000000000ebf637a000000000000000000000000000000000000000000000000000000000e6e1691000000000000000000000000000000000000000000000000000000000e33483e000000000000000000000000000000000000000000000000000000000df22d8b000000000000000000000000000000000000000000000000000000000ce3b110000000000000000000000000000000000000000000000000000000000ca25488000000000000000000000000000000000000000000000000000000000ba63fcb000000000000000000000000000000000000000000000000000000000a639c49000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001c17eb1f5179055329a254d110727e7cd5ad64947831874342fafd2269320bdfed68e4b1c52f692155061b7e5e4243c32df60758ca217291c95e6e0b38575799d9000000000000000000000000000000000000000000000000000000000000001b65bec7f992ed83dbc85b5191f917138c9ac202030cb342388c4903e170bf19f6600db9b5eca91718aac43b8f3ddcb474b8125730d782a407714eda0d1642e158000000000000000000000000000000000000000000000000000000000000001bc145db849d7714f299ec75baeb907d63d379620ebea93f2c8f6fb109c881bb184631aac8e0f73908753e199a403da88477ddf97fa367442df63607e09a4bd1ec000000000000000000000000000000000000000000000000000000000000001c470ff5878b36b2e87945a67b2a3e7a982d1a87772917d73f037b1d8f0a892bce4f9d2b451a644cfbf5f7b655a5c129440fec912e961a3a1ef020577c8029417a000000000000000000000000000000000000000000000000000000000000001b841b6694a7382b2f06d4e406d417c35e2f3c35f1c1f0b996fc2f68529d9ff9461df7baf4f37c7f8b2a7f9ebc94933430a71dddd721802a5ed63adde9c92aa148000000000000000000000000000000000000000000000000000000000000001b6d0d07853c9bbf8b3929c1357b8e2260765bacf0cc39c6567967bdff6197765a48a3456b7f7534463ec2122de1cef2d58c8fc085e9781ba6bc113ae496f0fcc9000000000000000000000000000000000000000000000000000000000000001b94d47194b4ca78b13b55459bb5f5d3249fbc97c46f6f4d8502b467ec0443940a16ec816f295c0441de339463f067f9bf2eeeb28d832bf774dcfde10d01019e69000000000000000000000000000000000000000000000000000000000000001c064eadeeb96bd159dcc9128d1824a5e849afcc4f9fba5cb7a9edb2344572a41a2ddc75d5b1841ad23ccca4ba0dafd4138e3d5526e31dab383cd715b4d5438aa5000000000000000000000000000000000000000000000000000000000000001c6ffd2b26de1bf7bbe5f3829ae95def884a7f2c505754061d55daf400f918347f006036ce8c90f9d97059368a96a4e273a94ae9666e7f23fb45916457ae60b655000000000000000000000000000000000000000000000000000000000000001b79a365b569103def44e2d52296fad205ab3df5ee3fc515145c2b0411b8af14747431fd18ce4d39fc0fc0dbbb4acb442c31af905c99396def28d897559d8f8737000000000000000000000000000000000000000000000000000000000000001cbfbe7d4c0491ed824d50956112c675965f357ba5fb13d80b5cc6ffc4655cb7da5ce2b035ea921ead5e123c22def3d58dccc171009fccc94c280b7c9dcbb75144000000000000000000000000000000000000000000000000000000000000001b817babdf38f9306547e1393e4e043ea0c0a34f4737c3eace419306951d8a49d4142f1e440640896a47a68d9126b3ada703d4ce9d078e37c5f96b3b02a9e967fe000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x270e1ecf885e7979bc98f3461a47a91e6fd2a93d3cae3e392730e55d899db4dc'
  says: a batch signed by 12 test validators holding the top 12 powers passes when last_checkpoint holds their set
  for:
  - what
  - justification
  - action
  - notes
- id: pay-real
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  data: '0x0ffc0bdb00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000007e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000720000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000003a0000000000000000000000000000000000000000000000000000000000000032c00000000000000000000000000000000000000000000000000000000000000190000000000000000000000006dc59ee4bdfa2c791229004f29b08f783491a934000000000000000000000000a228292447064d5818bbc80b577c91f5212f9355000000000000000000000000c1009c72cc2519b0dd595c3e500c1293a862aa6a0000000000000000000000001ad90db98da083e117d5f62a1673fc0f3a5930ca000000000000000000000000443266026738061972012e62d5ecd9d98da8b6f400000000000000000000000063f55bc560e981d53e1f5bb3643e3a96d26fc63500000000000000000000000019f5911e4ca69e30449ad6bb71de341f01f118bb000000000000000000000000279fc7c0ebef3328d3899fe73464347a764c5f2c000000000000000000000000ade5f5efeae72102d998f6c496ea59731a70eeb0000000000000000000000000d02e6bd61f5403748e7f0ec413a9058ddab56d4700000000000000000000000043e218f96a567dc26c6e65fcabf1fde26af694440000000000000000000000001f6ef2784cbb2a5011d8cf12356fb5ee3eaef3720000000000000000000000000daabb4ff60423eb1f14cc6731394e098ad51bcb0000000000000000000000003ab643728bd503ae41561b4bfe1d309a17255b8d000000000000000000000000eb784b37365c302c97c9ec8cb0933ce344e6de420000000000000000000000001177806cd88b0bc0ea363bed3c64f8314361b162000000000000000000000000377d23948d41579f2c3ca40308e3bdd53f6da7b2000000000000000000000000cfbbf6341cf13a39ffcaf24b86de09489116783b000000000000000000000000ee21301af1d9562b5cbedf520077ea0a9bc9d53500000000000000000000000014aa448c2c918c4427c5671028b63bc17f6132d5000000000000000000000000bbefe691d2c3bbb835ce2958b453ccd05bdb27a50000000000000000000000007bd1a3270570b65f264895c2f86e631fdc4975450000000000000000000000005dfb155e4e5eeea58f6049c301bf358116298f0e0000000000000000000000003a188de3d16ddee783990dded1b629e95c8242d90000000000000000000000004a89f96fdff3c161937cfbc3e22d2e325612aaec00000000000000000000000000000000000000000000000000000000000000190000000000000000000000000000000000000000000000000000000012f895bd0000000000000000000000000000000000000000000000000000000012eeb70d0000000000000000000000000000000000000000000000000000000012d64f8d000000000000000000000000000000000000000000000000000000000f13c843000000000000000000000000000000000000000000000000000000000ebf637a000000000000000000000000000000000000000000000000000000000e6e1691000000000000000000000000000000000000000000000000000000000e33483e000000000000000000000000000000000000000000000000000000000df22d8b000000000000000000000000000000000000000000000000000000000ce3b110000000000000000000000000000000000000000000000000000000000ca25488000000000000000000000000000000000000000000000000000000000ba63fcb000000000000000000000000000000000000000000000000000000000a639c490000000000000000000000000000000000000000000000000000000009dff1e500000000000000000000000000000000000000000000000000000000094c35e5000000000000000000000000000000000000000000000000000000000892eb0200000000000000000000000000000000000000000000000000000000086e05f600000000000000000000000000000000000000000000000000000000072a62aa00000000000000000000000000000000000000000000000000000000070195af00000000000000000000000000000000000000000000000000000000061e05c300000000000000000000000000000000000000000000000000000000056d871c0000000000000000000000000000000000000000000000000000000005440e3000000000000000000000000000000000000000000000000000000000041a1c730000000000000000000000000000000000000000000000000000000003fdbb8f0000000000000000000000000000000000000000000000000000000002221c400000000000000000000000000000000000000000000000000000000001e9296d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient Power
  says: an unsigned batch over the stored 25-validator set reverts Insufficient Power
  for:
  - what
  - justification
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Checks hold: set 812 has 25 validators whose powers reach the threshold; no proxy or owner; last update June 2024; 0 ETH and no priced token held.'
  claims: 84364b238ba9420d3a5e611ea97795dacef3dffd5eae440fd55fe33ae48094ca
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 25 validators, top 12 reach the threshold; a batch signed by 12 test validators passes and the stored set reverts unsigned; rated HIGH."
  claims: "22f8e0286976afa9cbe1d17ea875d86e8ea54113cd5f0167a5a2b91c4f963b40"
- who: "skylenet:T-01a2aca1-578f-77c1-9bc8-b12b279626e9, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 25 validators, top 12 reach the threshold; no owner, admin or upgrade; a batch by 12 test validators passes and the stored set reverts unsigned"
  claims: "dfb87a3b023aaacd225a4f619b4d905984e1d2b5bc20aca19f24f16c83dcdad0"
- who: "skylenet:T-01a2acd2-5a17-7158-8b52-a99a52c26cc1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block 26,700,000: 12 of 25 validators' ecrecover signatures pass the threshold; no owner, admin or upgrade; CRITICAL under R1/R2."
  claims: "dfb87a3b023aaacd225a4f619b4d905984e1d2b5bc20aca19f24f16c83dcdad0"
related:
- compass-evm-652bf77d-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens and runs calls when validators with two thirds of the power sign with ECDSA. Its 25 validators can sign a batch of the whole balance to any address; the top 12 reach the threshold. A quantum attacker who derives enough keys can take what it holds and install its own set.

## Evidence

- [verify_signature](https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code) compares each ECDSA recovery with the validator at its index; power must reach 2,863,311,530.
- [update_valset](https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code) replaces the set only on the current set's signatures; it is not a proxy and has no owner.
- The [last update](https://etherscan.io/tx/0x3607d266522fb3c4b856bfdf6004aecec67721ab21b10c487ddc37d634e85ab5) installed set 812 with 25 validators whose powers can reach the threshold.

## Reviewer notes

### Mechanism

verify_signature (103-105) hashes with the eth_sign prefix and compares ecrecover's answer with the expected validator. check_validator_signatures (110-120) walks the list, skips v = 0 entries, requires each signing validator's signature and sums powers until POWER_THRESHOLD (2,863,311,530, two thirds of 2^32). submit_logic_call (169-183) checks the deadline and message_id_used, the checkpoint and signatures, then makes the call; submit_batch (196-215) checks the deadline, last_batch_id[token] < batch_id and matching receiver and amount lengths, compares the checkpoint, checks signatures, then transfers tokens to the receivers and amounts the signed batch names, with no cap. update_valset (142-164) requires new_valset.valset_id > current, the new set's power >= threshold, the current set matching last_checkpoint and the current set's signatures over the new checkpoint, then stores the checkpoint and increments last_event_id. The signed calls do not check msg.sender. No owner, admin or upgrade; last_checkpoint is written only in __init__ and update_valset. At the block last_valset_id is 812, last_checkpoint is 0xc45d5ffda2dc40b6fe3b1f97f2b308c6d3a1b5f43446a6cd45ebab4d0a0550aa, last_event_id is 550; the set is the 25 validators of the June 2024 update, powers summing 4,294,967,283; their top 12 sum 2,964,600,346, above the threshold, so 12 must sign. A batch signed by 12 test validators holding those top 12 powers passes when last_checkpoint holds their set; an unsigned batch over the stored set reverts Insufficient Power. Users deposit tokens through send_token_to_paloma (186-193); a forger sends a batch to itself. Rated CRITICAL (R1/R2, the owner, 2026-12-25): nobody who administers it can change the check. 12 or more of its 25 validators could sign the whole balance to a new bridge, but the forgeable signers paying out the pool isn't a fix.

### Checks

- eth_getCode at block 26,700,000: 6,309 bytes
- EIP-1967 implementation and admin slots zero; owner() and admin() revert; no upgradeTo or upgradeToAndCall selector; not a proxy
- Sourcify for 0x652bf77d9f1bda15b86894a185e8c22d9c722eb4: verified, name Compass-EVM
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Last update: block 20,161,683, set 812, checkpoint 0xc45d..., event 550; 25 validators, powers sum 4,294,967,283
- Ruled out: a way to pass the check without the keys; no ERC-1271.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.
- 2026-12-25: re-rated CRITICAL to HIGH (step 3, the lead's ruling on live signers on #5187): 12 of 25 validators must act to sign a batch of the whole balance to any address; the code itself cannot change.
- 2026-12-25: re-rated HIGH to CRITICAL (R1/R2, the owner, 2026-12-25): the signers paying out the pool is not a fix.
