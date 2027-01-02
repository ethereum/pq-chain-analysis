---
id: bridgeabletokenp-78bb4882-dvn-mint
format: 2
title: "Forged bridge messages mint USDp without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint 250,000 USDp a day; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  name: "BridgeableTokenP"
  project: parallel-protocol
  label:
  code: verified
  code_url: https://etherscan.io/address/0x78bb4882b77d74ad9b04ab71fe8e61f72595823c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x94ea8800444017695345156319e96bdb1e355f7a"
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
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 591
  has: "ITokenP(address(principalToken)).mint(_to, _amount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getPrincipalToken()(address)"
  is: "0x9b3a8f7cec208e247d97dee13313690977e24459"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x9b3a8f7cec208e247d97dee13313690977e24459"
  fn: "symbol()(string)"
  is: "USDp"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x9b3a8f7cec208e247d97dee13313690977e24459"
  fn: "totalSupply()(uint256)"
  is: 53877694694612779687950
  says: "the supply here is 53,877 USDp"
  for: [notes]
- id: "limit-rule"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 605
  has: "if (dailyUsage + principalTokenAmountToCredit > dailyCreditLimit) {"
  says: "USDp minted on messages is capped by a daily credit limit and a global one"
  for: [what, evidence-1, notes]
- id: "rest-minted"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 552
  has: "_mint(_to, oftReceived);"
  says: "what the limits leave is minted as the bridge's own token"
  for: [what, evidence-1, notes]
- id: "swap-later"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 207
  has: "function swapLzTokenToPrincipalToken(address _to, uint256 _amount) external nonReentrant whenNotPaused {"
  says: "the bridge's own token is swapped for USDp later, within the limits"
  for: [notes]
- id: "daily-limit"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getDailyCreditLimit()(uint256)"
  is: 250000000000000000000000
  says: "at most 250,000 USDp a day"
  for: [what, notes]
- id: "creditable-now"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getMaxCreditableAmount()(uint256)"
  is: 250000000000000000000000
  says: "all 250,000 can be minted today"
  for: [evidence-3, notes]
- id: "global-limit"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getGlobalCreditLimit()(uint256)"
  is: 1500000000000000000000000
  says: "and at most 1,500,000 USDp net in total"
  for: [notes]
- id: "net-credited"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getCreditDebitBalance()(int256)"
  is: 52826659328000000000000
  says: "52,826 USDp of that is used"
  for: [notes]
- id: "not-paused"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: "peer"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000004dde0e308cfb60515218c6ad2df1134fc48531fc"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000078bb4882b77d74ad9b04ab71fe8e61f72595823c000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  says: "a message from Arbitrum counts with two required verifiers, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"]
  is: "0xc351c917a7f7b267e86a5f5368be40fd1788c32b"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000078bb4882b77d74ad9b04ab71fe8e61f72595823c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  from: "0xc351c917a7f7b267e86a5f5368be40fd1788c32b"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000078bb4882b77d74ad9b04ab71fe8e61f72595823c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xc351c917a7f7b267e86a5f5368be40fd1788c32b"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xc351c917a7f7b267e86a5f5368be40fd1788c32b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes]
- id: "owner"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "owner()(address)"
  is: "0x94ea8800444017695345156319e96bdb1e355f7a"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/15e8e3ed367ad269ff403217cc213eed77340536/message-minters-below-16/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/15e8e3ed367ad269ff403217cc213eed77340536/message-minters-below-16/MintersBelow13.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "compose-part"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 415
  has: "(, bool feeApplicable) = abi.decode(_message.composeMsg(), (bytes32, bool));"
  says: "a delivered message must carry a compose part the contract decodes as (bytes32, bool)"
  for: [what, notes]
- id: "peer-30102"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000007b54f3d993d3bca077946034ea710f9c07420c72"
  says: "a sender is set for BNB Chain"
  for: [notes]
- id: "verifiers-30102"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000078bb4882b77d74ad9b04ab71fe8e61f72595823c0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  says: "the route from BNB Chain carries the same verifier set"
  for: [notes]
- id: "peer-30106"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x0000000000000000000000009ffacb3db5cb74bdd4c68af3b7cf203130c699ec"
  says: "a sender is set for Avalanche"
  for: [notes]
- id: "verifiers-30106"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000078bb4882b77d74ad9b04ab71fe8e61f72595823c000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  says: "the route from Avalanche carries the same verifier set"
  for: [notes]
- id: "owner-code"
  code: "0x94ea8800444017695345156319e96bdb1e355f7a"
  is: "contract"
  says: "the owner is a contract, the ParallelAccessManager"
  for: [notes]
