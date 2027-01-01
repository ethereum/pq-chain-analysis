---
id: rocketdaonodetrusted-b8e78388-member-keys
format: 2
title: "Five forged committee keys can take the stake in most Rocket Pool minipools"
status: confirmed
severity: MEDIUM
justification: "Five forged keys take most of the stake after two weeks, unless vetoed; members can move to post-quantum accounts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  name: RocketDAONodeTrusted
  project: rocketpool
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 476772631
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace each committee member with a post-quantum account: invite it, let it join, and vote the old one out."
evidence_level: executed
checks:
- id: members
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberCount()(uint256)"
  is: 9
  says: "the committee has nine members"
  for: [what, evidence-1, justification]
- id: quorum
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberQuorumVotesRequired()(uint256)"
  is: 4590000000000000000
  says: "a proposal needs 4.59 votes with 18 decimals, so five"
  for: [what, evidence-1, justification]
- id: member-1
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberAt(uint256)(address)"
  args: [0]
  is: "0xd7f94c53691afb5a616c6af96e7075c1ffa1d8ee"
  says: "member 1"
  for: [what, evidence-1]
- id: member-1-plain
  code: "0xd7f94c53691afb5a616c6af96e7075c1ffa1d8ee"
  is: empty
  says: "a plain account: whoever derives its ECDSA key votes for it"
  for: [what, evidence-1]
- id: member-1-sent
  nonce: "0xd7f94c53691afb5a616c6af96e7075c1ffa1d8ee"
  is: 3917
  says: "it has sent 3,917 transactions, so its public key is known"
  for: [evidence-1, notes]
- id: member-2
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberAt(uint256)(address)"
  args: [1]
  is: "0x9f56f3aeed0e79f0e7612119aca0bab15477cec6"
  says: "member 2"
  for: [what, evidence-1]
- id: member-2-plain
  code: "0x9f56f3aeed0e79f0e7612119aca0bab15477cec6"
  is: empty
  says: "a plain account: whoever derives its ECDSA key votes for it"
  for: [what, evidence-1]
- id: member-2-sent
  nonce: "0x9f56f3aeed0e79f0e7612119aca0bab15477cec6"
  is: 3472
  says: "it has sent 3,472 transactions, so its public key is known"
  for: [evidence-1, notes]
- id: member-3
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberAt(uint256)(address)"
  args: [2]
  is: "0xc5d291607600044348e5014404cc18394bd1d57d"
  says: "member 3"
  for: [what, evidence-1]
- id: member-3-plain
  code: "0xc5d291607600044348e5014404cc18394bd1d57d"
  is: empty
  says: "a plain account: whoever derives its ECDSA key votes for it"
  for: [what, evidence-1]
- id: member-3-sent
  nonce: "0xc5d291607600044348e5014404cc18394bd1d57d"
  is: 3661
  says: "it has sent 3,661 transactions, so its public key is known"
  for: [evidence-1, notes]
- id: member-4
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberAt(uint256)(address)"
  args: [3]
  is: "0x8d074ad69b55dd57da2708306f1c200ae1803359"
  says: "member 4"
  for: [what, evidence-1]
- id: member-4-plain
  code: "0x8d074ad69b55dd57da2708306f1c200ae1803359"
  is: empty
  says: "a plain account: whoever derives its ECDSA key votes for it"
  for: [what, evidence-1]
- id: member-4-sent
  nonce: "0x8d074ad69b55dd57da2708306f1c200ae1803359"
  is: 4072
  says: "it has sent 4,072 transactions, so its public key is known"
  for: [evidence-1, notes]
- id: member-5
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberAt(uint256)(address)"
  args: [4]
  is: "0x751683968fd078341c48b90bc657d6babc2339f7"
  says: "member 5"
  for: [what, evidence-1]
- id: member-5-plain
  code: "0x751683968fd078341c48b90bc657d6babc2339f7"
  is: empty
  says: "a plain account: whoever derives its ECDSA key votes for it"
  for: [what, evidence-1]
- id: member-5-sent
  nonce: "0x751683968fd078341c48b90bc657d6babc2339f7"
  is: 4965
  says: "it has sent 4,965 transactions, so its public key is known"
  for: [evidence-1, notes]
- id: member-6
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberAt(uint256)(address)"
  args: [5]
  is: "0x2354628919e1d53d2a69cf700cc53c4093977b94"
  says: "member 6"
  for: [what, evidence-1]
- id: member-6-plain
  code: "0x2354628919e1d53d2a69cf700cc53c4093977b94"
  is: empty
  says: "a plain account: whoever derives its ECDSA key votes for it"
  for: [what, evidence-1]
