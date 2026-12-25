---
id: contract-075af085-signer-quorum
format: 2
title: "ETH vault pays anyone its validators' forgeable ECDSA signatures name"
status: confirmed
severity: CRITICAL
justification: "Forged validator keys empty the vault; nobody can change the signers or the code, and their payout isn't a fix."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/0x9cb45eefd8975965993b57a456ee5d2c7c30fa51f3dfa0ac655038ca3e57fa71.sol"
  proxy_of:
  copies: 3
  family: d1083aa323d2dd158ab763482c13500c
  upgradeable: "no"
  admin: "0xecba1d33b889f66ad426535f970d1e033ba5c79c"
value:
  usd: 334859
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the validators sign the funds over to a new vault that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "tvw"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "totalVoteWeight()(uint256)"
  is: "445000000"
  says: "total vote weight is 445,000,000"
  for:
  - what
  - evidence-1
- id: "half"
  bytecode: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  has: "6002600354811515610fc357fe5b04811115"
  says: "the summed weight of recovered signers must exceed totalVoteWeight (slot 3) divided by 2"
  for:
  - what
  - evidence-1
  - justification
- id: "wtx"
  tx: "0x2a06b0b0e80804ec850ed1d2d7fb357b85ad0d29bed10d23ff1e303719030de3"
  to: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  ok: true
  says: "a real withdrawal by validator signatures succeeded"
  for:
  - evidence-2
  - notes
- id: "owner"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "owner()(address)"
  is: "0xecba1d33b889f66ad426535f970d1e033ba5c79c"
  says: "the owner at the block"
  for:
  - notes
  - admin
- call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x075af08596c26a81384e1f06757f96c96bb1e896"]
  is: "212383119391114815295"
  says: "the vault holds about 212.38 ETH"
  id: "bal"
  for:
  - what
  - evidence-3
  - whose
- id: "caller-is-payee"
  bytecode: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  has: "3373ffffffffffffffffffffffffffffffffffffffff16141515610c38"
  says: "the withdrawal compares the caller with the named recipient and reverts unless they are equal"
  for:
  - what
  - notes
  - justification
- id: "w0"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x8931622ac74bc681a71f487d2876f39b6656a1b9"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w1"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x094b8ca5a999732d1eb5be05fa879ed768b5a1fd"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w2"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x162bf73f67589c2f2963bb872d1b3624fe972a50"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w3"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x5a432590efa0e69bbe5e005f0275439be8bdf77d"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w4"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x113e5ddf16acab15b1a677136a25da4faab30ca0"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w5"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x34875a4539ff75f52f6189c9753bf663c79dcad2"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w6"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x3d5da9b05bc7b5ae0b71d9709f29e91e1b408b8f"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w7"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x11683984df6c4eb544c99222109fe6b350ff191a"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w8"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x5293d47154a7c7b08fdb950a2fa2a624a6b6b230"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w9"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0x948761924cca06338b71efde1108a15808da3dea"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w10"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "voteWeight(address)(uint256)"
  args: ["0xa933a35c87d988a9fc1fb49016bd876bf5dfc467"]
  is: "45000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "owner-code"
  code: "0xecba1d33b889f66ad426535f970d1e033ba5c79c"
  is: empty
  says: "the owner has no code"
  for:
  - notes
- id: "owner-nonce"
  nonce: "0xecba1d33b889f66ad426535f970d1e033ba5c79c"
  is: "456"
  says: "the owner has sent 456 transactions"
  for:
  - notes
- id: "impl-slot"
  storage: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for:
  - justification
  - notes
- id: "no-upgrade"
  selector: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - justification
  - action
- id: "no-upgrade2"
  selector: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - justification
  - action
- id: "wbs"
  selector: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])"
  says: "the code has withdrawBySigns"
  for:
  - what
  - evidence-1
- id: "no-set-validator"
  selector: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "setValidator(address)"
  absent: true
  says: "no setValidator function in the code"
  for:
  - what
  - justification