- id: "role-limits"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "getTargetFunctionRole(address,bytes4)(uint64)"
  args: ["0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", "0x49422d79"]
  is: 20
  says: "role 20 (guardian) may call setDailyCreditLimit on the bridge"
  for: [justification, notes]
- id: "role-global"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "getTargetFunctionRole(address,bytes4)(uint64)"
  args: ["0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", "0x4c90b652"]
  is: 20
  says: "role 20 (guardian) may call setGlobalCreditLimit on the bridge"
  for: [justification, notes]
- id: "role-delegate"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "getTargetFunctionRole(address,bytes4)(uint64)"
  args: ["0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", "0xca5eb5e1"]
  is: 10
  says: "role 10 (governor) may call setDelegate on the bridge"
  for: [justification, action, notes]
- id: "governor-role"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: [10, "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"]
  is: [true, 0]
  says: "the Safe 0x25fc7ffa holds the governor role"
  for: [justification, notes]
- id: "guardian-role"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: [20, "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"]
  is: [true, 0]
  says: "the same Safe holds the guardian role"
  for: [justification, notes]
- id: "guardian-can-limit"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "canCall(address,address,bytes4)(bool,uint32)"
  args: ["0x25fc7ffa8f9da3582a36633d04804f0004706f9b", "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", "0x49422d79"]
  is: [true, 0]
  says: "the Safe may set the daily credit limit at once"
  for: [justification, notes]
- id: "guardian-can-global"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "canCall(address,address,bytes4)(bool,uint32)"
  args: ["0x25fc7ffa8f9da3582a36633d04804f0004706f9b", "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", "0x4c90b652"]
  is: [true, 0]
  says: "the Safe may set the global credit limit at once"
  for: [justification, notes]
- id: "guardian-can-delegate"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "canCall(address,address,bytes4)(bool,uint32)"
  args: ["0x25fc7ffa8f9da3582a36633d04804f0004706f9b", "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", "0xca5eb5e1"]
  is: [true, 0]
  says: "the Safe may name another delegate at once"
  for: [justification, action, notes]
- id: "stranger-can-limit"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "canCall(address,address,bytes4)(bool,uint32)"
  args: ["0x1111111111111111111111111111111111111111", "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", "0x49422d79"]
  is: [false, 0]
  says: "another account may not set the limit"
  for: [notes]
- id: "stranger-can-delegate"
  call: "0x94ea8800444017695345156319e96bdb1e355f7a"
  fn: "canCall(address,address,bytes4)(bool,uint32)"
  args: ["0x1111111111111111111111111111111111111111", "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", "0xca5eb5e1"]
  is: [false, 0]
  says: "another account may not name a delegate"
  for: [notes]
- id: "guardian-safe"
  code: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
  is: "contract"
  says: "the role holder is a Safe"
  for: [notes]
- id: "guardian-threshold"
  call: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the Safe needs 4 of its 6 owners"
  for: [justification, notes]
