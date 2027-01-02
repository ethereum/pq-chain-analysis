---
id: nttmanager-c072b1ae-guardian-signatures
format: 2
title: "W minted on forged Wormhole signatures can be redeemed on Solana"
status: confirmed
severity: CRITICAL
justification: "Forged guardian keys mint W that redeems the originals locked on Solana; only those guardians can change either end."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc072b1aef336edde59a049699ef4e8fa9d594a48#code
  proxy_of: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the guardians approve a transceiver that checks post-quantum signatures, then remove this one."
evidence_level: executed
checks:
- id: "transceivers"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  fn: "getTransceivers()(address[])"
  is: ["0xdb55492d7190d1bae8acbe03911c4e3e7426870c"]
  says: "the manager trusts only this transceiver"
  for: [what, evidence-1]
- id: "threshold"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver's approval is enough"
  for: [what, evidence-1, justification]
- id: "t-core"
  call: "0xdb55492d7190d1bae8acbe03911c4e3e7426870c"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the Wormhole transceiver's verifier is the core bridge"
  for: [what, evidence-1]
- id: "mode"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  fn: "getMode()(uint8)"
  is: 1
  says: "the manager mints"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91"
  fn: "symbol()(string)"
  is: "W"
  says: "the token is W"
  for: [what, evidence-1]
- id: "approved"
  source: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  file: "src/NttManager/ManagerBase.sol"
  line: 156
  has: "if (!isMessageApproved(digest)) {"
  says: "a transfer runs only once enough transceivers approved it"
  for: [evidence-1, notes]
- id: "pay"
  source: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  file: "src/NttManager/NttManager.sol"
  line: 530
  has: "INttToken(token).mint(recipient, untrimmedAmount);"
  says: "the token goes to the recipient named in the message"
  for: [what, evidence-1, justification]
- id: "t-verify"
  source: "0x6883bdb0694751de1545a1057c25b0f4fcc0443d"
  file: "src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol"
  line: 246
  has: "wormhole.parseAndVerifyVM(encodedMessage);"
  says: "the transceiver has the core bridge verify each message"
  for: [what, evidence-1]
- id: "set-transceiver"
  source: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  file: "src/NttManager/ManagerBase.sol"
  line: 332
  has: "function setTransceiver(address transceiver) external onlyOwner {"
  says: "the owner can add or replace a transceiver"
  for: [action, justification, notes]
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
  for: [justification, notes]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [justification, action, notes]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [notes]
- id: "transceiver-set-ok"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  is: "0x"
  says: "the owner's setTransceiver call passes, so a post-quantum transceiver can be added"
  for: [justification, action]
- id: "transceiver-set-no"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x118cdaa7"
  says: "another account's setTransceiver reverts with OwnableUnauthorizedAccount"
  for: [justification]
- id: "do-upgrade"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  data: "0x0900f0100000000000000000000000001a4f1a790f23ffb9772966cb6f36dcd658033e13"
  from: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  is: "0x"
  says: "an upgrade passes when the owner calls it"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  data: "0x0900f0100000000000000000000000001a4f1a790f23ffb9772966cb6f36dcd658033e13"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "upgrade"
  source: "0x1a4f1a790f23ffb9772966cb6f36dcd658033e13"
  file: "src/NttManager/ManagerBase.sol"
  line: 306
  has: "function upgrade("
  says: "only the owner can upgrade the manager"
  for: [upgradeable]
- id: "owner"
  call: "0xc072b1aef336edde59a049699ef4e8fa9d594a48"
  fn: "owner()(address)"
  is: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  says: "the manager's owner is Wormhole's governance executor"
  for: [admin]
- id: "fix-quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "any message that changes the check needs 13 of the 19 guardians"
  for:
  - justification
  - notes
- id: "owner-acts"
  source: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  file: "src/wormhole/Governance.sol"
  line: 119
  has: "wormhole.parseAndVerifyVM(encodedVM);"
  says: "the manager's owner acts only after the Wormhole core verifies a guardian message"
  for:
  - justification
  - action
  - notes