- id: "no-set-weight"
  selector: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "setVoteWeight(address,uint256)"
  absent: true
  says: "no setVoteWeight function in the code"
  for:
  - what
  - justification
- id: "no-set-total"
  selector: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "setTotalVoteWeight(uint256)"
  absent: true
  says: "no setTotalVoteWeight function in the code"
  for:
  - what
  - justification
- id: "deposit-event"
  bytecode: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  has: "9abc03496c1032d5360782ca78af72ed77b086c26cb5a6a98b01178546795ec0"
  says: "the deposit functions emit DepositEvent"
  for:
  - whose
  - what
- id: "release-ok"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x4444444444444444444444444444444444444444"
  - "0x0000000000000000000000000000000000000000"
  - "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x369ced634510b7526c4e6cf35941064b1acc216cc648d7e81196df1e1c2ac76d"]
  - ["0x532e2528ac31730d819b003717bb69f75a4d424fb056cfea4283e69e2219295a"]
  - [27]
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0x075af08596c26a81384e1f06757f96c96bb1e896":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: "with a test key's signature and its weight set by stateDiff, withdrawBySigns pays the caller 1 wei"
  for:
  - what
  - justification
  - action
- id: "payout-reached"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x7878787878787878787878787878787878787878"
  - "0x0000000000000000000000000000000000000000"
  - "0xdac17f958d2ee523a2206206994597c13d831ec7"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x8ec1d6bbe343ec243549320d06e9dfe4079f61e2bdb3afd3360d5ed9019e211f"]
  - ["0x7838a8bae0cb6de10aacc18c3b52e3c463d3d4e43a89db0790e10ca54db6c13f"]
  - [27]
  from: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  override:
    "0x075af08596c26a81384e1f06757f96c96bb1e896":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with the signer's weight above half, the withdrawal reaches the ETH transfer to the recipient and reverts when the recipient rejects it"
  for:
  - what
  - justification
- id: "below-half"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x7878787878787878787878787878787878787878"
  - "0x0000000000000000000000000000000000000000"
  - "0xdac17f958d2ee523a2206206994597c13d831ec7"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x8ec1d6bbe343ec243549320d06e9dfe4079f61e2bdb3afd3360d5ed9019e211f"]
  - ["0x7838a8bae0cb6de10aacc18c3b52e3c463d3d4e43a89db0790e10ca54db6c13f"]
  - [27]
  from: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  override:
    "0x075af08596c26a81384e1f06757f96c96bb1e896":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000003"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: "with weight 1 against total 3, the same call returns without paying"
  for:
  - what
  - justification
- id: "not-payee"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x4444444444444444444444444444444444444444"
  - "0x0000000000000000000000000000000000000000"
  - "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x369ced634510b7526c4e6cf35941064b1acc216cc648d7e81196df1e1c2ac76d"]
  - ["0x532e2528ac31730d819b003717bb69f75a4d424fb056cfea4283e69e2219295a"]
  - [27]
  from: "0xd5A3E372E68a5b242Feb69d203A4f138Fd5Cf041"
  override:
    "0x075af08596c26a81384e1f06757f96c96bb1e896":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "a caller that is not the named recipient reverts"
  for:
  - what
  - notes
- id: "replay"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0xb6e7e87c84a310b56d1efc45f2d24fe55170629b"
  - "0x0000000000000000000000000000000000000000"
  - "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x0232f94380c9385a951da331f121920870b568ed9db42fcf84cdf74fc00956"]
  - ["0x1c904ac05f974262eb3e9091d619d53b98c6ba03768a4179b5b1fd46fdb9b2d7"]
  - [27]
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0x075af08596c26a81384e1f06757f96c96bb1e896":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "a transaction id already used reverts"
  for:
  - notes
  - justification
