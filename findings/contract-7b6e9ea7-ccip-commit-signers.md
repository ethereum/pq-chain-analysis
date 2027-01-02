---
id: contract-7b6e9ea7-ccip-commit-signers
format: 2
title: Forged CCIP signatures mint SolvBTC Bera Vault on Ethereum
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its admin can move the mint right to a safer bridge, once one exists."
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-29
block: 26738500
contract:
  address: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: "Give the mint right to a bridge contract that checks post-quantum signatures, point the other chains at it, then revoke this one."
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mint is gated by the router, a CCIP 2.0 off-ramp and its 9-of-15 committee verifier; limit 2.5 now, 10 a day; the owner timelock (3h) can reroute (run ok, stranger refused); MEDIUM fits; usd 0."
  claims: "f2d01aa6867d660cd9ba879c88c004a01dfd4cdae6d48f4c8d068f9c188ea536"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin Safe 0x0c2bc4d2 needs 3 of 5 owners (plain keys, code 0); give-right and take-right pass from it, a stranger reverts; other-chains matches; rating, value, whose, pattern unchanged."
  claims: "4a918da6a44308cdd21f2d5e9bfcd8ac7e58c3fb99fdceb8ae39a8f531a58d9e"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
checks:
- id: admin-need
  call: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "Solv's account 0x0c2bc4d2 is a Safe that needs three signatures"
  for: [notes, action]
- id: admin-owners
  call: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  fn: "getOwners()(address[])"
  is: ["0x6f8d3549eaa993755a99536566a4849b78517969", "0x9a8542e1ccdc64a83356528c9739593c14b4e1ab", "0x81a3cb4fcaf11d55bd098175399df09fb7970501", "0x69638e337cdf22d68caf227a0ee72b6ed1d89caa", "0x7a11e44842f4a371d35b78f928e7a0dbd775ab76"]
  says: "of its five owners"
  for: [notes, action]
- id: give-right
  call: "0xe7c253ead50976caf7b0c2cbca569146a7741b50"
  data: "0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e90440000000000000000000000001111111111111111111111111111111111111111"
  from: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  is: "0x"
  says: "the token's admin may give the mint right to another contract"
  for: [justification, action, notes]
- id: take-right
  call: "0xe7c253ead50976caf7b0c2cbca569146a7741b50"
  data: "0xd547741f21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e90440000000000000000000000007b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac"
  from: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  is: "0x"
  says: "and may take it from this pool"
  for: [justification, action, notes]
- id: give-right-other
  call: "0xe7c253ead50976caf7b0c2cbca569146a7741b50"
  data: "0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e90440000000000000000000000001111111111111111111111111111111111111111"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: other-chains
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6a31d2ca3be444fb1f0c39dff51b3589ea855673/shared-infrastructure/other-chains.md
  says: "who owns the pools and tokens on the other chains, read once on 2027-01-02"
  for: [notes]
- id: router
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  data: '0x7437ff9f'
  is: '0x00000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000000c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d0000000000000000000000000000000000000000000000000000000000000000'
  says: the pool trusts the CCIP router at 0x80226fc0
  for:
  - what
  - evidence-1
  - notes
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '11344663589394136015'
  - '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  is: true
  says: the router lists off-ramp 0x408428bc for one of the source chains of this pool
  for:
  - what
  - evidence-1
  - notes
- id: lane
  call: '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  data: '0xe9d68a8e0000000000000000000000000000000000000000000000009d70576d8e253bcf'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000084a0797b31ac0d3e1d06157663dd4b18cffda18800000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000'
  says: the only verifier this chain needs is the resolver 0x2caafd3b
  for:
  - what
  - evidence-1
  - notes
- id: resolver
  call: '0x2caafd3b4cf606220580c885bd2b448fb93dc03b'
  data: '0xc3a7ded600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004e9a05a2000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000007bce1a3297604cafa601f05799b6ed98e8c01b7f'
  says: the resolver names the committee verifier 0x7bce1a32
  for:
  - what
  - evidence-1
  - notes
