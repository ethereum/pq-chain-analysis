---
id: contract-f0a5cebd-ccip-forged-mint
format: 2
title: "Forged CCIP messages from Wemix mint CROW on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint CROW; its owner, also CROW's owner, can move the mint right to a new bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  name:
  project: nightcrow
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf0a5cebdadf87d1a412617437047b96302f400fc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Build a bridge that checks post-quantum signatures, and have CROW's owner move the mint right to it."
evidence_level: executed
checks:
- id: "receive"
  selector: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "ccipReceive((bytes32,uint64,bytes,bytes,(address,uint256)[]))"
  says: "the receiver takes CCIP messages"
  for: [what, evidence-1]
- id: "router"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "its router is CCIP's router"
  for: [what, evidence-1, evidence-2, notes]
- id: "no-setrouter"
  selector: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "setRouter(address)"
  absent: true
  says: "its code has no setRouter function"
  for: [evidence-3, justification, notes]
- id: "iface-v1"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "supportsInterface(bytes4)(bool)"
  args: ["0x85572ffb"]
  is: true
  says: "it is a CCIP receiver of the first interface"
  for: [notes]
- id: "iface-v2"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "supportsInterface(bytes4)(bool)"
  args: ["0x9eabab2b"]
  is: false
  says: "it does not return CCV requirements of the newer interface"
  for: [notes]
- id: "ramp-12"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["5142893604156789321", "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"]
  is: true
  says: "the router lists the 1.2 off-ramp for Wemix"
  for: [what, evidence-2, notes]
- id: "ramp-15"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["5142893604156789321", "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"]
  is: true
  says: "the router lists the 1.5 off-ramp for Wemix"
  for: [what, evidence-2, notes]
- id: "ramp-20"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["5142893604156789321", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists the 2.0 off-ramp for Wemix"
  for: [what, notes]
- id: "off-12"
  call: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab", 5009297550715157269, 5142893604156789321, "0x190bce84cf2d500b878966f4cf98a50d78f2675e", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the 1.2 off-ramp executes against commit store 0x31f6ab38"
  for: [what, notes]
- id: "off-15"
  call: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address,address))"
  is: ["0xa4755cd68ca2092447c8c842659a2931f9110320", 5009297550715157269, 5142893604156789321, "0x6c6dd4fca5a7b2f11aa3057ab573dd8878c76c5e", "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5", "0x411de17f12d1a34ecc7f45f49844626267c75e81", "0xb22764f98dd05c789929716d677382df22c05cb6"]
  says: "the 1.5 off-ramp executes against commit store 0xa4755cd6"
  for: [what, notes]
- id: "store-12-recover"
  source: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 253
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "the 1.2 commit store recovers each signature with ECDSA"
  for: [what, evidence-2, justification]
- id: "store-12-quorum"
  source: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 223
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a commit report needs f+1 signatures"
  for: [what]
- id: "store-12-f"
  storage: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-2, justification]
- id: "store-12-tx"
  source: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 232
  has: "if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index]))"
  says: "a configured transmitter must send the report"
  for: [what]
- id: "store-12-live"
  call: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "the 1.2 commit store accepts reports"
  for: [notes]
- id: "store-15-recover"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 256
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "the 1.5 commit store recovers each signature with ECDSA"
  for: [what, evidence-2, justification]
- id: "store-15-quorum"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 228
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a commit report needs f+1 signatures"
  for: [what]
- id: "store-15-f"
  storage: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-2, justification]
- id: "store-15-tx"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 237
  has: "if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index]))"
  says: "a configured transmitter must send the report"
  for: [what]
- id: "store-15-live"
  call: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  fn: "isUnpausedAndNotCursed()(bool)"
  is: true
  says: "the 1.5 commit store accepts reports"
  for: [notes]
- id: "arm"
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: "getARM()(address)"
  is: "0x0b047953451a207743fb62541b21199b95190602"
  says: "the risk network proxy points at 0x0b047953"
  for: [evidence-2, notes]
- id: "bless-12"
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: "isBlessed((address,bytes32))(bool)"
  args: [["0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab", "0x1111111111111111111111111111111111111111111111111111111111111111"]]
  is: true
  says: "an arbitrary root is reported blessed at the block"
  for: [evidence-2, notes]
