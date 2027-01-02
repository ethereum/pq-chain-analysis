---
id: twinbridgeadapter-932e9a0c-dvn-mint
format: 2
title: "Forged bridge messages mint COLt without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  name: "TwinBridgeAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x932e9a0c0a1e8356cc96e01084245bfa348293f1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  file: "src/contracts/TwinBridgeAdapter.sol"
  line: 121
  has: "TWIN_TOKEN.mint(_to, _amountLd);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  fn: "token()(address)"
  is: "0xf016413834e6d1a14f3d628b11d6ef725a6bdbdd"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0xf016413834e6d1a14f3d628b11d6ef725a6bdbdd"
  fn: "symbol()(string)"
  is: "COLt"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xf016413834e6d1a14f3d628b11d6ef725a6bdbdd"
  fn: "totalSupply()(uint256)"
  is: 3153670000000000000000
  says: "the supply here is 3,153 COLt"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x0000000000000000000000008de321951074d8e3e42bd8f82f93901ad94618e1"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x932e9a0c0a1e8356cc96e01084245bfa348293f1", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000932e9a0c0a1e8356cc96e01084245bfa348293f1000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-c9ca319f"
  call: "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8"
  fn: "quorum()(uint64)"
  is: 3
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x932e9a0c0a1e8356cc96e01084245bfa348293f1"]
  is: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000932e9a0c0a1e8356cc96e01084245bfa348293f1000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000932e9a0c0a1e8356cc96e01084245bfa348293f1000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 5 owners"
  for: [notes]
- id: "owner"
  call: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  fn: "owner()(address)"
  is: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork (test_932e9a0c): minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "ecdsa-589dedbd"
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "ecdsa-c9ca319f"
  source: "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "ecdsa-d56e4eab"
  source: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  file: "contracts/uln/MultiSig.sol"
  line: 65
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "owner-setpeer"
  source: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  file: "lib/lz-address-book/lib/devtools/packages/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 43
  has: "function setPeer(uint32 _eid, bytes32 _peer) public virtual onlyOwner {"
  says: "the owner sets the peer for a route"
  for: [notes]
- id: "owner-setdelegate"
  source: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  file: "lib/lz-address-book/lib/devtools/packages/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 80
  has: "function setDelegate(address _delegate) public onlyOwner {"
  says: "the owner can name another delegate, which sets the verifiers"
  for: [justification, notes]
- id: "owner-inspector"
  source: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  file: "lib/lz-address-book/lib/devtools/packages/oft-evm/contracts/OFTCore.sol"
  line: 96
  has: "function setMsgInspector(address _msgInspector) public virtual onlyOwner {"
  says: "the owner can set a message inspector"
  for: [notes]
- id: "inspector"
  call: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  fn: "msgInspector()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no message inspector is set"
  for: [notes]
- id: "no-pause"
  selector: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  fn: "pause()"
  absent: true
  says: "the adapter code has no pause function"
  for: [notes]
- id: "no-cap"
  selector: "0xd9eff713da2f9d3785b5187a2f4a5c4a1ef0718e"
  fn: "cap()"
  absent: true
  says: "the token code has no supply cap function"
  for: [notes]
- id: "token-mint"
  source: "0xd9eff713da2f9d3785b5187a2f4a5c4a1ef0718e"
  file: "src/TwinToken.sol"
  line: 103
  has: "function mint(address account, uint256 amount) public only2771Role(MINTER_BURNER_ROLE) {"
  says: "the token mints only for its minter-burner role"
  for: [what, evidence-1, notes]
- id: "token-mint-role"
  call: "0xf016413834e6d1a14f3d628b11d6ef725a6bdbdd"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xcfd53186d792f1ec9d0679afc2dc3ffc86fc31fe1e0f342b838eb6c3eade62b3", "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"]
  is: true
  says: "the adapter may mint and burn COLt"
  for: [what, evidence-1, notes]
- id: "token-role-safe"
  call: "0xf016413834e6d1a14f3d628b11d6ef725a6bdbdd"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xcfd53186d792f1ec9d0679afc2dc3ffc86fc31fe1e0f342b838eb6c3eade62b3", "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"]
  is: true
  says: "the Safe that sets the verifiers may also mint and burn COLt"
  for: [notes]
- id: "token-role-breaker"
  call: "0xf016413834e6d1a14f3d628b11d6ef725a6bdbdd"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x7e6b58bc1470e1fc07bc9b21e0435be41fdc30ede9591781476a8d169a265492", "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"]
  is: true
  says: "the Safe holds the token's circuit-breaker role"
  for: [notes]
- id: "token-admin"
  call: "0xf016413834e6d1a14f3d628b11d6ef725a6bdbdd"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"]
  is: true
  says: "the Safe is the token's default admin"
  for: [notes]
- id: "token-paused"
  call: "0xf016413834e6d1a14f3d628b11d6ef725a6bdbdd"
  fn: "paused()(bool)"
  is: false
  says: "the token is not paused"
  for: [notes]
- id: "token-pause-rule"
  source: "0xd9eff713da2f9d3785b5187a2f4a5c4a1ef0718e"
  file: "src/TwinToken.sol"
  line: 130
  has: "require(!paused, \"NumToken: transfers paused\");"
  says: "the pause stops transfers only, not mint or burn"
  for: [notes]
- id: "token-pause-setter"
  source: "0xd9eff713da2f9d3785b5187a2f4a5c4a1ef0718e"
  file: "src/TwinToken.sol"
  line: 178
  has: "function togglePause() public only2771Role(CIRCUIT_BREAKER_ROLE) {"
  says: "the circuit-breaker role toggles the pause"
  for: [notes]
