---
id: mayancircle-6731eb1c-guardian-signatures
format: 2
title: "Mayan Circle bridge pays USDC to whom forged Wormhole messages name"
status: confirmed
severity: CRITICAL
justification: "A forged message sends USDC on its way here to anyone; nothing in the contract can change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  name: "MayanCircle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6731eb1cfbb75c59e639587c19539fedcbf3f65c#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop transfers through this contract, finish the open ones, and move to one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "core"
  call: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "redirect"
  call: "0x26cafc452a1cf2f0eb56b028f9edc88201fdaed3"
  data: "0xa08835260000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000003e0000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000021508e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000efc1af00000000000000000000000000000000000000000000000000000000679732970000000000000000000000000e59bec273184dbaab3123d7ca0df72f24c79f01000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000030000000000000000000000005acf4e865604ab620fb84acc047b990f2d2856fd0000000000000000000000005e18824bb0e73bb9bd78e7b2d38a3289bccdee1d00000000000000000000000000000000000000000000000000000000000007c000000000000000000000000000000000000000000000000000000000000000f8000000000000000500000000000000000003db4fa65fc943419a5ad590042fd67c9791fd015acf53a54cc823edb8ff81b9ed722e000000000000000000000000bd3fa81b58ba92a82136038b25adec7066af315500000000000000000000000026cafc452a1cf2f0eb56b028f9edc88201fdaed300000000c6fa7af3bedbad3a3d65f36aabc97431b1bbe4c2d2f6e0e47ca60203452f5d6100000000000000000000000026cafc452a1cf2f0eb56b028f9edc88201fdaed300000000000000000000000000000000000000000000000000000000011164d5b20f7494187c8934efcb88b891d8b929d6d9dc47b210d1fa80454a0be77974ae000000000000000000000000000000000000000000000000000000000000000000000000000000829c306c7eeba9e36a3d60a6f9b364e2fe2c521ac8bf63f42dcf06c389524d917317a9debd14271c8280c7ed5d28d98eedd176d32af76ef9557a00fdcce3df2c4d1bf4a0b1aac36a3b3ee41045f844ff3301518449842108ac6c952b1ecf5da0172b53bf2432934b8e51b8c1ba083428078c76f25724b8f0ca4ffe7061434d8157901b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003b301000000040d00d6d5c2a7ad47529ab3b915c5901cad62a8422db66fe9aecf9c569b608d695b1a1f819e27202dd927878a3be28adc2d376ec5739585dc948a51552d5ad4c650e10101e050ae0cf011eff1afc684afd07cd530d729d49f626d41edce19833c5572b2c20a7cc325ef169f5352c77f730735f1713cd64e2405d80763f1a09ffd11eb330401029ba177f2f9be36ec573d91614469cf7acc87fec630f07c6e778a65c066c66b7129827d6925cc27ad42a227ee81eb9dd573c41e8a80d8f5000cff532ed554ddca000644808437ed154c47c1e77aa4dc51e334cde8734abec5d258e225b863f9fcd4832951fc67831d6c30801c27d4c2d3377717b7f987c87cebcf3afc5be66ba0bbe800089ccf203bc350ca2ded160dd2087953de6569f44d3891dcb670628b6a116ff53479047c74844946e657f8e969c2391ff78e2484c21392aba15dd8c3ddb6362a7f00091f26e7bb0a526ad1bc6b82f5a9477e4706809cc0fe9813a142a5e2c7b77213cc3ae3436f15e71881299059292851916c27d34b53420ebdd9cac4085ae98e44c7000af373929ea80edd0764e27dd3446c321005534ed5ee461353e12d81fc89d43f9416a7e037b967a40d92bca5d306726f6b60e7ad675362f67306638da7f5c46369000df36dc062f9c6b1d429be3dea3e0943f2cb05985eff31aa07f3e50e4ba6cc301c75cbab2462f066c538d4c646051c7e83940a88a7d3cf63aad9c84098848cf1b0010e8e4c42189193a2db1a914741ccda23012cfd348cbc6ac613f2ef8bfcd26e66297cac897b880c3ed649b2f642e19425d87f29fb43c15563b8839c3f764e5b37a6000fc8d33013c54807fd44c4d670ac9baeb53d93a8d3966e589f9e8486d1299a728d47c85495d30c0d629e82f488450248212f97eae166c3ddf0532e37138c62c8370110773446a748c66b7480599d636be5c02baa010d9698718bb01541fdbd5d672e850bce7b3bb35e9a059480648f7e2d7285d741d3ea50a8cc42f5c7e03e3ef7c03b011114f8ad4943d13b1aba02d0f7b045ac09277f6e19d94496d85353bc634dbcae8411ca3c767839295cbcb07406a095a78f099df89ecb55452792a1ad25ce6d3e820012d8f864e8e123d27b0600c6578f6f2f27500af0a06e8a43ee07c500bf9c933e3155cf56151927abd01798d3c89d1727bbb87b5cc6cb57b8337048c416adbaa8d40067972e580000000000018315814095c3ee003c10a905070b33f5a9ad18057cedf16e8192c8d3fc118ec8000000000000006720085fed6c0b2dffa438982abe8efd01e7db307392d2c4b6b0ce301fd71b9a668a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a4224bb30f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000021a32600000000000000000000000040aa958dd87fc8305b97f2ba922cddca374bcd7f0000000000000000000000007d0ccaa3fac1e5a943c5168b6ced828691b46b3600000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c40d5f0e3b000000000000000000019b1e26cafc452a1cf2f0eb56b028f9edc88201fdaed3000000000000000000000000000000000000000000000000000000000021a326000000000000000000000000000000000000000000000000000000000010d353000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000003416cf6c708da44db2624d63ea0aaef7113527c60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  at: 21714213
  from: "0x5acf4e865604ab620fb84acc047b990f2d2856fd"
  override: {"0x98f3c9e6e3face36baad05fe09d375ef1464288b": {"code": "0x5f3560e01c63c0fd8bde146022575f3560e01c639a8a05921460011b5f5260205ff35b6102406100305f396102405ff300000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018315814095c3ee003c10a905070b33f5a9ad18057cedf16e8192c8d3fc118ec8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000001a07b005b9cd47c82983c45628678e0a695fc1b271bdbd239daf91249ed55c2c7aa00000000000000000000000000000000000000000000000000000000000000203ea994cc95b28f16c53ae6c76fe08d9801364c3ffda67bec0ea0db744d9e951100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"}}
  is: "0x"
  says: "with Wormhole's check stubbed, a real order pays out to another recipient"
  for: [what, evidence-1, justification]