- id: "guardian-owners"
  call: "0x25fc7ffa8f9da3582a36633d04804f0004706f9b"
  fn: "getOwners()(address[])"
  is: ["0x29b62c32f18a10b7caaf7935faa488c608b5affc", "0x9061e7260b0b17d5cd9e236ceadf503f427f8aaf", "0xd758e17c0d96a6c753995d86e891e07286858130", "0x79603115df2ba00659adc63192325cf104ca529c", "0xbabb038737a7ae0dca02075e79ed5b7704c29827", "0x244a875233a8898aa97753cd919857271079682c"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owners"
  call: "0xc351c917a7f7b267e86a5f5368be40fd1788c32b"
  fn: "getOwners()(address[])"
  is: ["0x66ccec236bbce5f1bbd1b2fc0a4014e57a55ad02", "0x43c2f3579c78ca9776ff16303e851f600b41908c", "0xbabb038737a7ae0dca02075e79ed5b7704c29827"]
  says: "the three owners of the delegate Safe"
  for: [notes]
- id: "limit-setter"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 349
  has: "function setDailyCreditLimit(uint256 _dailyCreditLimit) external onlyOwner {"
  says: "the owner sets the daily credit limit"
  for: [justification, notes]
- id: "global-setter"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 355
  has: "function setGlobalCreditLimit(uint256 _globalCreditLimit) external onlyOwner {"
  says: "the owner sets the global credit limit"
  for: [justification, notes]
- id: "delegate-setter"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppCore.sol"
  line: 80
  has: "function setDelegate(address _delegate) public onlyOwner {"
  says: "the owner can name another account to set the verifiers"
  for: [justification, action, notes]
- id: "token-name"
  call: "0x9b3a8f7cec208e247d97dee13313690977e24459"
  fn: "name()(string)"
  is: "USDp"
  says: "the token this bridge mints is named USDp on chain"
  for: [project, what]
- id: "project-source"
  source: "0x83de446e5076877263828e9120b0ea8b0bc0d0e4"
  file: "project/contracts/tokens/TokenP/TokenP.sol"
  line: 19
  has: "Base contract for Parallel Tokens (TokenP)"
  says: "the token's own verified source names Parallel Tokens"
  for: [project, notes]
- id: "project-page"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/99cb0c8c57604e6660208dd28c8d06e3ed0a9a47/money-owners/project-pages/parallel-protocol.md"
  says: "Parallel's own documentation lists the USDp token on Ethereum"
  for: [project, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d47c-3413-70c1-91f8-20b9ccdb18d5, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran: every open route has the same 4-key verifier set, limits are 250,000 a day and 1,500,000 net, and the delegate Safe and owner roles can change them at the block."
  claims: "dbd506941f853477e1dd8d01a66c2f23d6d913b445f1f51b9651fdf9ef5989a4"
related: []
---

## What happens

This contract is the LayerZero bridge of USDp: it mints USDp on a message from Arbitrum, up to 250,000 a day, and its own token for the rest. A message counts once three verifiers have signed it with ECDSA keys; four keys in all. A quantum attacker who recovers four keys mints USDp every day.

## Evidence

- [Its code](https://etherscan.io/address/0x78bb4882b77d74ad9b04ab71fe8e61f72595823c#code) mints what a delivered message states: USDp up to a daily and a global limit, and its own token for the rest.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/15e8e3ed367ad269ff403217cc213eed77340536/message-minters-below-16/run-1.txt), test keys in the verifiers' place mint 250,000 USDp, the daily limit, and 750,000 of its own token; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library's settings approve it. The adapter checks its sender for that chain and mints USDp (line 591) as much as the daily limit (250,000, all free today) and the global net limit (1,500,000, 52,826 used) allow; the rest is minted as lz-USDp (line 552), which swaps for USDp later within the same limits (line 207). A message must carry a compose part it decodes as (bytes32, bool) (compose-part).

Peers are set for 23 chains; the run uses Arbitrum (30110), peer 0x4dde0e30 (peer). Every open route read at the block carries the same verifier set (verifiers; verifiers-30102, verifiers-30106): the receive library (0xc02ab410, not the default) names two required verifiers, LayerZero Labs' DVN 0x589dedbd (quorum 2) and 0xa59ba433 (quorum 1), and one of two optional, 0x38027580 (quorum 2) or 0xa4fe5a5b (quorum 1). The weakest way is four ECDSA keys: 0x589dedbd's two, 0xa59ba433's one and 0xa4fe5a5b's one (quorums).

Who can change the verifiers: the endpoint delegate 0xc351c917, a Safe needing 2 of its 3 owners (delegate, delegate-code, delegate-threshold, delegate-owners), sets them (switch; switch-other). The owner is the ParallelAccessManager 0x94ea8800 (owner, owner-code): role 10 (governor) may name a delegate (role-delegate, governor-role, guardian-can-delegate), and role 20 (guardian) may set the daily and global credit limits (limit-setter, global-setter, role-limits, role-global, guardian-can-limit, guardian-can-global; stranger-can-limit, stranger-can-delegate). Both roles are held by the Safe 0x25fc7ffa, needing 4 of its 6 owners (guardian-safe, guardian-threshold, guardian-owners). A shorter way in: the delegate Safe's two keys are fewer than the verifiers' four.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode: 18,539 bytes; EIP-1967/1822, beacon, ZeppelinOS slots empty; not a clone; no DELEGATECALL or upgrade selector
- owner() at block 26,740,000: 0x94ea8800444017695345156319e96bdb1e355f7a; Sourcify: verified, name BridgeableTokenP
- value: $0 (0.00 ETH + 0 priced tokens); `whose` stays empty; `value.basis` `held`, as on #7305
- The token's source names Parallel Tokens (project-source); Parallel's own documentation lists USDp on Ethereum (project-page, token-name)
- Peers and receive settings read for all 23 open routes at the block: the same set on each; the run uses Arbitrum
- The run carries the compose part, minted with test keys; one verifier short, refused
- Not run: a pause by the team

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed for #7440; all routes, verifiers, limits and setters read; team from the token's source and Parallel's page.
