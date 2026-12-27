---
id: axelarauthweighted-3d3c73e9-operator-quorum
format: 2
title: Forged operator signatures release the tokens locked in Axelar's gateway
status: confirmed
severity: HIGH
justification: "Forged operator keys pay out the gateway's tokens; any fix must pass on the same 32 operators' signatures."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  name: AxelarAuthWeighted
  project: axelar
  code: verified
  code_url: https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f4495243837681061c4743b74b3eedf548d56a5'
value:
  usd: 78654828
  whose: users
  basis: escrow
activity:
  txs_90d: 5752
impact: funds-loss
action: Upgrade the gateway through governance to an auth module that checks post-quantum signatures from the Axelar
  operators.
evidence_level: executed
checks:
- id: authmod
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: authModule()(address)
  is: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  says: the gateway's auth module at the block is this address
  for:
  - evidence-3
  - what
- id: owner
  call: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  fn: owner()(address)
  is: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  says: the gateway owns this module
  for:
  - notes
- id: impl
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: implementation()(address)
  is: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  says: the gateway runs implementation 0x16c22cbd
  for:
  - notes
- id: validate
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  line: 519
  has: bool allowOperatorshipTransfer = IAxelarAuth(authModule).validateProof(messageHash, proof);
  says: execute asks the auth module to validate the proof of every command batch
  for:
  - what
- id: cmds
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  lines:
  - 543
  - 557
  has: commandSelector = AxelarGateway.mintToken.selector;
  says: a validated batch runs deployToken, mintToken, approveContractCall(WithMint), burnToken and transferOperatorship
    commands
  for:
  - what
- id: rotcmd
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  lines:
  - 553
  - 557
  has: if (!allowOperatorshipTransfer) continue;
  says: an operator change runs when the batch is signed by the current operator set
  for:
  - what
- id: mint
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  line: 747
  has: IERC20(tokenAddress).safeTransfer(account, amount);
  says: mintToken pays an External token out of the gateway's own balance
  for:
  - justification
  - what
  - whose
- id: limit
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  lines:
  - 864
  - 865
  has: if (limit > 0 && amount > limit) revert ExceedMintLimit(symbol);
  says: a mint limit of zero sets no cap
  for:
  - evidence-2
- id: lock
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  line: 774
  has: IERC20(tokenAddress).safeTransferFrom(sender, address(this), amount);
  says: External tokens a user sends across are locked in the gateway
  for:
  - whose
- id: immutable
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  line: 85
  has: address public immutable authModule;
  says: the auth module is fixed in the gateway implementation
  for:
  - action
  - evidence-3
  - justification