- id: member-6-sent
  nonce: "0x2354628919e1d53d2a69cf700cc53c4093977b94"
  is: 3732
  says: "it has sent 3,732 transactions, so its public key is known"
  for: [evidence-1, notes]
- id: member-7
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberAt(uint256)(address)"
  args: [6]
  is: "0x8fb569c14b372430f9af8b235940187b449d0dec"
  says: "member 7"
  for: [what, evidence-1]
- id: member-7-plain
  code: "0x8fb569c14b372430f9af8b235940187b449d0dec"
  is: empty
  says: "a plain account: whoever derives its ECDSA key votes for it"
  for: [what, evidence-1]
- id: member-7-sent
  nonce: "0x8fb569c14b372430f9af8b235940187b449d0dec"
  is: 3629
  says: "it has sent 3,629 transactions, so its public key is known"
  for: [evidence-1, notes]
- id: member-8
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberAt(uint256)(address)"
  args: [7]
  is: "0x9c69e7fce961fd837f99c808ad75ed39a2c549cb"
  says: "member 8"
  for: [what, evidence-1]
- id: member-8-plain
  code: "0x9c69e7fce961fd837f99c808ad75ed39a2c549cb"
  is: empty
  says: "a plain account: whoever derives its ECDSA key votes for it"
  for: [what, evidence-1]
- id: member-8-sent
  nonce: "0x9c69e7fce961fd837f99c808ad75ed39a2c549cb"
  is: 3894
  says: "it has sent 3,894 transactions, so its public key is known"
  for: [evidence-1, notes]
- id: member-9
  call: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  fn: "getMemberAt(uint256)(address)"
  args: [8]
  is: "0xf84913ace82ff20558d588149d675981cf540723"
  says: "member 9"
  for: [what, evidence-1]
- id: member-9-plain
  code: "0xf84913ace82ff20558d588149d675981cf540723"
  is: empty
  says: "a plain account: whoever derives its ECDSA key votes for it"
  for: [what, evidence-1]
- id: member-9-sent
  nonce: "0xf84913ace82ff20558d588149d675981cf540723"
  is: 60
  says: "it has sent 60 transactions, so its public key is known"
  for: [evidence-1, notes]
- id: vote-src
  source: "0xb0ec3f657ef43a615ab480fa8d5a53bf2c2f05d5"
  file: "/contracts/contract/dao/node/RocketDAONodeTrustedProposals.sol"
  line: 85
  has: "function vote(uint256 _proposalID, bool _support) override external onlyTrustedNode(msg.sender)"
  says: "a member votes with a plain transaction from its account"
  for: [what, evidence-1, notes]
- id: upgrade-src
  source: "0x9290aa076a2f1418a4e414e3d83ae03ca8e1ad10"
  file: "contracts/contract/dao/node/RocketDAONodeTrustedUpgrade.sol"
  line: 162
  has: "setAddress(keccak256(abi.encodePacked(\"contract.address\", _name)), _contractAddress);"
  says: "an upgrade puts another address in place for a contract's name"
  for: [what, evidence-2, notes]
- id: run-src
  source: "0x9290aa076a2f1418a4e414e3d83ae03ca8e1ad10"
  file: "contracts/contract/dao/node/RocketDAONodeTrustedUpgrade.sol"
  line: 112
  has: "function execute(uint256 _upgradeProposalID) override external onlyTrustedNode(msg.sender)"
  says: "a member runs it once the wait is over"
  for: [notes]
- id: veto-src
  source: "0x9290aa076a2f1418a4e414e3d83ae03ca8e1ad10"
  file: "contracts/contract/dao/node/RocketDAONodeTrustedUpgrade.sol"
  line: 100
  has: "function veto(uint256 _upgradeProposalID) override external onlyLatestContract(\"rocketDAOSecurityUpgrade\", msg.sender)"
  says: "the security council can stop it before that"
  for: [what, notes]
- id: minipool-src
  source: "0x560656c8947564363497e9c78a8bdeff8d3eff33"
  file: "contracts/contract/minipool/RocketMinipoolBase.sol"
  line: 142
  has: "address delegateContract = useLatestDelegate ? getContractAddress(\"rocketMinipoolDelegate\") : rocketMinipoolDelegate;"
  says: "a minipool with this flag runs whatever code is in place now"
  for: [what, evidence-2, notes]
- id: mint-src
  source: "0xae78736cd615f374d3085123a210448e74fc6393"
  file: "/contracts/contract/token/RocketTokenRETH.sol"
  line: 120
  has: "function mint(uint256 _ethAmount, address _to) override external onlyLatestContract(\"rocketDepositPool\", msg.sender)"
  says: "whatever contract is in place as the deposit pool can mint rETH"
  for: [notes]