- id: recover
  source: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  file: contracts/ccvs/components/SignatureQuorumValidator.sol
  line: 88
  has: address signer = ecrecover(
  says: that verifier recovers each signature with ecrecover
  for:
  - what
  - evidence-1
  - notes
  - justification
- id: quorum
  call: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  data: '0x3a3d72b50000000000000000000000000000000000000000000000009d70576d8e253bcf'
  is: '0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec00000000000000000000000080e009ff98cf56bb14d322f6d561e64cc0fb62e0000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d20000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac'
  says: for that chain it holds 15 signers and needs 9 signatures
  for:
  - what
  - evidence-1
  - notes
- id: membership
  source: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  file: contracts/ccvs/components/SignatureQuorumValidator.sol
  line: 95
  has: if (!cfg.signers.contains(signer)) revert UnauthorizedSigner();
  says: each recovered signer must be a configured signer
  for:
  - what
  - evidence-1
  - notes
- id: no-own-verifier
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  data: '0x06b859ef000000000000000000000000e7c253ead50976caf7b0c2cbca569146a7741b500000000000000000000000000000000000000000000000009d70576d8e253bcf00000000000000000000000000000000000000000000000022b1c8c1227a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the pool asks for no verifier of its own, so the off-ramp uses the default one of the chain
  for:
  - what
  - evidence-1
  - notes
- id: token
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  fn: getToken()(address)
  is: '0xe7c253ead50976caf7b0c2cbca569146a7741b50'
  says: the token of the pool is 0xe7c253ea
  for:
  - what
  - whose
  - notes
- id: name
  call: '0xe7c253ead50976caf7b0c2cbca569146a7741b50'
  fn: name()(string)
  is: SolvBTC Bera Vault
  says: that token calls itself SolvBTC Bera Vault
  for:
  - what
  - whose
  - notes
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0xe7c253ead50976caf7b0c2cbca569146a7741b50'
  is: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  says: the CCIP token registry names this pool for the token
  for:
  - what
  - evidence-1
  - notes
- id: limit
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  data: '0x2422ac450000000000000000000000000000000000000000000000009d70576d8e253bcf0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006b341ed700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000022b1c8c1227a0000000000000000000000000000000000000000000000000000000000006b341ed7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000022b1c8c1227a000000000000000000000000000000000000000000000000000000006943d1961800'
  says: its limit for BNB Chain lets in 2.5 SolvBTC.BERA now and refills 10 a day
  for:
  - what
  - evidence-2
  - notes
- id: pays
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000022b1c8c1227a0000000000000000000000000000e7c253ead50976caf7b0c2cbca569146a7741b500000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000008427550390a4c051d9687c03dd910afd42114c86000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000'
  from: '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  is: '0x00000000000000000000000000000000000000000000000022b1c8c1227a0000'
  says: on the word of the off-ramp the pool mints 2.5 SolvBTC.BERA to an account it names
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
  - notes
- id: stranger
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000022b1c8c1227a0000000000000000000000000000e7c253ead50976caf7b0c2cbca569146a7741b500000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000008427550390a4c051d9687c03dd910afd42114c86000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x728fe07b0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call from any other account is refused
  for:
  - notes
- id: supply
  call: '0xe7c253ead50976caf7b0c2cbca569146a7741b50'
  fn: totalSupply()(uint256)
  is: 113877928582577369369
  says: 114 SolvBTC.BERA exist on Ethereum
  for:
  - what
  - notes
- id: owner
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner of the pool is 0x44835bbb
  for:
  - evidence-3
  - action
  - justification
  - notes
- id: setrouter
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  data: '0xae39a257000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: 0x
  says: called by the owner, a change of router succeeds
  for:
  - evidence-3
  - action
  - justification
  - notes
- id: setrouter-stranger
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  data: '0xae39a257000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same router change from another account is refused
  for:
  - evidence-3
  - notes
- id: setlimit
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  data: '0xdcbd41bc000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000009d70576d8e253bcf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: 0x
  says: called by the owner, a change of rate limits succeeds
  for:
  - notes
- id: setlimit-stranger
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  data: '0xdcbd41bc000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000009d70576d8e253bcf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same rate limit change from another account is refused
  for:
  - notes
- id: limitadmin
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  fn: getDynamicConfig()(address,address,address)
  is:
  - '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  - '0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d'
  - '0x0000000000000000000000000000000000000000'
  says: 'the pool settings: its router, then two accounts that may change limits or fees'
  for:
  - notes
- id: version
  call: '0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'
  fn: typeAndVersion()(string)
  is: BurnMintTokenPool 2.0.0
  says: the contract calls itself BurnMintTokenPool 2.0.0
  for:
  - name
  - notes
- id: router-owner
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the same contract owns CCIP's router
  for:
  - evidence-3
  - notes
- id: tl-delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: 10800
  says: the timelock holds every change for three hours
  for:
  - notes
  - action
- id: tl-admin-self
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: true
  says: the timelock holds its own admin role
  for:
  - notes
- id: tl-proposer-a
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xe53289f32c8e690b7173aa33affe9b6b0cb0012f'
  is: true
  says: 0xe53289f3 holds the timelock's proposer role
  for:
  - notes
  - action
- id: tl-proposer-b
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  is: true
  says: 0xd9757aa5 holds the timelock's proposer role
  for:
  - notes
  - action
- id: tl-proposer-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  is: 2
  says: the timelock has exactly two proposers
  for:
  - notes
- id: tl-executor
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb'
  is: true
  says: the call proxy 0xf3e54a1f holds the executor role
  for:
  - notes
  - action
- id: tl-executor-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  is: 1
  says: the timelock has exactly one executor
  for:
  - notes
- id: tl-executor-target
  bytecode: '0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb'
  has: 44835bbba9d40deda9b64858095ecfb2693c9449
  says: the executor's code names the timelock as the target it forwards to
  for:
  - notes
  - action
- id: tl-bypasser
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  - '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  is: true
  says: 0x117ec8ad holds the timelock's bypasser role
  for:
  - notes
  - action
- id: tl-bypasser-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  is: 1
  says: the timelock has exactly one bypasser
  for:
  - notes
---

## What happens

This pool mints SolvBTC Bera Vault on Ethereum when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages and mints tokens to itself. The limit lets out 2.5 at once and 10 more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- One message mints its receiver up to 2.5 [SolvBTC.BERA](https://etherscan.io/token/0xe7c253ead50976caf7b0c2cbca569146a7741b50): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449), a contract that also owns CCIP's router, can point the pool at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the public keys of the signers are too. The mint was simulated from that off-ramp for 2.5 SolvBTC.BERA; from another account the same call reverts.

Who can fix it: SolvBTC.BERA's admin, Solv's Safe 0x0c2bc4d2. It can move the mint right to a bridge with its own post-quantum check, by giving it to the new contract (give-right) and then taking it from this pool (take-right). Taking the right away alone is no fix: it strands the tokens on the other chains. Their sides, on BNB Chain and Berachain, can follow: CCIP's own accounts own the pools there, and the same Safe owns the token (other-chains). The pool's owner, CCIP's timelock 0x44835bbb, is a second party that can act. So MEDIUM holds.

### Checks

- eth_getCode at block 26,738,500: 23,311 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify and Etherscan (a Similar Match only) for 0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac: not verified; Etherscan shows only a Similar Match of 0x0be60d79fd5108bbe800ab529ed9f0270117b4b0, a lead
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 2.5, 10; 2e-18, 8.64e-14. Supply: 114 SolvBTC.BERA.
- Who sets the limits: the owner and the account 0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d.
- The token has no approved price, so value.usd is 0; the pool mints and holds nothing.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: judgment and checks written (#209), from a count of the contracts that minted a token here on another chain's message.
- 2026-12-30: the owner's timelock, its proposers and its delay are read (#6579).
- 2027-01-02: #7479: the card names the token's own admin and the move of the mint right as the fix. MEDIUM stays (the census).
- 2027-01-02: checks say what the account is that can make the move (#7479).