- id: "dup-signers"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x6666666666666666666666666666666666666666"
  - "0x0000000000000000000000000000000000000000"
  - "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57", "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x647f2672ffdab3113a3420db8c5d69f6a39c46559c121ce878bc53d745038f5b", "0x647f2672ffdab3113a3420db8c5d69f6a39c46559c121ce878bc53d745038f5b"]
  - ["0x3206d6cc7bb993597bd106cc044cb2548d4dad9cd46fa9f78163d0c957793170", "0x3206d6cc7bb993597bd106cc044cb2548d4dad9cd46fa9f78163d0c957793170"]
  - [27, 27]
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0x075af08596c26a81384e1f06757f96c96bb1e896":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "a signer listed twice reverts"
  for:
  - what
  - justification
- id: "payout-agg3"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000003c0000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000075af08596c26a81384e1f06757f96c96bb1e89600000000000000000000000000000000000000000000000000000000000000000000000000000000075af08596c26a81384e1f06757f96c96bb1e8960000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002043dc17a523232323232323232323232323232323232323232000000000000000000000000000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000190e4a9feeb01289da00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001ba3a5c4cde18deb087a98f8adbcb84ce0d6c6173c455bdd230e94751bc88acec00000000000000000000000000000000000000000000000000000000000000012a1d0f1116bb7d303f419b1b486a68d5c5352f4babf4ed7674ecdc2a43c099fb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000075af08596c26a81384e1f06757f96c96bb1e89600000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000190e505838062929da0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000005b8495616a000"
  override: {"0x075af08596c26a81384e1f06757f96c96bb1e896": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xbc40fbf4394cd00f78fae9763b0c2c71b21ea442c42fdadc5b720537240ebac1": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "a test key's signature pays the whole recorded LINK balance to Multicall3; 0.00161 LINK stays"
  for:
  - what
  - justification
  - action
- id: "payout-eth"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  data: "0x3dc17a5241414141414141414141414141414141414141410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000b836869d50cc6673f00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000016f1160f6b8fa937bd49ea0736ac0bcddd42aee287d5dfb9a3f5b5601089bb776000000000000000000000000000000000000000000000000000000000000000119d7b12f6a666f4d8073cc9d9b7b3450078c9fa750475d6a999106c76609be510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b"
  from: "0x1111111111111111111111111111111111111111"
  is: ""
  override: {"0x075af08596c26a81384e1f06757f96c96bb1e896": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xbc40fbf4394cd00f78fae9763b0c2c71b21ea442c42fdadc5b720537240ebac1": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "a test key's signature pays the whole 212.38 ETH balance to a new address"
  for:
  - what
  - justification
  - action
- id: "link-bal"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x075af08596c26a81384e1f06757f96c96bb1e896"]
  is: "462200023155051407834"
  says: "the vault holds 462.200023155051407834 LINK"
  for:
  - what
  - notes
- id: "link-stored"
  call: "0x075af08596c26a81384e1f06757f96c96bb1e896"
  fn: "balanceOfToken(address)(uint256)"
  args: ["0x514910771af9ca656af840dff83e8264ecf986ca"]
  is: "462198413155051407834"
  says: "the vault records 462.198413155051407834 LINK for withdrawals"
  for:
  - what
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-cbd3-7648-84eb-25b39702001e, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 212.38 ETH held; withdrawBySigns pays when recovered signers' weight exceeds half of 445,000,000; weights, validators and code fixed (no setters, no proxy); a test-key withdrawal pays with its weight set."
  claims: "166d0948c7bd357284ce7823e43ba62e524c7a62a9a71189743702382ead0ce1"
- who: "skylenet:T-01a2ab04-3961-7746-b3ba-b27c93d6f906, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,700,000; six fixed validators can pay out the whole balance, no upgrade or setter exists, and the related card is a different issue."
  claims: "adf9e3964937ef64090fe809db3bb34c9aa1f338930b47e4209531e9b0180ba0"
- who: "skylenet:T-01a2aca1-578f-77c1-9bc8-b12b279626e9, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawBySigns needs over half of a fixed vote weight by ecrecover; no writer of the weights, no proxy; test payout moves the LINK and the 212 ETH"
  claims: "2a521568b81a9dd516cec7aa71d54aba6f70c668661bd2a2d5e7fcf770a5ac2b"
- who: "skylenet:T-01a2acd2-5a17-7158-8b52-a99a52c26cc1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block 26,700,000: six fixed validators' ecrecover signatures pay the whole balance; owner only transfers ownership, no setter or upgrade; CRITICAL under R1/R2."
  claims: "2a521568b81a9dd516cec7aa71d54aba6f70c668661bd2a2d5e7fcf770a5ac2b"
related:
- contract-075af085-fixed-signer
---

## What happens

This vault holds 212 ETH. It pays the caller when validators with more than half of a fixed vote weight sign the withdrawal with ECDSA. A quantum attacker who derives six of their keys can empty it; the validators can sign the whole balance to a new vault first.

## Evidence

- [The code](code/0x9cb45eefd8975965993b57a456ee5d2c7c30fa51f3dfa0ac655038ca3e57fa71.sol) adds up the vote weight of the recovered signers and compares it with half of the total.
- [A withdrawal](https://etherscan.io/tx/0x2a06b0b0e80804ec850ed1d2d7fb357b85ad0d29bed10d23ff1e303719030de3) went through on validator signatures.
- The vault holds [212 ETH](https://etherscan.io/address/0x075af08596c26a81384e1f06757f96c96bb1e896) at the block.

## Reviewer notes

### Mechanism

Unverified code. withdrawBySigns (0x3dc17a52) takes a 20-byte transaction id, token (address(0) for ETH), recipient, amount and signer, r, s, v arrays; it rejects a repeated signer, recovers each signer with ecrecover over keccak256(transaction id, token, recipient, amount), sums voteWeight of the recovered addresses and pays only when the sum exceeds totalVoteWeight / 2 (445,000,000: ten validators at 40,000,000 and one at 45,000,000; six suffice). The caller must be the recipient, the transaction id unused, the amount positive and the token not this contract. The owner can only transfer ownership; no function writes voteWeight (slot 2) or totalVoteWeight (slot 3), and there is no proxy or upgrade. The release path is live: no pause or end guard. Rated CRITICAL (R1/R2, the owner, 2026-12-25): nobody who administers it can change the check. Six validators could sign the whole balance to a new vault (the caller must be the recipient), but the forgeable signers paying out the pool isn't a fix. A test key's signature, its weight set by stateDiff, pays the whole recorded LINK balance through a Multicall3 aggregate3 call (462.198 LINK leaves, 0.00161 LINK stays) and the whole 212.38 ETH balance in a direct call. A withdrawal succeeded at block 17,949,652 (August 2023); the ruling presumes the keys live.

### Checks

- eth_getCode at the block: 7,221 bytes; 3 addresses run this code. EIP-1967 implementation slot empty; no upgradeTo, upgradeToAndCall or setter selectors; not a proxy.
- owner() at the block: 0xecba1d33b889f66ad426535f970d1e033ba5c79c (no code, nonce 456); the owner can only transfer ownership.
- Validator weights: ten 40,000,000 and one 45,000,000; total 445,000,000.
- A test key's signature with its weight set by stateDiff reaches the ETH transfer; below half it returns without paying; a caller that is not the recipient, a used transaction id and a repeated signer revert.
- Payout: with its weight set by stateDiff, a test key's signature pays the whole recorded LINK balance through a Multicall3 aggregate3 call (leaving 0.00161 LINK) and the whole 212.38 ETH balance in a direct call.
- Sourcify and Etherscan: not verified. Value at the block: 212.38 ETH + 3 priced tokens = $334,859; deposits users made, and the owner has no withdrawal path.
- Ruled out: an owner path to the funds; an upgrade; a setter for the validators or weights; ERC-1271.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by second reading at block 26,700,000; CRITICAL kept (steps 2 and 4); checks added for the release path, threshold and setters.
- 2026-12-25: re-rated CRITICAL to MEDIUM (exposure rubric, step 3, the lead's 00:04 ruling): six validators can sign the whole balance to any address; moved to findings/ at block 26,700,000.
- 2026-12-25: re-rated MEDIUM to CRITICAL (R1/R2, the owner, 2026-12-25): the signers paying out the pool is not a fix.