- id: expire-src
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: "contracts/contract/megapool/RocketMegapoolDelegateBase.sol"
  line: 58
  has: "expirationTime = block.timestamp + upgradeBuffer;"
  says: "any contract in place can let the megapools' code expire in 120 days"
  for: [notes]
- id: vote-delay
  call: "0xad038f8994a6bd51c8a72d3721ced83401d4d2b0"
  fn: "getVoteDelayTime()(uint256)"
  is: 604800
  says: "voting starts after seven days, in seconds"
  for: [what, justification, notes]
- id: upgrade-delay
  call: "0xc9d771aaf504f33bb3c8a7e67ea9f1881f837cff"
  fn: "getUpgradeDelay()(uint256)"
  is: 604800
  says: "an upgrade that passed waits seven more days, in seconds"
  for: [what, justification, notes]
- id: propose
  call: "0xb0ec3f657ef43a615ab480fa8d5a53bf2c2f05d5"
  data: "0xd02b897600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000144dfc970ef000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000003535353535353535353535353535353535353501000000000000000000000000000000000000000000000000000000000000000f75706772616465436f6e747261637400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016726f636b65744d696e69706f6f6c44656c6567617465000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd7f94c53691afb5a616c6af96e7075c1ffa1d8ee"
  is: "0x0000000000000000000000000000000000000000000000000000000000000025"
  says: "a member can propose new code for the minipools"
  for: [what, evidence-2, notes]