- id: upgrade
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  lines:
  - 435
  - 439
  has: external override onlyGovernance {
  says: only governance can upgrade the gateway implementation
  for:
  - action
  - evidence-3
  - justification
- id: nopause
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  line: 512
  has: function execute(bytes calldata input) external override {
  says: execute has no pause modifier
  for:
  - notes
- id: gov
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: governance()(address)
  is: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  says: the gateway's governance is AxelarServiceGovernance
  for:
  - action
  - evidence-3
  - justification
- id: govtx
  tx: '0x412a5698beb96a03e4927b8cbedf35e3399699e0312a9d3b2bbaeab4dc1fd169'
  to: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  ok: true
  says: governance's operator executed the proposal that upgraded the gateway and switched it to this module (block
    26,395,170)
  for:
  - action
  - evidence-3
- id: oldmod
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: authModule()(address)
  at: 26395160
  is: '0xe3b83f79fbf01b25659f8a814945ab82186a8ad0'
  says: ten blocks before that transaction the gateway used the previous auth module
  for:
  - evidence-3
- id: govgate
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/executable/AxelarExecutable.sol
  line: 46
  has: if (!gateway().validateContractCall(commandId, sourceChain, sourceAddress, payloadHash))
  says: governance proposals arrive as contract calls the gateway approved
  for:
  - notes
- id: timelock
  call: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  fn: minimumTimeLockDelay()(uint256)
  is: 259200
  says: governance timelock proposals wait at least 3 days
  for:
  - notes
- id: paused
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - notes
- id: recover
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 105
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 107
  has: signer != operators[operatorIndex]
  says: the recovered address is matched against the operator list of the proof
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  lines:
  - 111
  - 113
  has: if (weight >= threshold) return;
  says: the matched operators' weights must reach the threshold
  for:
  - evidence-1
  - what
- id: epoch
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 40
  has: if (operatorsEpoch == 0 || epoch - operatorsEpoch >= OLD_KEY_RETENTION) revert InvalidOperators();
  says: the operator list must be one of the stored sets, no more than 15 rotations old
  for:
  - notes
- id: retention
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 14
  has: uint256 internal constant OLD_KEY_RETENTION = 16;
  says: old operator sets stay valid for 16 epochs
  for:
  - notes
- id: curepoch
  call: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  fn: currentEpoch()(uint256)
  is: 58
  says: 58 operator sets have been stored
  for:
  - notes
- id: rotate
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  lines:
  - 59
  - 63
  has: (address[] memory newOperators, uint256[] memory newWeights, uint256 newThreshold) = abi.decode(
  says: an operator change installs new ECDSA addresses, not another scheme
  for:
  - action
- id: ownerrot
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 51
  has: function transferOperatorship(bytes calldata params) external onlyOwner {
  says: only the owner (the gateway) changes the operators
  for:
  - notes
- id: exectx
  tx: '0x8979dbf6005859f138c72778300498036d8a0b5f112e8c9e87328c4acb67ced1'
  to: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  ok: true
  says: 'a real execute batch: operator signatures are public in its calldata'
  for:
  - what
- id: signer
  code: '0xc1667f1e9ebdbe8086d307261d65b2018a7e5c93'
  is: empty
  says: an operator recovered in real batches is a plain account
  for:
  - notes
- id: r8151
  replay: '0x8bf3257a0bed627c7a7873246f887e489dd5105c8d499e02f441e8801352ff2e'
  run: eip8151
  ok: true
  says: a real batch still succeeds under EIP-8151 alone
  for:
  - notes
- id: rcode
  replay: '0x738f34c2674c185f0c647f4ad525cd859d128a5fdb93fe6caf290ca9d52829fc'
  run: eip8151_signer_code
  ok: false
  says: a real batch reverts when its signer has real code
  for:
  - notes
- id: addr-usdc
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: tokenAddresses(string)(address)
  args:
  - USDC
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the gateway's USDC is token 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
  for:
  - evidence-2
- id: type-usdc
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: getUint(bytes32)(uint256)
  args:
  - '0xde147d16f39fcc0d7dce90c1e9a4f4629e92f2bbe2e7978f9e3559412bbfb088'
  is: 2
  says: 'USDC is registered as External (type 2): mintToken transfers it from the gateway''s balance'
  for:
  - what
- id: lim-usdc
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: tokenMintLimit(string)(uint256)
  args:
  - USDC
  is: 0
  says: no mint limit is set for USDC
  for:
  - evidence-2
- id: "bal-usdc-now"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4f4495243837681061c4743b74b3eedf548d56a5"]
  is: 12023915817510
  says: "the gateway holds 12,023,915.82 USDC"
  for: [what, evidence-2, justification, notes, whose]
- id: "batch-pays"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000003e00000000000000000000000004f4495243837681061c4743b74b3eedf548d56a500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000030409c5eabe000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000109090909090909090909090909090909090909090909090909090909090909090000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000096d696e74546f6b656e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000aef893b2a2600000000000000000000000000000000000000000000000000000000000000045553444300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000aef893b2a26"
  override: {"0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0": {"code": "0x600160005260206000f3"}}
  says: "with a proof accepted, one batch pays the gateway's whole USDC balance to an account it names"
  for: [what, evidence-2, justification, notes, whose]
- id: "batch-refused"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000003e00000000000000000000000004f4495243837681061c4743b74b3eedf548d56a500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000030409c5eabe000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000109090909090909090909090909090909090909090909090909090909090909090000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000096d696e74546f6b656e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000aef893b2a2600000000000000000000000000000000000000000000000000000000000000045553444300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: "with the real module the same batch, without signatures, is refused and pays nothing"
  for: [what, notes]
- id: "its-usdf"
  call: "0xfa2b947eec368f42195f24f36d2af29f7c24cec2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x468c1eb1d9c8116e93ad9ebe7fb26fe43e9b2fd7"]
  is: 52906817245171839853533998
  says: "the token service's USDf manager holds 52,906,817.25 USDf"
  for: [what, evidence-2, justification, notes, whose]
- id: "its-gateway"
  call: "0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c"
  fn: "gateway()(address)"
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: "the token service acts on messages this gateway approves"
  for: [evidence-2, notes]
- id: "its-pays"
  call: "0xfa2b947eec368f42195f24f36d2af29f7c24cec2"
  data: "0x23b872dd000000000000000000000000468c1eb1d9c8116e93ad9ebe7fb26fe43e9b2fd7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000002bc3744f50b86113ca1b2e"
  from: "0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token service can move the manager's whole balance to any account"
  for: [what, evidence-2, justification, notes, whose]
- id: "imm-gateway"
  call: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  fn: "gateway()(address)"
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: "the adaptor of Immutable's bridge trusts this gateway too"
  for: [notes]
- id: "imm-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"]
  is: 4353684072938855854475
  says: "Immutable's bridge holds 4,353.68 ETH"
  for: [notes, whose]
- id: "imm-pays"
  call: "0xba5e35e26ae59c7aea6f029b68c6460de2d13eb6"
  data: "0x7248c77c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a07a8dc26796a1e50e6e190b70259f58f6a4edd5b22280ceecc82b687b8e9828690000000000000000000000000000000000000000000000000000000000000eee000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001ae361fc1451c0000"
  from: "0x4f49b53928a71e553bb1b0f66a5bcb54fd4e8932"
  is: "0x"
  says: "a message the adaptor passes on pays 31 ETH at once"
  for: [notes]
- id: op-set
  logs: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  topic: '0x05b53362d4afea7533e835bd99f6c0f2c251e2f08b5c461734829516519dd5ac'
  from: 26699848
  to: 26699848
  has: '0x00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000480000000000000000000000000000000000000000000000000000000000000df080000000000000000000000000000000000000000000000000000000000000020'
  says: the operator set stored at block 26,699,848 has 32 members and a threshold of 57,096
  for:
  - justification
  - notes
- id: op-set-current
  logs: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  topic: '0x05b53362d4afea7533e835bd99f6c0f2c251e2f08b5c461734829516519dd5ac'
  from: 26699849
  count: 0
  says: no other set was stored up to the finding's block, so those 32 operators sign the batches
  for:
  - justification
  - notes
- id: gw-governance
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: governance()(address)
  is: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  says: only AxelarServiceGovernance can upgrade the gateway to another auth module
  for:
  - justification
  - action
  - notes
- id: gov-by-operators
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/executable/AxelarExecutable.sol
  line: 46
  has: if (!gateway().validateContractCall(commandId, sourceChain, sourceAddress, payloadHash))
  says: a governance proposal reaches Ethereum only as a call the gateway approved, in a batch the operators signed
  for:
  - justification
  - notes
- id: gov-operator
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/governance/AxelarServiceGovernance.sol
  lines:
  - 79
  - 82
  has: 'if (!operatorApprovals[proposalHash]) revert NotApproved();'
  says: the governance's own operator account runs only proposals approved that way
  for:
  - justification
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review18 (gateway and both auth modules from Sourcify, historical authModule reads, gateway escrow)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-3d3c73e9, the row's refuter
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Axelar''s auth module for its Ethereum gateway: a command batch runs only with ECDSA signatures of
    operators whose weights reach the threshold; no ERC-1271 path; 16,701 recoveries in the traced two weeks. MEDIUM,
    PQ-5: enough forged operator keys make the gateway pay out its tokens (13.2M USDC, 47.9 WBTC, 909 WETH, 540M
    ZIG, with no mint limit on any at the block; the old card assumed a cap) and replace the operators; only a governance
    upgrade of the gateway changes the module, and governance has done one before. Author A-3d3c73e9; refuter R-3d3c73e9
    agreed with no objection; the reader changed nothing. The module holds nothing itself, so the header shows nothing
    held. The author''s lead, a rotate-before-migrating notice for the operators, gets its own row.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateProof recovers weighted ECDSA operators (105-113); a batch with an accepted proof pays all the gateway's USDC and is refused without; ITS and Immutable's bridge act on this gateway's approvals"
  claims: "af7e50d832b5b2ea2233547a0ae96b9f2a9afcf91eabb8f9c93b39d7526cea82"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 47 checks re-ran ok at block 26,700,000: validateProof recovers weighted ECDSA operator signatures; the gateway pays out on them, and only governance upgrades it, on proposals the 32 operators sign."
  claims: "ffdd11c05d3d9b00c61e5c06ce2e769aad7a1d9ef6ec6858df5375bb5e980f8a"
related: []
---

## What happens

Axelar's Ethereum gateway runs a command batch only if this module finds ECDSA signatures of operators whose weights reach the threshold. A quantum attacker who derives enough operator keys can sign a batch that pays out the gateway, Axelar's token service and Immutable's bridge, $79 million in all.

## Evidence

- [validateProof](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) recovers each signature with ECDSA and adds the matched operators' weights until they reach the threshold.
- One batch can pay out the [gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5)'s 12.0 million USDC, or approve a message that releases the [52.9 million USDf](https://etherscan.io/address/0x468c1eb1d9c8116e93ad9ebe7fb26fe43e9b2fd7) of Axelar's token service.
- [Governance](https://etherscan.io/address/0x7acbae6cba67d78aaf69e47000884ae00f9b2525) can change the module only by upgrading the gateway, as it did in [this transaction](https://etherscan.io/tx/0x412a5698beb96a03e4927b8cbedf35e3399699e0312a9d3b2bbaeab4dc1fd169).

## Reviewer notes

### Mechanism

AxelarGateway.execute (implementation 0x16c22cbd, line 512) hashes the batch and calls validateProof on this module (line 519), an immutable of the implementation (line 85). validateProof accepts one of the stored operator sets no more than 15 rotations old (line 40), recovers each signature with ECDSA (line 105), matches it in the operator list (107) and returns once the weights reach the threshold (113). The gateway then runs the batch: mintToken pays External tokens from its balance (747), with no mint limit for USDC; approveContractCall lets other contracts act on a message; transferOperatorship installs new ECDSA addresses, and runs only when the current set signed (553-557). The module changes only by a governance upgrade of the gateway (435-439), as in tx 0x412a5698.

### Checks

- Header facts: this address alone, at block 26,700,000. It holds nothing itself; the value is what a forged batch could release, $78,654,828, by basis `escrow`.
- The gateway $16,706,040; Immutable's bridge $9,043,567 (4f49b539's messages; withdrawals over 31.7 ETH wait a day); seven managers of the token service $52,905,221, almost all USDf. Each holder's largest token was released in a simulation.
- The same money is on the holders' own cards (4f449524, 468c1eb1, 5ae342e8, 3591e59f, 8dbd24ef, 432f8ef8, ba5e35e2): it must not be added up.
- Holders were searched among the 232 destinations of the gateway's approvals and the token service's managers of priced tokens. Two managers (7e218154, 4f9f9add; $87,798) are left out: their flow limit is 1 unit. Applications that keep money in other contracts are not counted.
- Ruled out: an ERC-1271 path (lines 91-119 have none), a pause of execute, and operator rotation as a fix: it installs ECDSA keys, and old sets stay valid for 16 epochs. Governance proposals also arrive through batches the operators sign.
- EIP-8151: replay 0x8bf3257a passes alone; replay 0x738f34c2 reverts with real code at its signer, a separate notice.
- Rated HIGH: the only fix is an upgrade by Axelar's governance, whose proposals arrive in batches the forgeable operators sign. The set has 32 operators and at least 19 must sign, more than ten independent parties (the owner's census ruling, #5330, 2026-12-26).

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: value moved from $0 to what a forged batch could release (`escrow`), read at block 26,700,000; releases simulated.
- 2026-12-26: MEDIUM to HIGH (step 2): the operators whose keys are forgeable are the only ones who can pass the fix, and they are 32.