- id: "redirect-real"
  call: "0x26cafc452a1cf2f0eb56b028f9edc88201fdaed3"
  data: "0xa08835260000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000003e0000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000021508e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000efc1af00000000000000000000000000000000000000000000000000000000679732970000000000000000000000000e59bec273184dbaab3123d7ca0df72f24c79f01000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000030000000000000000000000005acf4e865604ab620fb84acc047b990f2d2856fd0000000000000000000000005e18824bb0e73bb9bd78e7b2d38a3289bccdee1d00000000000000000000000000000000000000000000000000000000000007c000000000000000000000000000000000000000000000000000000000000000f8000000000000000500000000000000000003db4fa65fc943419a5ad590042fd67c9791fd015acf53a54cc823edb8ff81b9ed722e000000000000000000000000bd3fa81b58ba92a82136038b25adec7066af315500000000000000000000000026cafc452a1cf2f0eb56b028f9edc88201fdaed300000000c6fa7af3bedbad3a3d65f36aabc97431b1bbe4c2d2f6e0e47ca60203452f5d6100000000000000000000000026cafc452a1cf2f0eb56b028f9edc88201fdaed300000000000000000000000000000000000000000000000000000000011164d5b20f7494187c8934efcb88b891d8b929d6d9dc47b210d1fa80454a0be77974ae000000000000000000000000000000000000000000000000000000000000000000000000000000829c306c7eeba9e36a3d60a6f9b364e2fe2c521ac8bf63f42dcf06c389524d917317a9debd14271c8280c7ed5d28d98eedd176d32af76ef9557a00fdcce3df2c4d1bf4a0b1aac36a3b3ee41045f844ff3301518449842108ac6c952b1ecf5da0172b53bf2432934b8e51b8c1ba083428078c76f25724b8f0ca4ffe7061434d8157901b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003b301000000040d00d6d5c2a7ad47529ab3b915c5901cad62a8422db66fe9aecf9c569b608d695b1a1f819e27202dd927878a3be28adc2d376ec5739585dc948a51552d5ad4c650e10101e050ae0cf011eff1afc684afd07cd530d729d49f626d41edce19833c5572b2c20a7cc325ef169f5352c77f730735f1713cd64e2405d80763f1a09ffd11eb330401029ba177f2f9be36ec573d91614469cf7acc87fec630f07c6e778a65c066c66b7129827d6925cc27ad42a227ee81eb9dd573c41e8a80d8f5000cff532ed554ddca000644808437ed154c47c1e77aa4dc51e334cde8734abec5d258e225b863f9fcd4832951fc67831d6c30801c27d4c2d3377717b7f987c87cebcf3afc5be66ba0bbe800089ccf203bc350ca2ded160dd2087953de6569f44d3891dcb670628b6a116ff53479047c74844946e657f8e969c2391ff78e2484c21392aba15dd8c3ddb6362a7f00091f26e7bb0a526ad1bc6b82f5a9477e4706809cc0fe9813a142a5e2c7b77213cc3ae3436f15e71881299059292851916c27d34b53420ebdd9cac4085ae98e44c7000af373929ea80edd0764e27dd3446c321005534ed5ee461353e12d81fc89d43f9416a7e037b967a40d92bca5d306726f6b60e7ad675362f67306638da7f5c46369000df36dc062f9c6b1d429be3dea3e0943f2cb05985eff31aa07f3e50e4ba6cc301c75cbab2462f066c538d4c646051c7e83940a88a7d3cf63aad9c84098848cf1b0010e8e4c42189193a2db1a914741ccda23012cfd348cbc6ac613f2ef8bfcd26e66297cac897b880c3ed649b2f642e19425d87f29fb43c15563b8839c3f764e5b37a6000fc8d33013c54807fd44c4d670ac9baeb53d93a8d3966e589f9e8486d1299a728d47c85495d30c0d629e82f488450248212f97eae166c3ddf0532e37138c62c8370110773446a748c66b7480599d636be5c02baa010d9698718bb01541fdbd5d672e850bce7b3bb35e9a059480648f7e2d7285d741d3ea50a8cc42f5c7e03e3ef7c03b011114f8ad4943d13b1aba02d0f7b045ac09277f6e19d94496d85353bc634dbcae8411ca3c767839295cbcb07406a095a78f099df89ecb55452792a1ad25ce6d3e820012d8f864e8e123d27b0600c6578f6f2f27500af0a06e8a43ee07c500bf9c933e3155cf56151927abd01798d3c89d1727bbb87b5cc6cb57b8337048c416adbaa8d40067972e580000000000018315814095c3ee003c10a905070b33f5a9ad18057cedf16e8192c8d3fc118ec8000000000000006720085fed6c0b2dffa438982abe8efd01e7db307392d2c4b6b0ce301fd71b9a668a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a4224bb30f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000021a32600000000000000000000000040aa958dd87fc8305b97f2ba922cddca374bcd7f0000000000000000000000007d0ccaa3fac1e5a943c5168b6ced828691b46b3600000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c40d5f0e3b000000000000000000019b1e26cafc452a1cf2f0eb56b028f9edc88201fdaed3000000000000000000000000000000000000000000000000000000000021a326000000000000000000000000000000000000000000000000000000000010d353000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000003416cf6c708da44db2624d63ea0aaef7113527c60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  at: 21714213
  from: "0x5acf4e865604ab620fb84acc047b990f2d2856fd"
  reverts_with: "0x7c6953f9"
  says: "the real message refuses the changed recipient, so only the guardians protect it"
  for: [what, evidence-1, justification]