- id: mint-and-send
  call: '0x2222222222222222222222222222222222222222'
  data: '0x00000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7ff953cec70000000000000000000000000000000000000000000000000000000062000000527f000000200000000000000000000000000000000000000000000000000000000062000020527f0000046c01000000080d00249724eee19f574c7d8f502adc5a8e7151a85f1b4862000040527f5acb607ad2e688bc4b874356da32f66f6e010118ba9b6bee67d96f35fcc7243262000060527f6270cd5c5ed33bff0d64fd00016e7bee25affd5b14fa01e6044c9f3c7c239c1562000080527fc1f7c7c2c1824e89b094ef52b50c24dea38cb38980e1d0175458f4fd80725263620000a0527f07f4cc601fc27e998f340f2a85000219ac75ae148fcdc839a7f270c93fa78a49620000c0527f3cfa5e82ac37a44de5f508ae6b57d80975e12e1ecff2db0f6d8bb5ae83f77730620000e0527feea00b49bd0e6240dd5c33d852dd510103812df17858a0fb07f4bca11354044962000100527f2ad4f3edc4a7fc98ce0f997a0530ed526c796cd6abdcf923bf4891086b61607b62000120527fd4fc102b3cf07b3b804aa60b1a3af0191d010425bed46a0d47bba3b5cd9d1a5062000140527fc8ace413a54e55ad971887c94033bb8a9d4c9e43f283aefa52f4e066faccdc2962000160527f4b6eb540944609a09f22416df614993017634e0105292f488b67018bffaa335d62000180527fb99fd0130965ca2a5e50181b9180df90666ed4f6813f073920c8f7fe927ce75f620001a0527f0e31cfb2cf05da34e751384caafa371d7208c3cf610006900bba0beb863833c2620001c0527f6297e94eba35dd72a3287e583f31c65f4b23b04a36979b4dc148a765ce7ae896620001e0527f5d2d609720ca856b1524091ad6d3bd7833372d9cfbeb660107cc92e07521149262000200527f6c4317a8fecc46a9037fdb94caef51fd3d48f33f9489eebae9006a9b92323cca62000220527f57274bae1aaaabf7812dfc37ce33b26eb8556d0139d9b444eb010831bb7caf0762000240527fdd589c587047db0df4c07215153526b4ffd1646ca551d6c36ceed748a1fd87c662000260527ff815563b050a82115adcc94912a8293d7c6760ad691d54c77c0374010993527262000280527f72dd4a47f7db7ac2bf80e8228bf6ead2f7be436913e775e94afc03f56a597b92620002a0527fbc3086a7b88a7735baf450ee18ba1764827b18c615ea08b37ec9f76f64000a19620002c0527fefab96952483bdc29cee0a4d68b927dbc907d545e35a048c399ca917eebf854c620002e0527ff6e89fc5c2aeef022ca7f075d9012aa9905218202ff1d939767a169aa083aa0162000300527f0b1ee930f92c85374564126d779a519e5fecbcec225732a421aefc540318854a62000320527faf57b20a4731bc4162552b04c0e2d9c9b35254df7903c4582ffd3e12a1b777d162000340527f13000c0ae556eff869cadf59cf9ad5d40032ec4713c5d9d4e25bd4b01fb5fc9e62000360527fe8e40618e8dbde321d809343484405db474a5a29d8e6f6caed3fce37f50e743562000380527f0301cb0000000001000000070001cf5f3614e2cd9b374558f35c7618b25f0d30620003a0527f6d5e749b7d29cc030a1a15686238000000003ade68b1019945ff10057f97be1c620003c0527f39478e57974f6cc9dbfbeebb0e5ce340c2efd52b8295e889a9ede40000000000620003e0527f00000000000000c072b1aef336edde59a049699ef4e8fa9d594a48009100000062000400527f000000000000000000000000000000000000000000000000000000004d00000062000420527f0000000000000000000000000000000000000000000000000000000042004f9962000440527f4e5454060000038c0a1d5800000000000000000000000000000000000000000062000460527f000000000000000000000001000000000000000000000000222222222222222262000480527f2222222222222222222222220002000000000000000000000000000000000000620004a0527f0000000000000000000000000000000000000000000000000000000000000000620004c0525f5f620004c45f5f73db55492d7190d1bae8acbe03911c4e3e7426870c5af1507f70a0823100000000000000000000000022222222222222222222222222222222610200527f222222220000000000000000000000000000000000000000000000000000000061022052602061100060246102005f73b0ffa8000886e57f86dd5264b9582b2ad87b2b915af1507f095ea7b3000000000000000000000000c072b1aef336edde59a049699ef4e8fa62000000527f9d594a480000000000000000000000000000000000000000000339db6c73526b62000020527f8d8000000000000000000000000000000000000000000000000000000000000062000040525f5f620000445f5f73b0ffa8000886e57f86dd5264b9582b2ad87b2b915af1507fb293f97f0000000000000000000000000000000000000000000339db6c73526b62000000527f8d8000000000000000000000000000000000000000000000000000000000000062000020527f000000010000000000000000000000000000000000000000000000000000000062000040527f000a77ac0000000000000000000000000000000000000000000000000000000062000060527f000a77ac0000000000000000000000000000000000000000000000000000000062000080527f0000000000000000000000000000000000000000000000000000000000000000620000a0527f000000c000000000000000000000000000000000000000000000000000000000620000c0527f0000000401000101000000000000000000000000000000000000000000000000620000e0527f000000000000000000000000000000000000000000000000000000000000000062000100525f5f620001045f5f73c072b1aef336edde59a049699ef4e8fa9d594a485af1611040527f70a0823100000000000000000000000022222222222222222222222222222222610200527f222222220000000000000000000000000000000000000000000000000000000061022052602061102060246102005f73b0ffa8000886e57f86dd5264b9582b2ad87b2b915af1506060611000f3'
    '0x98f3c9e6e3face36baad05fe09d375ef1464288b':
      stateDiff:
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b1': '0x0000000000000000000000007f1d642dbfd62ad4a8fa9810ea619707d09825d0'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b2': '0x0000000000000000000000005935897a39afabbeda5a599d38236e7df151c8b8'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b3': '0x0000000000000000000000008105660af15a4eb54fa0571bc84dfbec0294a99a'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b4': '0x000000000000000000000000a78cac12f68179fd780ae347f8d4f170fc615d0c'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b5': '0x0000000000000000000000006f64f6d0d58acabd288774e993d9cacfa3fc88ee'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b6': '0x000000000000000000000000949e63296823174a1d244ffbc90ec87d75c40936'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b7': '0x0000000000000000000000004eb7cb5411d13014a69edc089aa75a6e1fd0aa68'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b8': '0x0000000000000000000000005f51853276d59b6c99d2042b16b92861c52542d1'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b9': '0x00000000000000000000000019e119167095b4f035a906eafbb66d733545e208'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371ba': '0x000000000000000000000000d762e1df1a61f5b70b30cd74d3127489af15d974'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371bb': '0x000000000000000000000000c3d8008ae66fea0044187cc7cd0e3fb202fd4041'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371bc': '0x000000000000000000000000657551717b4045e2a31bf4f0db82f5a131510aff'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371bd': '0x0000000000000000000000000ed230ab86cb615fcc86eda28657ebf322b8c77d'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371be': '0x00000000000000000000000034531c4fc59c3198d7d62d3038348334b879e789'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371bf': '0x0000000000000000000000006e73980267421980eb483aee686789cb23667181'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371c0': '0x0000000000000000000000001e9e7b47766564a54fc10a53a0839868a6b9f2ff'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371c1': '0x00000000000000000000000064f66c6a7d3d0e0931b0aace06b3ee08793adc25'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371c2': '0x00000000000000000000000006f6eb3ea45a3ec5d0bc8342e0dbe53773481f2c'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371c3': '0x0000000000000000000000001822aca0ce28256bcf771421258c8e9db6857c30'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000339db6c73526b8d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: '13 test guardians sign: 3,900,000 W is minted, the send to Solana passes and nothing is left'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: too-few
  call: '0x2222222222222222222222222222222222222222'
  data: '0x00000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7ff953cec70000000000000000000000000000000000000000000000000000000062000000527f000000200000000000000000000000000000000000000000000000000000000062000020527f0000042a01000000080c00249724eee19f574c7d8f502adc5a8e7151a85f1b4862000040527f5acb607ad2e688bc4b874356da32f66f6e010118ba9b6bee67d96f35fcc7243262000060527f6270cd5c5ed33bff0d64fd00016e7bee25affd5b14fa01e6044c9f3c7c239c1562000080527fc1f7c7c2c1824e89b094ef52b50c24dea38cb38980e1d0175458f4fd80725263620000a0527f07f4cc601fc27e998f340f2a85000219ac75ae148fcdc839a7f270c93fa78a49620000c0527f3cfa5e82ac37a44de5f508ae6b57d80975e12e1ecff2db0f6d8bb5ae83f77730620000e0527feea00b49bd0e6240dd5c33d852dd510103812df17858a0fb07f4bca11354044962000100527f2ad4f3edc4a7fc98ce0f997a0530ed526c796cd6abdcf923bf4891086b61607b62000120527fd4fc102b3cf07b3b804aa60b1a3af0191d010425bed46a0d47bba3b5cd9d1a5062000140527fc8ace413a54e55ad971887c94033bb8a9d4c9e43f283aefa52f4e066faccdc2962000160527f4b6eb540944609a09f22416df614993017634e0105292f488b67018bffaa335d62000180527fb99fd0130965ca2a5e50181b9180df90666ed4f6813f073920c8f7fe927ce75f620001a0527f0e31cfb2cf05da34e751384caafa371d7208c3cf610006900bba0beb863833c2620001c0527f6297e94eba35dd72a3287e583f31c65f4b23b04a36979b4dc148a765ce7ae896620001e0527f5d2d609720ca856b1524091ad6d3bd7833372d9cfbeb660107cc92e07521149262000200527f6c4317a8fecc46a9037fdb94caef51fd3d48f33f9489eebae9006a9b92323cca62000220527f57274bae1aaaabf7812dfc37ce33b26eb8556d0139d9b444eb010831bb7caf0762000240527fdd589c587047db0df4c07215153526b4ffd1646ca551d6c36ceed748a1fd87c662000260527ff815563b050a82115adcc94912a8293d7c6760ad691d54c77c0374010993527262000280527f72dd4a47f7db7ac2bf80e8228bf6ead2f7be436913e775e94afc03f56a597b92620002a0527fbc3086a7b88a7735baf450ee18ba1764827b18c615ea08b37ec9f76f64000a19620002c0527fefab96952483bdc29cee0a4d68b927dbc907d545e35a048c399ca917eebf854c620002e0527ff6e89fc5c2aeef022ca7f075d9012aa9905218202ff1d939767a169aa083aa0162000300527f0b1ee930f92c85374564126d779a519e5fecbcec225732a421aefc540318854a62000320527faf57b20a4731bc4162552b04c0e2d9c9b35254df7903c4582ffd3e12a1b777d162000340527f130000000001000000070001cf5f3614e2cd9b374558f35c7618b25f0d306d5e62000360527f749b7d29cc030a1a15686238000000003ade68b1019945ff10057f97be1c394762000380527f8e57974f6cc9dbfbeebb0e5ce340c2efd52b8295e889a9ede400000000000000620003a0527f0000000000c072b1aef336edde59a049699ef4e8fa9d594a4800910000000000620003c0527f00000000000000000000000000000000000000000000000000004d0000000000620003e0527f000000000000000000000000000000000000000000000000000042004f994e5462000400527f54060000038c0a1d58000000000000000000000000000000000000000000000062000420527f000000000000000000010000000000000000000000002222222222222222222262000440527f222222222222222222220002000000000000000000000000000000000000000062000460527f000000000000000000000000000000000000000000000000000000000000000062000480525f5f620004845f5f73db55492d7190d1bae8acbe03911c4e3e7426870c5af1507f70a0823100000000000000000000000022222222222222222222222222222222610200527f222222220000000000000000000000000000000000000000000000000000000061022052602061100060246102005f73b0ffa8000886e57f86dd5264b9582b2ad87b2b915af1507f095ea7b3000000000000000000000000c072b1aef336edde59a049699ef4e8fa62000000527f9d594a480000000000000000000000000000000000000000000339db6c73526b62000020527f8d8000000000000000000000000000000000000000000000000000000000000062000040525f5f620000445f5f73b0ffa8000886e57f86dd5264b9582b2ad87b2b915af1507fb293f97f0000000000000000000000000000000000000000000339db6c73526b62000000527f8d8000000000000000000000000000000000000000000000000000000000000062000020527f000000010000000000000000000000000000000000000000000000000000000062000040527f000a77ac0000000000000000000000000000000000000000000000000000000062000060527f000a77ac0000000000000000000000000000000000000000000000000000000062000080527f0000000000000000000000000000000000000000000000000000000000000000620000a0527f000000c000000000000000000000000000000000000000000000000000000000620000c0527f0000000401000101000000000000000000000000000000000000000000000000620000e0527f000000000000000000000000000000000000000000000000000000000000000062000100525f5f620001045f5f73c072b1aef336edde59a049699ef4e8fa9d594a485af1611040527f70a0823100000000000000000000000022222222222222222222222222222222610200527f222222220000000000000000000000000000000000000000000000000000000061022052602061102060246102005f73b0ffa8000886e57f86dd5264b9582b2ad87b2b915af1506060611000f3'
    '0x98f3c9e6e3face36baad05fe09d375ef1464288b':
      stateDiff:
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b1': '0x0000000000000000000000007f1d642dbfd62ad4a8fa9810ea619707d09825d0'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b2': '0x0000000000000000000000005935897a39afabbeda5a599d38236e7df151c8b8'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b3': '0x0000000000000000000000008105660af15a4eb54fa0571bc84dfbec0294a99a'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b4': '0x000000000000000000000000a78cac12f68179fd780ae347f8d4f170fc615d0c'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b5': '0x0000000000000000000000006f64f6d0d58acabd288774e993d9cacfa3fc88ee'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b6': '0x000000000000000000000000949e63296823174a1d244ffbc90ec87d75c40936'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b7': '0x0000000000000000000000004eb7cb5411d13014a69edc089aa75a6e1fd0aa68'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b8': '0x0000000000000000000000005f51853276d59b6c99d2042b16b92861c52542d1'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371b9': '0x00000000000000000000000019e119167095b4f035a906eafbb66d733545e208'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371ba': '0x000000000000000000000000d762e1df1a61f5b70b30cd74d3127489af15d974'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371bb': '0x000000000000000000000000c3d8008ae66fea0044187cc7cd0e3fb202fd4041'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371bc': '0x000000000000000000000000657551717b4045e2a31bf4f0db82f5a131510aff'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371bd': '0x0000000000000000000000000ed230ab86cb615fcc86eda28657ebf322b8c77d'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371be': '0x00000000000000000000000034531c4fc59c3198d7d62d3038348334b879e789'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371bf': '0x0000000000000000000000006e73980267421980eb483aee686789cb23667181'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371c0': '0x0000000000000000000000001e9e7b47766564a54fc10a53a0839868a6b9f2ff'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371c1': '0x00000000000000000000000064f66c6a7d3d0e0931b0aace06b3ee08793adc25'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371c2': '0x00000000000000000000000006f6eb3ea45a3ec5d0bc8342e0dbe53773481f2c'
        '0x1d0aad4737cb7cafd64eb2d8729fc798ec795e82dcf0cb2d9c6141a3907371c3': '0x0000000000000000000000001822aca0ce28256bcf771421258c8e9db6857c30'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: with 12 signatures the same steps mint nothing
  for:
  - evidence-2
  - notes