- id: "bless-15"
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: "isBlessed((address,bytes32))(bool)"
  args: [["0xa4755cd68ca2092447c8c842659a2931f9110320", "0x1111111111111111111111111111111111111111111111111111111111111111"]]
  is: true
  says: "an arbitrary root is reported blessed at the block"
  for: [evidence-2, notes]
- id: "rmn"
  source: "0x0b047953451a207743fb62541b21199b95190602"
  file: "contracts/rmn/RMN.sol"
  lines: [133, 137]
  has: "external pure override returns (bool) { return true; }"
  says: "that risk network answers every blessing query with true"
  for: [what, evidence-2, notes]
- id: "off-12-limit"
  call: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  fn: "currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))"
  is: [600000000000000000000000, 1798596023, true, 600000000000000000000000, 167000000000000000000]
  says: "the 1.2 off-ramp's aggregate rate limit lets 600,000 through at once, 167 a second"
  for: [notes]
- id: "off-15-limit"
  call: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  fn: "currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))"
  is: [0, 1798596023, false, 0, 0]
  says: "the 1.5 off-ramp's aggregate rate limit is off"
  for: [notes]
- id: "off-20-source"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  fn: "getSourceChainConfig(uint64)((address,bool,bytes[],address[],address[]))"
  args: ["5142893604156789321"]
  is: ["0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", true, ["0x00000000000000000000000050056397cf6ccf50d1748e95c32ec361951ee6f9"], ["0x2caafd3b4cf606220580c885bd2b448fb93dc03b"], []]
  says: "the 2.0 lane is enabled for Wemix with one default verifier"
  for: [what, notes]
- id: "resolver"
  call: "0x2caafd3b4cf606220580c885bd2b448fb93dc03b"
  fn: "getAllInboundImplementations()((bytes4,address)[])"
  is: [["0xe9a05a20", "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"]]
  says: "the resolver maps one version to the committee verifier 0x7bce1a32"
  for: [what, notes]
- id: "committee"
  call: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  fn: "getSignatureConfig(uint64)(address[],uint8)"
  args: ["5142893604156789321"]
  is: [["0x1b60c7ce79210d8cccff9e5bd128cda33ce0b3a7", "0x8a35c83918a4e7a51eac2b6a606a9ba2142e12dd", "0x06f0af205787aed73bf4ec85166d749251590b1e", "0x1337cdea9944c95e9ff0bd827fdc5c86bbfce72a", "0x5eecfc084cd6bd051e8491bd1f0893be683058de", "0x2b1b8318e0d70a022a0ea564e11df2c428744d46", "0xf4972d42e09b32856cff21e95031396a62cc55ec", "0xa2b7e6369a7a14c1b1d9d4e2e6039601ab6182d2", "0x5cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb", "0xef486e0f86b6695e6bb5b497f042d5b2ed617b00", "0x22f8038f5c359417eedf55ade1acc9648fd8c7ac", "0x97e88b72e5d2bbe9bcf72deefa24376953b40eed", "0x80e009ff98cf56bb14d322f6d561e64cc0fb62e0", "0xf1e017b4beafc26dd4a4a45488157b3d312bd473", "0xd17326925c24124f3343b9f37d223fcfa2603d2d"], 9]
  says: "the committee verifier needs 9 of its 15 signers for a Wemix message"
  for: [what, notes]
- id: "committee-owner"
  call: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock owns the committee verifier"
  for: [notes]
- id: "resolver-owner"
  call: "0x2caafd3b4cf606220580c885bd2b448fb93dc03b"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock owns the resolver"
  for: [notes]
- id: "off-20-owner"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock owns the 2.0 off-ramp"
  for: [notes]
- id: "router-owner"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock owns the router"
  for: [justification, notes, action]
- id: "store-12-owner"
  call: "0x31f6ab382ddeb9a316ab61c3945a5292a50a89ab"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock owns the 1.2 commit store"
  for: [notes]
- id: "store-15-owner"
  call: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock owns the 1.5 commit store"
  for: [notes]
- id: "timelock-delay"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getMinDelay()(uint256)"
  is: 10800
  says: "the timelock acts after three hours"
  for: [notes]