- id: propose-stranger
  call: "0xb0ec3f657ef43a615ab480fa8d5a53bf2c2f05d5"
  data: "0xd02b897600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000144dfc970ef000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000003535353535353535353535353535353535353501000000000000000000000000000000000000000000000000000000000000000f75706772616465436f6e747261637400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016726f636b65744d696e69706f6f6c44656c6567617465000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: flag
  call: "0x56b678c9be79dbf30b19f7361aeb5c7bcb973916"
  fn: "getUseLatestDelegate()(bool)"
  is: true
  says: "this minipool always runs the newest code"
  for: [evidence-2, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000056b678c9be79dbf30b19f7361aeb5c7bcb9739160000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251c5b3303d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000060b505b14d17c0e6f9719ce4b22f71da941caff7827a8311a0a366afd8d274c76ccaf108626260bcee8f9c0f1d8bd5f979958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46":
      stateDiff:
        "0x66d7fccdbe2700d82c48c3288fe673ef5b0ef915ccb2d1ec3f93ade5f2e95b79": "0x0000000000000000000000003535353535353535353535353535353535353501"
    "0x3535353535353535353535353535353535353501":
      code: "0x608060405260043610610037575f3560e01c8063c095415d14610042578063c5b3303d1461004c578063e23a845a1461007c5761003e565b3661003e57005b5f5ffd5b61004a6100a6565b005b61006660048036038101906100619190610265565b6100df565b6040516100739190610346565b60405180910390f35b348015610087575f5ffd5b50610090610168565b60405161009d9190610375565b60405180910390f35b7f89cffb62190f8cb1bbc8822b03a9abfabdd7e4815b8b9dcc8a10ce2c618a75c4346040516100d59190610375565b60405180910390a1565b60605f8573ffffffffffffffffffffffffffffffffffffffff1685858560405161010a9291906103ca565b5f6040518083038185875af1925050503d805f8114610144576040519150601f19603f3d011682016040523d82523d5f602084013e610149565b606091505b5080935081925050508061015f57815160208301fd5b50949350505050565b5f5f905090565b5f5ffd5b5f5ffd5b5f73ffffffffffffffffffffffffffffffffffffffff82169050919050565b5f6101a082610177565b9050919050565b6101b081610196565b81146101ba575f5ffd5b50565b5f813590506101cb816101a7565b92915050565b5f819050919050565b6101e3816101d1565b81146101ed575f5ffd5b50565b5f813590506101fe816101da565b92915050565b5f5ffd5b5f5ffd5b5f5ffd5b5f5f83601f84011261022557610224610204565b5b8235905067ffffffffffffffff81111561024257610241610208565b5b60208301915083600182028301111561025e5761025d61020c565b5b9250929050565b5f5f5f5f6060858703121561027d5761027c61016f565b5b5f61028a878288016101bd565b945050602061029b878288016101f0565b935050604085013567ffffffffffffffff8111156102bc576102bb610173565b5b6102c887828801610210565b925092505092959194509250565b5f81519050919050565b5f82825260208201905092915050565b8281835e5f83830152505050565b5f601f19601f8301169050919050565b5f610318826102d6565b61032281856102e0565b93506103328185602086016102f0565b61033b816102fe565b840191505092915050565b5f6020820190508181035f83015261035e818461030e565b905092915050565b61036f816101d1565b82525050565b5f6020820190506103885f830184610366565b92915050565b5f81905092915050565b828183375f83830152505050565b5f6103b1838561038e565b93506103be838584610398565b82840190509392505050565b5f6103d68284866103a6565b9150819050939250505056fea2646970667358221220094161558c85ab07bdb2a51d828798938eee4ee1017d45dddf93c52eb53f1a2364736f6c63430008230033"
  is: "0x56b678c9be79dbf30b19f7361aeb5c7bcb973916b505b14d17c0e6f9719ce4b22f71da941caff7827a8311a0a366afd8d274c76ccaf108626260bcee8f9c0f1d8bd5f979958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with new code in place, anyone has it order its validator to merge into a stranger's"
  for: [what, evidence-3, justification, notes]
- id: order-merge-now
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000056b678c9be79dbf30b19f7361aeb5c7bcb9739160000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251c5b3303d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000060b505b14d17c0e6f9719ce4b22f71da941caff7827a8311a0a366afd8d274c76ccaf108626260bcee8f9c0f1d8bd5f979958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the code in place today the same call is refused"
  for: [evidence-3, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/47cf763794245ac7d457948a4162f1a8b5b7b6aa/rocket-pool/committee-run.txt"
  says: "on a fork, four votes are refused, and five replace the code after both waits"
  for: [what, evidence-3, justification, notes]
- id: pools
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/47cf763794245ac7d457948a4162f1a8b5b7b6aa/rocket-pool/README.md"
  says: "the 10,571 minipools that still stake, 9,624 of them on the newest code, and how they were counted"
  for: [what, evidence-2, notes]
- id: pools-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/47cf763794245ac7d457948a4162f1a8b5b7b6aa/rocket-pool/minipools.tsv"
  says: "their addresses"
  for: [notes]
- id: holders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/55a8f3807cafa4bb99d19f97b7ba474cac0644c4/pool-money/README.md"
  says: "18,283 accounts hold rETH, and 4,177 node operators are registered"
  for: [whose, notes]
- id: council
  call: "0x84ae6d61df5c6ba7196b5c76bcb112b8a689ad37"
  fn: "getMemberAt(uint256)(address)"
  args: [0]
  is: "0x6c565af34f15de064b56afedf7b0f59c15bb20fe"
  says: "the security council has one member, this Safe"
  for: [what, justification, notes]
- id: council-count
  call: "0x84ae6d61df5c6ba7196b5c76bcb112b8a689ad37"
  fn: "getMemberCount()(uint256)"
  is: 1
  says: "and no other"
  for: [notes]
- id: veto-propose
  source: "0x950baf0358164339114914169bf16754789b5dc4"
  file: "contracts/contract/dao/security/RocketDAOSecurityUpgrade.sol"
  line: 86
  has: "return daoProposal.add(msg.sender, \"rocketDAOSecurityUpgrade\", _proposalMessage, block.timestamp + 1,"
  says: "a council member's veto can be voted on one second after it is proposed"
  for: [what, notes]
- id: no-bootstrap
  call: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  fn: "getBool(bytes32)(bool)"
  args: ["0x494718c7c464396b7012d362f062efd07dfc04bf72a43beadd17f1b4cba78e89"]
  is: true
  says: "the start-up mode, in which the guardian's one key could upgrade at once, is switched off"
  for: [notes]
- id: council-need
  call: "0x6c565af34f15de064b56afedf7b0f59c15bb20fe"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it needs two of its three owners"
  for: [notes]
- id: contract-node
  call: "0xcf2d76a7499d3acb5a22ce83c027651e8d76e250"
  data: "0x27c6f43e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000074574632f55544300000000000000000000000000000000000000000000000000"
  from: "0x3636363636363636363636363636363636363636"
  override:
    "0x3636363636363636363636363636363636363636":
      code: "0x00"
  is: "0x"
  says: "an account with code can register, the first step to becoming a member"
  for: [action, justification, notes]
- id: join-src
  source: "0x029d946f28f93399a5b0d09c879fc8c94e596aeb"
  file: "/contracts/contract/dao/node/RocketDAONodeTrustedActions.sol"
  line: 144
  has: "function actionJoin() override external onlyRegisteredNode(msg.sender)"
  says: "an invited node joins the committee"
  for: [action, justification]
- id: leave-src
  source: "0x029d946f28f93399a5b0d09c879fc8c94e596aeb"
  file: "/contracts/contract/dao/node/RocketDAONodeTrustedActions.sol"
  line: 155
  has: "function actionLeave(address _rplBondRefundAddress) override external onlyTrustedNode(msg.sender)"
  says: "and a member whose leaving was voted leaves"
  for: [action]
- id: project
  source: "0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9"
  file: "/contracts/contract/dao/node/RocketDAONodeTrusted.sol"
  line: 18
  has: "Rocket Pool is a first-of-its-kind Ethereum staking pool protocol"
  says: "the verified source names Rocket Pool as its author"
  for: [project]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok: 5 of 9 plain-key members pass an upgrade; 7+7 days of waits; only the council's 2-of-3 Safe can veto, now on the front; start-up mode is off. Recount: 60 sampled minipools always run the newest code, 15 don't, three megapools hold 1,728 ETH, $476,772,631 in all. The committee's own votes make the fix: MEDIUM."
  claims: "3cbf5593aaf077d2e8d4cbf902e72966c5bc478f7b9ab9e6d79906181d3125de"
related: [rocketmegapoolproxy-b8dff64d-stored-bls-key]
---

## What happens

Five of this committee's nine plain accounts pass new code for Rocket Pool's contracts. A quantum attacker who derives five ECDSA keys puts his own code into most staking pools after two weeks, unless a Safe vetoes it, and has their 309,696 ETH of stake merged into his validators.

## Evidence

- [The committee](https://etherscan.io/address/0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9) has nine members, all plain accounts that have sent transactions. A proposal passes with five votes.
- [An upgrade](https://etherscan.io/address/0x9290aa076a2f1418a4e414e3d83ae03ca8e1ad10) replaces the code behind a name. Of 10,571 staking minipools, [9,624](https://github.com/ethereum/pq-chain-analysis/blob/47cf763794245ac7d457948a4162f1a8b5b7b6aa/rocket-pool/minipools.tsv) always run the newest code, and so do three megapools.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/47cf763794245ac7d457948a4162f1a8b5b7b6aa/rocket-pool/committee-run.txt), four votes are refused. Five pass, and after both waits the attacker's code has six pools order a validator to merge and to exit.

## Reviewer notes

### Mechanism

A member proposes an upgrade and votes with plain transactions, so whoever derives its key votes for it. Voting starts after seven days. Once five have voted, anyone runs the proposal, and the upgrade then waits seven days more. A member runs it, and the new address stands behind the contract's name.

A pool keeps its own ETH and its validators' withdrawal address, but runs the code behind that name. New code can order the validators to merge into another one (EIP-7251), which may be a stranger's, or to exit (EIP-7002).

Rating: members can be replaced one by one with post-quantum accounts, without a protocol change. Nine parties have to act. MEDIUM.

### Checks

- `value.usd` is 309,696 ETH at $1,539.49: 32 ETH for each of the 9,624 minipools and 1,728 ETH in three megapools. At most 1% too high: of all 10,571 minipools counted as staking, 10,467 have an active validator on the beacon chain at block 26,738,500, with 334,770 ETH.
- Not counted: 53 megapools with 103,549 ETH. Their operators chose fixed code, but the committee can let that code expire in 120 days, and then they run the newest too. The run shows it.
- Not counted: 947 minipools on code their operator chose, 30,304 ETH. That code never expires, so the committee doesn't reach them.
- The same five keys can mint rETH without limit, and took 8,631,706 RPL of operators' stake out of the vault in the run. rETH isn't added, because mostly the same ETH stands behind it.
- Who can stop it: the security council, in the last seven days. Its one member is the 2-of-3 Safe 0x6c565af3, which can propose a veto, vote for it and run it without a wait.
- Ruled out: a faster way in. The guardian, one plain account, could upgrade at once in the start-up mode, but that is switched off (check no-bootstrap).
- A node operator's key alone can't order a megapool's exit or merge: the code has no such function.
- The megapools' own cards are about a stored BLS key and count only what each contract holds.
- Whose money: rETH holders' and node operators', all of them users. 18,283 accounts hold rETH, the largest 6% of it, and 4,177 operators are registered.
- The committee also reports prices and balances. What false reports could do wasn't looked at.

### History

- 2026-12-31: found by reading who can move the stake of Rocket Pool's megapools (#209).
- 2026-12-31: confirmed by a second reader (not the finder): every fact and check re-read at the block, 75 of the listed minipools sampled, and the veto added to the front (#7070).