- id: "real-order"
  tx: "0x988adebe7720db14c15050957413240754f4a7c6ccbbbdb2af12b3924b3c9f23"
  to: "0x26cafc452a1cf2f0eb56b028f9edc88201fdaed3"
  ok: true
  says: "the real order, paid on a guardian-signed message"
  for: [notes]
- id: "same-code"
  code: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  bytes: 24541
  is: "contract"
  says: "24,541 bytes, the same as 0x26cafc45, whose code hash is equal"
  for: [evidence-1, notes]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [notes]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [notes]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [notes]
- id: "immutable"
  source: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  file: "src/MayanCircle.sol"
  line: 19
  has: "IWormhole public immutable wormhole;"
  says: "the core bridge address is fixed at construction"
  for: [evidence-3, justification, notes, action]
- id: "fulfil-verify"
  source: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  file: "src/MayanCircle.sol"
  line: 586
  has: "wormhole.parseAndVerifyVM(encodedVm);"
  says: "fulfillOrder has the core bridge verify the message"
  for: [what, evidence-1]
- id: "refund-verify"
  source: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  file: "src/MayanCircle.sol"
  line: 659
  has: "wormhole.parseAndVerifyVM(encodedVm);"
  says: "a refund needs a verified message too"
  for: [notes]
- id: "no-setter"
  selector: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  fn: "setWormhole(address)"
  absent: true
  says: "no function sets another Wormhole address"
  for: [evidence-3, justification, notes, action]
- id: "no-upgrade"
  selector: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  fn: "upgradeTo(address)"
  absent: true
  says: "the contract has no upgradeTo"
  for: [evidence-3, justification, notes, action]
- id: "no-upgrade2"
  selector: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgradeToAndCall"
  for: [evidence-3, justification, notes, action]
- id: "pause-fn"
  source: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  file: "src/MayanCircle.sol"
  lines: [1044, 1048]
  has: "function setPause(bool _pause) public { if (msg.sender != guardian) { revert Unauthorized(); } paused = _pause;"
  says: "only the guardian can pause new transfers"
  for: [evidence-3, notes, action]