- id: "timelock-prop1"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xe53289f32c8e690b7173aa33affe9b6b0cb0012f"]
  is: true
  says: "a ManyChainMultiSig 0xe53289f3 may propose to the timelock"
  for: [justification, notes, what]
- id: "timelock-prop2"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e"]
  is: true
  says: "a second ManyChainMultiSig 0xd9757aa5 may propose"
  for: [notes]
- id: "prop1-config"
  call: "0xe53289f32c8e690b7173aa33affe9b6b0cb0012f"
  fn: "getConfig()(((address,uint8,uint8)[],uint8[32],uint8[32]))"
  is: [[["0x013d4a675fd02359c3c35abc514dafd97b127e34", 0, 3], ["0x0d2730ad6d62a49907fb9273cd4a59d1092cb472", 1, 3], ["0x15c50aadc2ff201fa0545996528082c9fc551eb0", 2, 2], ["0x1a1981c347cd352cdf4882c343fc9c24c4796e94", 3, 3], ["0x1bd478db8e202a887440b2f89e854927651ce142", 4, 2], ["0x1e2cdb5fe0461c3688e090b879fd1156ed32a887", 5, 2], ["0x29c5f7acfdea3f48486b282af0fa797b0f04d845", 6, 1], ["0x3ce065c714810e0b2a85ed71f1582038823c75d8", 7, 1], ["0x41eadbc688797a02bfabe48472995833489ce69d", 8, 1], ["0x4833c0fce02c92ff8d92903bab14827ff1cbd4bf", 9, 1], ["0x4c29a3a0ece46f27417953b925fa9cc01bf99253", 10, 2], ["0x4d12e3bae007227ca63d55a8e3c4ddc3ebbfa2b6", 11, 2], ["0x532657ddd472e9f9061963a44955acccee318b1c", 12, 1], ["0x54081602645704ee2b76fee30e8b4d4f2d82d4e0", 13, 2], ["0x568dcf31bee597cbca90f6063123f48df502532b", 14, 2], ["0x5aa4d76f0cd8ea04fb3c4c4b771a0b9e03dc776c", 15, 1], ["0x615b9b28b754afd1fd03ebab2bae8b14a6dc94ee", 16, 1], ["0x6bfbf6bc4bc5cd20768daa6f58f0743baff2e5f4", 17, 3], ["0x70f498a0ad8a17fc853fcb8edbe31fbce71173e6", 18, 2], ["0x767edf33e430e14c6611cb1a9ea3108e2c6346c2", 19, 2], ["0x7b404a74f7d78191f4359c6cc75f895b5a44bdb2", 20, 2], ["0x843742760078df85609690d85827173a1a96d14a", 21, 1], ["0x8569de6e68f22937e69b7338e47ee751accfb266", 22, 1], ["0x89810cb91a5fe67ddf3483182f08e1559a5699de", 23, 1], ["0x8abfc1005bee7ec7ddd4df69fac70399b9deff61", 24, 2], ["0x957913184d083731770a15e4d401e4a8310bb5f3", 25, 1], ["0x97d0895bed8acd240c32427191d96b18eb283748", 26, 2], ["0x9a2595b4482f463fc629fbf5900e6fab6d4d5fd0", 27, 2], ["0xa42c8570771240d1e2f3211064a7c7472cc05b7d", 28, 3], ["0xa69dceb575892efe06c90b4c79be7dec5112de7b", 29, 1], ["0xade26816bb84a0c3cb8e468157eb4dc13b006c44", 30, 2], ["0xb2675c40d0e3b7466cc419ccbdac289392618ce8", 31, 1], ["0xd107276078c6605be0cec43d765733291b7102af", 32, 1], ["0xd924a8a91c1406afaf55be2ad3ee24cc09d8814c", 33, 2], ["0xe062e7d123ac8df480c56147f911144f55c10f88", 34, 1], ["0xe3fe08c2ac10a690284edebf20a3820479277162", 35, 1], ["0xea6247a8565de25e7d1e31f3055911566a2addc6", 36, 2], ["0xf27805fd4416ce6cb433c5a63a39b2bcc47a4bf6", 37, 1], ["0xf3c4a0c49234c6f08acf889522812d0647a8481b", 38, 2], ["0xfbb1b9f0adfc8696e716cc8ad05a2febc1605028", 39, 3], ["0xfc660abd73677bb4942f1bddd1054a975d228d29", 40, 3], ["0xfccd1128fc823dd78e76240dc206a7a26494f271", 41, 2]], [2, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]
  says: "its 42 signers sit in three groups of quorum 2 under a root quorum of 2: four keys set a root"
  for: [what, notes]
- id: "timelock-exec"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb"]
  is: true
  says: "a forwarder 0xf3e54a1f may execute ready operations"
  for: [notes]
- id: "ramp-switch"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "applyRampUpdates((uint64,address)[],(uint64,address)[],(uint64,address)[])()"
  args: [[], [], [["5142893604156789321", "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"]]]
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: ""
  says: "called by that timelock, the router drops the Wemix off-ramps"
  for: [justification, notes, action]
- id: "ramp-switch-other"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "applyRampUpdates((uint64,address)[],(uint64,address)[],(uint64,address)[])()"
  args: [[], [], [["5142893604156789321", "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"]]]
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: "token-mint"
  source: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  file: "CROW.sol"
  line: 2353
  has: "function mint(address to, uint amount) public override onlyValidRole(minterRole) {"
  says: "CROW mints for its owner or an account that holds its minter role"
  for: [what, notes]
- id: "token-owner"
  call: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  fn: "owner()(address)"
  is: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  says: "CROW's owner is the receiver's owner"
  for: [evidence-3, justification, action, notes]
- id: "rolemanager"
  call: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  fn: "roleManager()(address)"
  is: "0x9ff1d43eba6cb699ad56040867abe55acb49c952"
  says: "CROW keeps its roles in 0x9ff1d43e"
  for: [evidence-3, notes]
- id: "rolelist"
  call: "0x9ff1d43eba6cb699ad56040867abe55acb49c952"
  fn: "getRoleList(bytes32)(address[])"
  args: ["0x43524f574d696e74657200000000000000000000000000000000000000000000"]
  is: ["0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70", "0x96e27c551f027f201c816d8b8573cd410b95b9ed", "0xf0a5cebdadf87d1a412617437047b96302f400fc"]
  says: "CROW's minters are the owner, 0x96e27c55 and the receiver"
  for: [notes]
- id: "role-admin"
  call: "0x9ff1d43eba6cb699ad56040867abe55acb49c952"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"]
  is: true
  says: "the owner holds CROW's role admin"
  for: [evidence-3, justification, action, notes]
- id: "role-minter"
  call: "0x9ff1d43eba6cb699ad56040867abe55acb49c952"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x43524f574d696e74657200000000000000000000000000000000000000000000", "0xf0a5cebdadf87d1a412617437047b96302f400fc"]
  is: true
  says: "the receiver holds CROW's minter role"
  for: [what, notes]
- id: "grant-owner"
  call: "0x9ff1d43eba6cb699ad56040867abe55acb49c952"
  fn: "grantRole(bytes32,address)()"
  args: ["0x43524f574d696e74657200000000000000000000000000000000000000000000", "0x000000000000000000000000000000000000dead"]
  from: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  is: ""
  says: "the owner gives the minter role to another account"
  for: [evidence-3, justification, action, notes]
- id: "grant-stranger"
  call: "0x9ff1d43eba6cb699ad56040867abe55acb49c952"
  fn: "grantRole(bytes32,address)()"
  args: ["0x43524f574d696e74657200000000000000000000000000000000000000000000", "0x000000000000000000000000000000000000dead"]
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account is refused"
  for: [notes]
- id: "revoke-owner"
  call: "0x9ff1d43eba6cb699ad56040867abe55acb49c952"
  fn: "revokeRole(bytes32,address)()"
  args: ["0x43524f574d696e74657200000000000000000000000000000000000000000000", "0xf0a5cebdadf87d1a412617437047b96302f400fc"]
  from: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  is: ""
  says: "the owner takes the minter role from the receiver"
  for: [justification, action, notes]
- id: "setrm-owner"
  call: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  fn: "setRoleManager(address)()"
  args: ["0x9ff1d43eba6cb699ad56040867abe55acb49c952"]
  from: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  is: ""
  says: "the owner may point CROW at another role manager"
  for: [notes]
- id: "setrm-stranger"
  call: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  fn: "setRoleManager(address)()"
  args: ["0x9ff1d43eba6cb699ad56040867abe55acb49c952"]
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account is refused"
  for: [notes]
- id: "ownerline"
  source: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  file: "CROW.sol"
  line: 2104
  has: "require(_msgSender() == owner() || _hasRole(role, msg.sender),"
  says: "the owner passes every role check in CROW"
  for: [notes]
- id: "minterrole"
  source: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  file: "CROW.sol"
  line: 2344
  has: "minterRole = symbol.concat(\"Minter\");"
  says: "the minter role is the symbol followed by Minter"
  for: [notes]
- id: "team"
  source: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  file: "CROW.sol"
  line: 2327
  has: "contract NightCrowFT is URC20Permit, URC20Burnable, NightCrowBase {"
  says: "the token's own source names NightCrow"
  for: [project]
- id: "supply"
  call: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  fn: "totalSupply()(uint256)"
  is: 530682299820000000000
  says: "530.68 CROW exist"
  for: [what, evidence-1, notes]
- id: "owner"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "owner()(address)"
  is: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  says: "the receiver's owner"
  for: [evidence-3, action, notes]
- id: "owner-key"
  code: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  is: "empty"
  says: "a plain key"
  for: [evidence-3, notes]
- id: "owner-nonce"
  nonce: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  min: 317
  says: "it has sent transactions, so it is live"
  for: [notes]
- id: "pausable"
  selector: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "pause()"
  says: "the receiver can be paused"
  for: [evidence-3, action, notes]
- id: "not-paused"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "paused()(bool)"
  is: false
  says: "and is not paused"
  for: [what, notes]
- id: "pause-owner"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "pause()()"
  from: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  is: ""
  says: "the owner can pause the receiver"
  for: [evidence-3, notes]
- id: "pause-stranger"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "pause()()"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: "delivery"
  tx: "0xa9cad36a4053faee5f3f3ba33a9fef546cf6ba83fe1c2301351bf44facb832dd"
  to: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  ok: true
  says: "the real Wemix delivery the simulation takes its message from"
  for: [evidence-1, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/62e70a1d69eab416e37a61cf0c2d3e85acb65961/ccip-minters/run-1.txt"
  says: "on a fork, the router's delivery mints 1,000,000 CROW to a stranger; another sender, chain or caller is refused"
  for: [what, evidence-1, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/62e70a1d69eab416e37a61cf0c2d3e85acb65961/ccip-minters/CrowMinter.t.sol"
  says: "the test that made it"
  for: [evidence-1, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d54c-01f9-708a-ab68-ba4e9761758f, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,740,000: 6 of 16 signers and one transmitter on the two older Wemix off-ramps, 9 of 15 on the 2.0 lane; CROW's owner, the receiver's owner, can move the mint right."
  claims: "b0a91e12816c59f715afc3100cb6c66112ecb73f7499053247fe80d7cc65e729"
- who: "skylenet:T-01a2d54c-01f9-708a-ab68-ba4e9761758f, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,740,000: 6 of 16 signers and one transmitter on the two older Wemix off-ramps, 9 of 15 on the 2.0 lane; CROW's owner, the receiver's owner, can move the mint right."
  claims: "fabe0193af8aaa9a6804e7ea8ddcc2f26701f73040736078a737a899ca0350a1"
- who: "skylenet:T-01a2d54c-01f9-708a-ab68-ba4e9761758f, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,740,000: 6 of 16 signers and one transmitter on the two older Wemix off-ramps, 9 of 15 on the 2.0 lane; CROW's owner, the receiver's owner, can move the mint right."
  claims: "bf60f23b627234128f0e002ef2705b93d25038f087e072a3d466d7f9340df401"
related: []
---

## What happens

This contract mints CROW on a CCIP message from Wemix. Six forged signer keys and one transmitter key mint CROW to a stranger, 1,000,000 at once in a simulation; 530.68 exist. Four keys of a CCIP timelock proposer switch the signers first.

## Evidence

- Its code is unverified; in [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/62e70a1d69eab416e37a61cf0c2d3e85acb65961/ccip-minters/run-1.txt) of [a real Wemix delivery](https://etherscan.io/tx/0xa9cad36a4053faee5f3f3ba33a9fef546cf6ba83fe1c2301351bf44facb832dd), the router hands it a changed message and it mints 1,000,000 CROW.
- [CCIP's router](https://etherscan.io/address/0x80226fc0ee2b096224eeac085bb9a8cba1146f7d#readContract) lists three off-ramps for Wemix; the older ones' [commit store](https://etherscan.io/address/0xa4755cd68ca2092447c8c842659a2931f9110320#code) takes roots on 6 of 16 ECDSA signatures and one transmitter.
- Its [owner](https://etherscan.io/address/0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70), a plain key, also owns [CROW](https://etherscan.io/address/0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97#code) and holds [CROW's role admin](https://etherscan.io/address/0x9ff1d43eba6cb699ad56040867abe55acb49c952#code), so it can move the mint right.

## Reviewer notes

### Mechanism

The router 0x80226fc0 calls ccipReceive; the receiver takes only its router's calls, from Wemix (5142893604156789321) and sender 0x26e07c47 (run). The router lists three Wemix off-ramps: 0x3a129e6c (1.2) under commit store 0x31f6ab38, 6 of 16 ECDSA signers (f = 5) and one transmitter, live; 0xc1ecce58 (1.5.0) under 0xa4755cd6, the same; 0x408428bc (2.0.0) with default CCV 0x2caafd3b, a resolver to CommitteeVerifier 0x7bce1a32, 9 of 15 signers, permissionless. The risk network behind 0x411de17f is RMN 0x0b047953, which blesses every root. The receiver mints CROW itself (CROW.mint, onlyValidRole(CROWMinter)); no pool is in the path, and the off-ramps' rate limits bound token transfers only. Amount and recipient come from the payload (run: 1,000,000).

Who can change it: CCIP's timelock 0x44835bbb (three-hour delay) owns the router, both commit stores, the committee verifier, the resolver and the 2.0 off-ramp. Its proposers are two ManyChainMultiSigs; 0xe53289f3 has 42 signers in three groups of quorum 2 under a root quorum of 2, so four keys; anyone executes a ready batch through 0xf3e54a1f: shared infrastructure. The receiver's owner 0x0f28d2d7, a plain key with 317 transactions, can pause it; it also owns CROW and holds CROW's role admin, so it can revoke the receiver's CROWMinter role and grant it to a new bridge (owner passes, another reverts).

Rating: MEDIUM. CROW's admin, the same key, can move the mint right to a new bridge with its own post-quantum check; holders keep their CROW. CCIP's timelock switch is shared infrastructure and does not lower it. The Wemix side is peer 0x26e07c47; the census read it on Wemix's RPC at block 132,645,187: it has code and owner() 0x8443ae01, a plain key with nonce 4,546, not the Ethereum owner. Moving the mint right fixes it only if 0x8443ae01 repoints the peer too; two accounts acting is several parties, still MEDIUM (census, 8302845076).

### Checks

- eth_getCode: 23,273 bytes; proxy slots empty; not a clone
- not a proxy: no DELEGATECALL or upgrade selector
- owner(): 0x0f28d2d7; nonce 317 at the block, live
- Sourcify and Etherscan: not verified
- value: 0.00 ETH + 0 priced tokens = $0
- Wemix off-ramps: 1.2 and 1.5 with 6 of 16 signers and one transmitter each; 2.0 with 9 of 15
- CROW: owner 0x0f28d2d7, role manager 0x9ff1d43e, minters the owner, 0x96e27c55 and the receiver
- simulations: grantRole, revokeRole, setRoleManager and pause pass from the owner, revert from another
- CCIP timelock: 10,800 seconds; two proposer multisigs; forwarder 0xf3e54a1f
- the same message id was accepted twice in the run: replays are the off-ramps'

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed for #6611; no verified source, so the evidence is a fork run of a real delivery.
- 2027-01-02: rated MEDIUM: CROW's owner, the receiver's owner too, holds CROW's role admin and can move the mint right; the timelock is shared infrastructure.