- id: "beacon-owner"
  call: "0xa92426af5c8a9edf335fabc55716965dc9e08f32"
  fn: "owner()(address)"
  is: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  says: "the Safe owns the token's beacon"
  for: [notes]
- id: "beacon-impl"
  call: "0xa92426af5c8a9edf335fabc55716965dc9e08f32"
  fn: "implementation()(address)"
  is: "0xd9eff713da2f9d3785b5187a2f4a5c4a1ef0718e"
  says: "the token code the beacon points to"
  for: [notes]
- id: "beacon-upgrade"
  selector: "0xa92426af5c8a9edf335fabc55716965dc9e08f32"
  fn: "upgradeTo(address)"
  says: "the beacon owner can replace the token code"
  for: [notes]
- id: "delegate-owners"
  call: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  fn: "getOwners()(address[])"
  is: ["0x0312b2e199eac7308ffc81aba5ed94fe340fbc32", "0x976d1296d2779f160134e1a4d4ed9cadff6c7340", "0xed035cce3315f65a0c08fdb67b9f8ea9a326c3f5", "0x7b17479e5a570930ec67b42c9d7601b3abb871b6", "0xae4d41df51d47c359177fc25d06f55c5cd7b94ae"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x0312b2e199eac7308ffc81aba5ed94fe340fbc32"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x976d1296d2779f160134e1a4d4ed9cadff6c7340"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0xed035cce3315f65a0c08fdb67b9f8ea9a326c3f5"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0x7b17479e5a570930ec67b42c9d7601b3abb871b6"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0xae4d41df51d47c359177fc25d06f55c5cd7b94ae"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-module"
  call: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "the Safe has no module"
  for: [notes]
- id: "delegate-guard"
  storage: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0"
  says: "no transaction guard is set"
  for: [notes]
- id: "peer-30110"
  call: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000e9c1ed112c6eb25020996ccc0b8bef1102dd9221"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "peer-30184"
  call: "0x932e9a0c0a1e8356cc96e01084245bfa348293f1"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000b560fc4f5b550f798f29f74d47484af8cf9947b4"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library-30110"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x932e9a0c0a1e8356cc96e01084245bfa348293f1", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "library-30184"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x932e9a0c0a1e8356cc96e01084245bfa348293f1", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers-30110"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000932e9a0c0a1e8356cc96e01084245bfa348293f1000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "verifiers-30184"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000932e9a0c0a1e8356cc96e01084245bfa348293f100000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9cbe75635c14b849ebda894cedadea66d479d577/minter-homes-7429/README.md"
  says: "the other ends on Polygon, Arbitrum and Base are the same adapter, mint too and hold no COLt"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-d270-7737-bae0-7555104d50ad, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every re-runnable check holds at block 26,740,000: three ECDSA verifiers (seven keys), the 2-of-5 Safe switches them and holds the minter role and token beacon; the token is unpaused, has no cap, and no other end locks COLt."
  claims: "382ce3927429af89bec9c534b41a5b44260558b17016b83b199bd6f90305e7b4"
- who: "skylenet:T-01a2d444-d270-7737-bae0-7555104d50ad, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,740,000: all three routes need three ECDSA verifiers (seven keys); two keys of the 2-of-5 Safe switch them and mint, fewer than the seven the front names; token unpaused, nothing locked."
  claims: "76513a9d5e582ecb7544c49605847493573fbfb5148cd48e3e4c72ce5b5899a6"
related: []
---

## What happens

This contract is the LayerZero bridge of COLt: it mints COLt on a message from Polygon, Arbitrum or Base. All three routes need the same three verifiers, seven ECDSA keys. A quantum attacker who recovers seven keys mints COLt at will; two keys of the Safe that sets the verifiers can also mint COLt.

## Evidence

- [Its code](https://etherscan.io/address/0x932e9a0c0a1e8356cc96e01084245bfa348293f1#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon, Arbitrum or Base through once three verifiers have signed it: seven ECDSA keys on every route.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 3,153 COLt, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter checks the sender set for Polygon and calls its `_credit` (TwinBridgeAdapter.sol line 115), which calls the token's `mint` (line 121). The token's `mint` needs MINTER_BURNER_ROLE (TwinToken.sol line 103), which the adapter holds; it is not paused, and its pause stops transfers only. The Safe that sets the verifiers holds the minter, circuit-breaker and default-admin roles and owns the token's beacon, so it can mint COLt or replace the token code. The adapter has no pause, cap or rate-limit function and no message inspector is set; the owner sets the peer and the delegate.

Peers are set for 3 chains: Polygon, Arbitrum and Base. All three routes require the same three verifiers (589dedbd, c9ca319f and d56e4eab; quorums 2, 3, 2: seven keys). The run uses Polygon. Who can change it: 0x1c1f3cd3, a Safe that needs 2 of 5 owners (plain keys, no module, no guard), sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,073 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64
- Sourcify for 0x932e9a0c0a1e8356cc96e01084245bfa348293f1: verified, name TwinBridgeAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- No pause function, rate limit or supply cap exists on the adapter, and the token has no cap; no message inspector is set. The owner sets the peer, the delegate and a message inspector.
- The Safe that sets the verifiers needs 2 of its 5 plain ECDSA keys, with no module or guard.
- A shorter way in: two keys of that Safe can switch verifiers, mint COLt directly and replace the token code; they are ECDSA too. That is fewer than the seven keys the verifiers need.
- Where forged COLt can go: nowhere that pays out something else; the other ends on Polygon, Arbitrum and Base are the same adapter, mint too and hold none locked. Sending COLt home is accepted (home, read on 2 January 2027).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the token's mint path and guards, the Safe's roles, the shorter way in and where forged COLt goes (#7429).