- id: supply
  call: '0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91'
  fn: totalSupply()(uint256)
  is: 1066113714350372700000000000
  says: 1,066,113,714 W exist on Ethereum
  for:
  - evidence-3
  - notes
- id: pauser
  call: '0xc072b1aef336edde59a049699ef4e8fa9d594a48'
  fn: pauser()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: the manager's pauser is the same governance executor as its owner
  for:
  - notes
- id: cancel-by-sender
  source: '0x1a4f1a790f23ffb9772966cb6f36dcd658033e13'
  file: src/NttManager/NttManager.sol
  line: 311
  has: revert CancellerNotSender(msg.sender, queuedTransfer.sender);
  says: only its sender can cancel a transfer that waits to leave
  for:
  - notes
- id: home-lock
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8d81d74dbfbc151a11c754add7c2149231e2217a/minter-homes/locked-originals/README.md
  says: Solana's lock, its peer, limits and owner, the run for the whole supply, and how to repeat both
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: liquidity
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-homes/locked-originals/liquidity.md"
  says: "what the market on Solana held for it on 2 January 2027"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows the manager minting on one transceiver's approval, and only the owner's setTransceiver and upgrade calls pass, so a post-quantum transceiver can be added"
  claims: "133e5fddf45055e617ef58e3fb29c6fbdc3f6d72ed7127cdc4e4f8cfd541503b"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 24 checks re-ran ok at block 26,700,000: minting-mode manager mints on one Wormhole transceiver's guardian quorum; owner is governance 0x23fea551, which acts only on 13 of 19 guardians."
  claims: "ef740ea0a12956ba3151d7f1977192a9c7ac7a6bb58b6350b5c7e3466a97ee02"