- id: "rescue-fn"
  source: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  file: "src/MayanCircle.sol"
  lines: [1055, 1059]
  has: "function rescueToken(address token, uint256 amount, address to) public { if (msg.sender != guardian) { revert Unauthorized(); } IERC20(token).safeTransfer(to, amount);"
  says: "only the guardian can move tokens the contract holds"
  for: [evidence-3, notes]
- id: "guardian"
  call: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  fn: "guardian()(address)"
  is: "0x933e3922e04d47a466e60a20e486b372b64f1ea8"
  says: "the guardian account that can pause and rescue"
  for: [evidence-3, notes]
- id: "paused"
  call: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused at the block"
  for: [notes]
- id: "emitter-fn"
  source: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  file: "src/MayanCircle.sol"
  lines: [1096, 1106]
  has: "function setEmitter(uint16 chainId, bytes32 emitter) public { if (msg.sender != guardian) { revert Unauthorized(); } if (emitter == bytes32(0)) { revert InvalidEmitter(); } if (chainIdToEmitter[chainId] != bytes32(0)) { revert EmitterAlreadySet(); } chainIdToEmitter[chainId] = emitter;"
  says: "the guardian can set a source emitter once"
  for: [notes]
- id: "caller-fn"
  source: "0x6731eb1cfbb75c59e639587c19539fedcbf3f65c"
  file: "src/MayanCircle.sol"
  lines: [1069, 1079]
  has: "function setDomainCaller(uint32 domain, bytes32 caller) public { if (msg.sender != guardian) { revert Unauthorized(); } if (caller == bytes32(0)) { revert InvalidCaller(); } if (domainToCaller[domain] != bytes32(0)) { revert CallerAlreadySet(); } domainToCaller[domain] = caller;"
  says: "the guardian can set a CCTP caller once"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae21-638c-76a3-a0b8-560b4ccab351, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfillOrder and redeemWithFee verify through the immutable Wormhole core and pay by the signed message; the same code as 0x26cafc45, with no upgrade or verifier setter and only a pause/rescue guardian."
  claims: "fa561a779df5db4e8bd6760d02ae057fa5cb0a7f0f99bbeeff7022dc13e9580f"
related:
- wormhole-98f3c9e6-guardian-signatures
- mayancircle-6731eb1c-rotate-signer-before-migrating
---

## What happens

This Mayan bridge contract receives users' USDC from other chains, and a Wormhole message tells it whom to pay. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can send every transfer on its way here to itself.

## Evidence

- [fulfillOrder](https://etherscan.io/address/0x6731eb1cfbb75c59e639587c19539fedcbf3f65c#code) pays the USDC of an order to the recipient a Wormhole message approves; a forged message changes it, as simulated on [the same code](https://etherscan.io/address/0x26cafc452a1cf2f0eb56b028f9edc88201fdaed3).
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- [Mayan's guardian account](https://etherscan.io/address/0x6731eb1cfbb75c59e639587c19539fedcbf3f65c#code) can pause new transfers and move tokens held here, but no function changes the Wormhole address, and the contract is not a proxy.

## Reviewer notes

### Mechanism

fulfillOrder and redeemWithFee take Circle's message and a Wormhole message that carries only a hash of the payout: recipient, token, amounts, fee and driver. They have the core bridge verify it, receive the USDC from Circle and pay by those terms. Circle's attestation is public, so only the guardians' signatures protect the recipient. On 0x26cafc45, which runs the same code, in block 21,714,214 a real order paid this way; replayed one block earlier with the core bridge stubbed, it passes with another recipient, and with the real core bridge it refuses that. The operator (guardian) can move tokens out with rescueToken. The core bridge's address is fixed at construction and the contract is not a proxy. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 24,541 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: the 0xf4 byte in the code is not an instruction, and there is no upgrade selector; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Routescan for 0x6731eb1cfbb75c59e639587c19539fedcbf3f65c: verified, name MayanCircle; Sourcify and Etherscan: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: Circle's attestation stopping a forger: it covers the transfer to this contract, not the final recipient.
- Guards at the block: the paused flag gates only new bridges and orders, not fulfillOrder, redeem or refund; the path is live.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: nobody on the contract's own side. Mayan's guardian account can pause new transfers, set emitters and Circle addresses, and move tokens the contract holds, not USDC on its way. The payout of a transfer on its way is set by a guardian-signed message, so users can't leave without the forgeable keys. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: #5330: rated CRITICAL under R1/R2 (the owner, 2026-12-25), not the MEDIUM first drafted: nothing on this contract's own side can change the check.
- 2026-12-25: confirmed for #5399 at CRITICAL by a reader other than its finder: the guardian cannot change the verifier; the rating holds under R1/R2.