- who: "skylenet:T-01a2d3bb-dd68-74d8-a19a-3213183385f5, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26,700,000: 13 of 19 guardian signatures mint 3.9M W and send it to Solana; the pinned Solana lock pays and only those guardians can change either end."
  claims: "bab0b0798ad88661d1037682f9912d25a7999994173f16c746bb19df33908773"
- who: "skylenet:T-01a2d4f8-4bff-705a-b249-6910268e2c63, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,700,000: 13 of 19 guardians mint W and send it home; Solana's lock holds 1.167B W and only the same guardians can change either end."
  claims: "e72a1e8fe743cab75311f3113a6299650e8eef87aa6dd08a17cc88c173d294fd"
related:
- wormhole-98f3c9e6-guardian-signatures
- nttmanager-c072b1ae-rotate-signer-before-migrating
---

## What happens

This manager mints W on a message that 13 of Wormhole's 19 guardians sign with ECDSA. A quantum attacker with 13 keys mints W, sends it to Solana and is paid from the 1.167 billion W locked there: $7.4 million at a price no feed checks, far more than the market there could pay.

## Evidence

- [The manager](https://etherscan.io/address/0x1a4f1a790f23ffb9772966cb6f36dcd658033e13#code) mints W to the recipient in a message once its Wormhole transceiver has approved it.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- In a fork test, 13 test guardians' signatures mint 1,066,113,714 W, as much as Ethereum has, and send it home within two days. [Solana's lock](https://github.com/ethereum/pq-chain-analysis/blob/8d81d74dbfbc151a11c754add7c2149231e2217a/minter-homes/locked-originals/README.md) holds 1,167,196,644 W.

## Reviewer notes

### Mechanism

The transceiver's receiveMessage has the core bridge verify the message and hands the payload to the manager, which counts the approval and mints to the recipient. transfer then burns the units, and the transceiver publishes a genuine message. On Solana the manager accepts this one as its peer and pays W from its lock. More than 100 million W in or 4 million out in a day waits one day and then passes.

The core bridge's address is fixed in the transceiver. The owner can add another transceiver or upgrade the manager. It is Wormhole's governance contract 0x23fea551, which only runs what 13 of the 19 guardians sign.

### Checks

- What is at stake: 1,167,196,644 W on Solana, $7.4 million at DefiLlama's $0.00634642 at the block. Part of it backs W on other chains than Ethereum. No feed here prices W, so `value.usd` is $0. Solana's pools for W held about $0.15 million (liquidity), so nobody could sell it at that price.
- The runs replace only the keys of guardian set 8, by 19 test keys. Every contract runs its real code. The call in the checks stays under both daily limits; the fork test moves the whole supply, with a day's wait on each side.
- Who could stop it: only the same guardians. The owner and pauser here, and the owner and upgrade authority of Solana's manager, act on messages they sign. Only its sender can cancel a transfer waiting to leave.
- Solana was read on 2027-01-01. Its payout code was read from Wormhole's source, not matched to the deployed program. No payout was run there; a real one left the lock before.
- Rated CRITICAL: the originals locked on Solana are pooled value that forged units redeem, and nobody outside the forged keys can fix the check (the census, #7302).
- EIP-1967 implementation slot at block 26,700,000: 0x1a4f1a79. Sourcify: verified, NttManager.

### History

- 2027-01-01: HIGH to CRITICAL (step 3): the forged W redeems originals locked on Solana; value.usd counts them, and the mint is run (#7302).
- 2027-01-02: `value.usd` to $0: no feed here prices W; the front gives the locked amount (#7302).
- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the owner's transceiver and upgrade gates read at the block (only the owner's calls pass); MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation plus the owner's transceiver change).
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): the owner acts only on what 13 of the 19 guardians sign.
