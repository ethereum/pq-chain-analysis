---
id: emergencyupgradeboard-3dbd9c38-forged-upgrade
format: 2
title: "Forged council signatures upgrade ZKsync's contracts with no delay"
status: confirmed
severity: MEDIUM
justification: "Nine forged keys replace the vault's code at once; each signing Safe has to move its own keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1"
  name: "EmergencyUpgradeBoard"
  project: zksync
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 86895216
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the council's and the Foundation's Safes owners that check post-quantum signatures, and drop their ECDSA keys."
evidence_level: executed
checks:
- id: council-check
  source: "0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1"
  file: "src/EmergencyUpgradeBoard.sol"
  line: 67
  has: 'SECURITY_COUNCIL.isValidERC1271SignatureNow(securityCouncilDigest, _securityCouncilSignatures),'
  says: "the board asks the council whether it signed the upgrade"
  for: [what, evidence-1]
- id: foundation-check
  source: "0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1"
  file: "src/EmergencyUpgradeBoard.sol"
  line: 74
  has: 'ZK_FOUNDATION_SAFE.isValidSignatureNow(zkFoundationDigest, _zkFoundationSignatures),'
  says: "and asks the Foundation the same"
  for: [what, evidence-1]
- id: runs-it
  source: "0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1"
  file: "src/EmergencyUpgradeBoard.sol"
  line: 78
  has: 'PROTOCOL_UPGRADE_HANDLER.executeEmergencyUpgrade(upgradeProposal);'
  says: "then it hands the upgrade to the upgrade handler in the same call"
  for: [what, evidence-1]
- id: handler-code
  storage: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000ad417a02cd56e535703404ded7c8c5bafe088dee"
  says: "the upgrade handler runs the code whose source is cited"
  for: [notes]
- id: board-only
  source: "0xad417a02cd56e535703404ded7c8c5bafe088dee"
  file: "src/ProtocolUpgradeHandler.sol"
  line: 324
  has: 'function executeEmergencyUpgrade(UpgradeProposal calldata _proposal) external payable onlyEmergencyUpgradeBoard {'
  says: "the handler takes an emergency upgrade only from the board"
  for: [notes]
- id: any-call
  source: "0xad417a02cd56e535703404ded7c8c5bafe088dee"
  file: "src/ProtocolUpgradeHandler.sol"
  line: 353
  has: '(bool success, bytes memory returnData) = _calls[i].target.call{value: _calls[i].value}(_calls[i].data);'
  says: "and makes every call the upgrade names, at once"
  for: [what, notes]
- id: board-in-use
  call: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  fn: "emergencyUpgradeBoard()(address)"
  is: "0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1"
  says: "this is the board the handler obeys"
  for: [what, notes]
- id: board-council
  call: "0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1"
  fn: "SECURITY_COUNCIL()(address)"
  is: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  says: "the council the board asks"
  for: [notes]
- id: board-foundation
  call: "0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1"
  fn: "ZK_FOUNDATION_SAFE()(address)"
  is: "0xbc1653bd3829dfec575afc3816d4899cd103b51c"
  says: "the Foundation Safe the board asks"
  for: [notes]
- id: council-need
  call: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  fn: "EIP1271_THRESHOLD()(uint256)"
  is: 6
  says: "six of the council members have to sign"
  for: [what, evidence-1]
- id: member-0
  call: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  fn: "members(uint256)(address)"
  args: [0]
  is: "0x34ea62d4b9bbb8ad927efb6ab31e3ab3474ac93a"
  says: "a council member"
  for: [notes]
- id: member-0-need
  call: "0x34ea62d4b9bbb8ad927efb6ab31e3ab3474ac93a"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "that member is a Safe that needs one of its keys"
  for: [what, notes]
- id: member-1
  call: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  fn: "members(uint256)(address)"
  args: [1]
  is: "0x35ea56fd9ead2567f339eb9564b6940b9dd5653f"
  says: "a council member"
  for: [notes]
- id: member-1-need
  call: "0x35ea56fd9ead2567f339eb9564b6940b9dd5653f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that member is a Safe that needs two of its keys"
  for: [notes]
- id: member-2
  call: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  fn: "members(uint256)(address)"
  args: [2]
  is: "0x69462a81ba94d64c404575f1899a464f123497a2"
  says: "a council member"
  for: [notes]
- id: member-2-need
  call: "0x69462a81ba94d64c404575f1899a464f123497a2"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "that member is a Safe that needs one of its keys"
  for: [what, notes]
- id: member-3
  call: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  fn: "members(uint256)(address)"
  args: [3]
  is: "0x84bf0ac41eeb74373ddddae8b7055bf2bd3ce6e0"
  says: "a council member"
  for: [notes]
- id: member-3-need
  call: "0x84bf0ac41eeb74373ddddae8b7055bf2bd3ce6e0"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that member is a Safe that needs two of its keys"
  for: [notes]
- id: member-4
  call: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  fn: "members(uint256)(address)"
  args: [4]
  is: "0x9b8be3278b7f0168d82059eb6bac5991dcdfa803"
  says: "a council member"
  for: [notes]
- id: member-4-need
  call: "0x9b8be3278b7f0168d82059eb6bac5991dcdfa803"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "that member is a Safe that needs one of its keys"
  for: [what, notes]
- id: member-5
  call: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  fn: "members(uint256)(address)"
  args: [5]
  is: "0xb7ac3a79a23b148c85fba259712c5a1e7ad0ca44"
  says: "a council member"
  for: [notes]
- id: member-5-need
  call: "0xb7ac3a79a23b148c85fba259712c5a1e7ad0ca44"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "that member is a Safe that needs one of its keys"
  for: [what, notes]
- id: member-6
  call: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  fn: "members(uint256)(address)"
  args: [6]
  is: "0xc3abc9f9aa75be8341e831482cda0125a7b1a23e"
  says: "a council member"
  for: [notes]
- id: member-6-need
  call: "0xc3abc9f9aa75be8341e831482cda0125a7b1a23e"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "that member is a Safe that needs one of its keys"
  for: [what, notes]
- id: member-7
  call: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  fn: "members(uint256)(address)"
  args: [7]
  is: "0xfb90da9dc45378a1b50775beb03ad10c7e8dc231"
  says: "a council member"
  for: [notes]
- id: member-7-need
  call: "0xfb90da9dc45378a1b50775beb03ad10c7e8dc231"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "that member is a Safe that needs one of its keys"
  for: [what, notes]
- id: foundation-need
  call: "0xbc1653bd3829dfec575afc3816d4899cd103b51c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Foundation Safe needs three signatures"
  for: [what, evidence-1]
- id: upgrades-vault
  call: "0xc2a36181fb524a6befe639afed37a67e77d62cf1"
  fn: "getProxyAdmin(address)(address)"
  args: ["0xbed1eb542f9a5aa6419ff3deb921a372681111f6"]
  is: "0xc2a36181fb524a6befe639afed37a67e77d62cf1"
  says: "this proxy admin can replace the code of the shared vault"
  for: [what, notes]
- id: admin-owner
  call: "0xc2a36181fb524a6befe639afed37a67e77d62cf1"
  fn: "owner()(address)"
  is: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  says: "the proxy admin obeys the upgrade handler"
  for: [what, notes]
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbed1eb542f9a5aa6419ff3deb921a372681111f6"]
  is: 20239276620206
  says: "the shared vault's USDC, 6 decimals"
  for: [evidence-2, notes]
- id: deposit
  source: "0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68"
  file: contracts/bridge/ntv/NativeTokenVaultBase.sol
  line: 504
  has: _token.safeTransferFrom(_from, address(this), _amount);
  says: "a deposit pulls the token from the user into the vault"
  for: [whose]
- id: chains-owner
  call: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  fn: "owner()(address)"
  is: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  says: "the handler owns the contract that sets Era's code"
  for: [notes]
- id: lido-asks
  call: "0x41527b2d03844db6b0945f25702cb958b6d55989"
  fn: "zkSync()(address)"
  is: "0x32400084C286CF3E17e7B677ea9583e60a000324"
  says: "Lido's bridge pays out on what ZKsync Era's contract says"
  for: [notes]
- id: lido-held
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x41527b2d03844db6b0945f25702cb958b6d55989"]
  is: 127666743665259694181
  says: "Lido's bridge holds 127.67 wstETH"
  for: [notes]
- id: lido-depositors
  source: "0x43a66b32c9adca1a59b273e69b61da5197c21ccd"
  file: "zksync/l1/contracts/L1ERC20Bridge.sol"
  line: 215
  has: "_token.safeTransferFrom(_from, address(this), _amount);"
  says: "users pay the wstETH in to have it on Era"
  for: [whose, notes]
- id: usdc-asks
  call: "0xf553e6d903aa43420ed7e3bc2313be9286a8f987"
  fn: "BRIDGE_HUB()(address)"
  is: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  says: "the USDC bridge pays out on what the Bridgehub says"
  for: [notes]
- id: hub-owner
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "owner()(address)"
  is: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  says: "the handler owns the Bridgehub"
  for: [notes]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf553e6d903aa43420ed7e3bc2313be9286a8f987"]
  is: 153518249751
  says: "the USDC bridge holds 153,518 USDC"
  for: [notes]
- id: usdc-depositors
  source: "0x2ccd5486ea1b2a52dcd387c01314f6a328f66cbb"
  file: "src/L1USDCBridge.sol"
  line: 158
  has: "_token.safeTransferFrom(_from, address(this), _amount);"
  says: "users pay the USDC in to have it on other chains"
  for: [whose, notes]
- id: run-2
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/eecbceacdd231431dd27233ad52300f083e4c1c7/multisig-power/fork/other-escrows/zksync.txt"
  says: "a second run on a fork: the same nine keys empty both bridges through false messages; eight do not"
  for: [what, justification, notes]
- id: run-2-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/eecbceacdd231431dd27233ad52300f083e4c1c7/multisig-power/fork/other-escrows/ZkEscrows.t.sol"
  says: "the test that made it"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8f026dc1ff82eb993fbd3257bad87a4750c8e234/message-owners/zksync-run.txt"
  says: "the run on a fork: nine test keys empty the vault's ETH and USDC, and eight do not"
  for: [what, evidence-2, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8f026dc1ff82eb993fbd3257bad87a4750c8e234/message-owners/ZkBoard.t.sol"
  says: "the test that made it"
  for: [evidence-2, notes]
- id: used
  tx: "0x2bc04fc95a1656459fc86a219ab75b1b455460809712309dbf605b069f0274aa"
  to: "0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1"
  ok: true
  says: "an emergency upgrade signed by six council Safes and three Foundation owners"
  for: [evidence-3, notes]
- id: member-can-move
  call: "0xfb90da9dc45378a1b50775beb03ad10c7e8dc231"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002f73918c0f92fa9ad3cfa87611677345a98cea6f00000000000000000000000029d2e773a31c07d375c50f0110422832bd044d08"
  from: "0xfb90da9dc45378a1b50775beb03ad10c7e8dc231"
  is: "0x"
  says: "a council Safe can put a contract in the place of its key"
  for: [justification, action]
- id: foundation-can-move
  call: "0xbc1653bd3829dfec575afc3816d4899cd103b51c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000064feca7976955a512ab9159f91e7dd1d5542529300000000000000000000000029d2e773a31c07d375c50f0110422832bd044d08"
  from: "0xbc1653bd3829dfec575afc3816d4899cd103b51c"
  is: "0x"
  says: "the Foundation Safe can do the same"
  for: [justification, action]
- id: new-board
  call: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  data: "0x7aedf33700000000000000000000000029d2e773a31c07d375c50f0110422832bd044d08"
  from: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  is: "0x"
  says: "an upgrade can name another board"
  for: [action, notes]
- id: new-board-other
  call: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  data: "0x7aedf33700000000000000000000000029d2e773a31c07d375c50f0110422832bd044d08"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: member-0-owners
  call: "0x34ea62d4b9bbb8ad927efb6ab31e3ab3474ac93a"
  fn: "getOwners()(address[])"
  is: ["0xd20a09d16964aefc8c8c5355c5141f54274521c7", "0xdf1aa0495c815a1b9156796a741885a4834ec012"]
  says: "its 2 owners: any one of them can sign for it and change its owners"
  for: [justification, action, notes]
- id: member-0-key
  code: "0xdf1aa0495c815a1b9156796a741885a4834ec012"
  is: empty
  says: "an owner of that Safe without code: one ECDSA key is enough"
  for: [what, justification, notes]
- id: member-1-owners
  call: "0x35ea56fd9ead2567f339eb9564b6940b9dd5653f"
  fn: "getOwners()(address[])"
  is: ["0x78834238c8f4ca04c73256d221cd6a1d29b9a81c", "0x6da259fd6b42d6bab9d22c01418f87c13a271478", "0xa5d0084a766203b463b3164dfc49d91509c12dab", "0x53a26f48ed901336d7c165b85e6f43d9f8dbeaa7", "0x3846c3a30e62075fa916216b35ef04b8f53931f6"]
  says: "its 5 owners: two of them can sign for it and change its owners"
  for: [justification, action, notes]
- id: member-2-owners
  call: "0x69462a81ba94d64c404575f1899a464f123497a2"
  fn: "getOwners()(address[])"
  is: ["0x3766ae19984f845bb149e05b6f7e14ffb4f85a1a", "0xaaadaa000867fb883089b7e528d7ea96937b777f", "0x5f18752518d81e4afbb28341edfba9aa0e16707c", "0xf3d913d11dd577dde5da4f2aa9611aa799185c46", "0x371f6e45784e7dfbea2dc18edb68cd90ad530e6c", "0x23aaad48a6409d98fcc2e9061cd2f437ff4e5839", "0x6754cafce32a1bd1a8c88abc19a113365b85917f", "0xe968fb773e54f77350a427b057fdb44e6592e338", "0x7be0ff978bb8c96f78fb1b1fc6c04b5b572a80b8", "0x670b24610df99b1685aeac0dfd5307b92e0cf4d7", "0x663ec2bfb273447dc236a646d6daaa333aab08f7"]
  says: "its 11 owners: any one of them can sign for it and change its owners"
  for: [justification, action, notes]
- id: member-2-key
  code: "0x663ec2bfb273447dc236a646d6daaa333aab08f7"
  is: empty
  says: "an owner of that Safe without code: one ECDSA key is enough"
  for: [what, justification, notes]
- id: member-3-owners
  call: "0x84bf0ac41eeb74373ddddae8b7055bf2bd3ce6e0"
  fn: "getOwners()(address[])"
  is: ["0x12b2925293169a3ec4e794c44840c0f5737658fb", "0xb2be7f1957fe3c3be912e8c736d7e6e8459d386c", "0xb438667fea1ce20951430a68731f73f55d93d678", "0x3133781381bc58564d5e9888c208ed0b7bd7721f"]
  says: "its 4 owners: two of them can sign for it and change its owners"
  for: [justification, action, notes]
- id: member-4-owners
  call: "0x9b8be3278b7f0168d82059eb6bac5991dcdfa803"
  fn: "getOwners()(address[])"
  is: ["0xe2eb80c72fa12ba50b3bd6545709dc153d5b26d2", "0x98e24e308c4b7cdadcf4d116b2b8939a21420ba1", "0xc8e2806a97413b5496a1ba6050b517cc98d0efca", "0x7dca405b791cde56aa60f036c95ec2efe283647e", "0x239ccb0a6fc59fc6a53584613707f815503a6aaf", "0xc2cd2330a575af7f124e07820e7c4abfaed02392", "0xcb218cd15faa4dbac294b15c7ce99482783d7ad6", "0xd757d6a02cd5af9aef163d7eb8034f75ac22b553", "0xbab69188f07f2569a41c5b875e147216d974eb3e"]
  says: "its 9 owners: any one of them can sign for it and change its owners"
  for: [justification, action, notes]
- id: member-4-key
  code: "0xbab69188f07f2569a41c5b875e147216d974eb3e"
  is: empty
  says: "an owner of that Safe without code: one ECDSA key is enough"
  for: [what, justification, notes]
- id: member-5-owners
  call: "0xb7ac3a79a23b148c85fba259712c5a1e7ad0ca44"
  fn: "getOwners()(address[])"
  is: ["0xdf28907a6a272fa06333a197d7f0379a0f8f00aa", "0xafc7805c640c4a9e5d28f6a5eae23b50e59b831c", "0xce20135ac0253650e28ea14911c69f1fadd8b06f"]
  says: "its 3 owners: any one of them can sign for it and change its owners"
  for: [justification, action, notes]
- id: member-5-key
  code: "0xce20135ac0253650e28ea14911c69f1fadd8b06f"
  is: empty
  says: "an owner of that Safe without code: one ECDSA key is enough"
  for: [what, justification, notes]
- id: member-6-owners
  call: "0xc3abc9f9aa75be8341e831482cda0125a7b1a23e"
  fn: "getOwners()(address[])"
  is: ["0xf10697cd80ffc0a70bc8e9ab03d6d6596cc143e0", "0xbaeaaaad23d2c46665b95a4fd7a16303afd45747"]
  says: "its 2 owners: any one of them can sign for it and change its owners"
  for: [justification, action, notes]
- id: member-6-key
  code: "0xbaeaaaad23d2c46665b95a4fd7a16303afd45747"
  is: empty
  says: "an owner of that Safe without code: one ECDSA key is enough"
  for: [what, justification, notes]
- id: member-7-owners
  call: "0xfb90da9dc45378a1b50775beb03ad10c7e8dc231"
  fn: "getOwners()(address[])"
  is: ["0x2f73918c0f92fa9ad3cfa87611677345a98cea6f"]
  says: "its one owner can sign for it and change its owners"
  for: [justification, action, notes]
- id: member-7-key
  code: "0x2f73918c0f92fa9ad3cfa87611677345a98cea6f"
  is: empty
  says: "an owner of that Safe without code: one ECDSA key is enough"
  for: [what, justification, notes]
- id: foundation-owners
  call: "0xbc1653bd3829dfec575afc3816d4899cd103b51c"
  fn: "getOwners()(address[])"
  is: ["0x64feca7976955a512ab9159f91e7dd1d55425293", "0xa10fcd4b012467fac48ce63838b7be56ab16be52", "0x56b3120c32ae9c3188fafc5cc542f9c53b0b2222", "0x441e5c8910ef39996b2d01499509861228cbc2d1", "0x0b2e7ffbcd1e3e6f5034555fb638889fe7564709", "0x610e45f112e0c8a9aa7137677c83e7a198a1b991"]
  says: "the Foundation Safe's six owners: three of them can sign for it and change its owners"
  for: [justification, action, notes]
- id: foundation-key-1
  code: "0x64feca7976955a512ab9159f91e7dd1d55425293"
  is: empty
  says: "this Foundation owner has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: foundation-key-2
  code: "0xa10fcd4b012467fac48ce63838b7be56ab16be52"
  is: empty
  says: "this Foundation owner has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: foundation-key-3
  code: "0x56b3120c32ae9c3188fafc5cc542f9c53b0b2222"
  is: empty
  says: "this Foundation owner has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: foundation-key-4
  code: "0x441e5c8910ef39996b2d01499509861228cbc2d1"
  is: empty
  says: "this Foundation owner has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: foundation-key-5
  code: "0x0b2e7ffbcd1e3e6f5034555fb638889fe7564709"
  is: empty
  says: "this Foundation owner has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: foundation-key-6
  code: "0x610e45f112e0c8a9aa7137677c83e7a198a1b991"
  is: empty
  says: "this Foundation owner has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: vault-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbed1eb542f9a5aa6419ff3deb921a372681111f6"]
  is: 39349596469755492048792
  says: "the shared vault's ETH: 39,350"
  for: [evidence-2, notes]
- id: author
  source: "0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1"
  file: "src/EmergencyUpgradeBoard.sol"
  line: 10
  has: "@author Matter Labs"
  says: "the verified source names Matter Labs, which builds ZKsync"
  for: [project]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the board runs any upgrade at once on 6 council Safes and 3 Foundation owners, nine plain keys (runs-it, any-call, member-*-key, foundation-key-*); those Safes can swap owners (*-owners)"
  claims: "f2955544d88a6f82cf54f4b5d05e29683a77ae3ce0f83af106c9e2350d89ae47"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Added escrows hold: Lido's bridge trusts Era's diamond, the USDC bridge the Bridgehub, and the handler owns the Bridgehub's ProxyAdmin and Era's chain-type manager. $398,158 = $244,680 + $153,478."
  claims: "4a3eb4232bc52aa5ade17471fda9f15384fa2734f87f022a66a641122f95477e"
related: [l1nativetokenvault-bed1eb54-snark-proof-release]
---

## What happens

ZKsync's emergency upgrades pass here once six of eight council members and the ZK Foundation have signed. They run at once and can change any contract its upgrade handler owns. All sign with ECDSA. A quantum attacker with nine of the keys replaces the shared vault's code and takes users' funds.

## Evidence

- [executeEmergencyUpgrade](https://etherscan.io/address/0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1#code) asks the [council](https://etherscan.io/address/0x29d2e773a31c07d375c50f0110422832bd044d08#code) and the [Foundation's Safe](https://etherscan.io/address/0xbc1653bd3829dfec575afc3816d4899cd103b51c) whether they signed, then runs the upgrade in the same call.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/8f026dc1ff82eb993fbd3257bad87a4750c8e234/message-owners/zksync-run.txt), nine test keys take all 39,350 ETH and 20.2 million USDC of the [vault](https://etherscan.io/address/0xbed1eb542f9a5aa6419ff3deb921a372681111f6). With eight, nothing happens.
- This path is in use: [an upgrade](https://etherscan.io/tx/0x2bc04fc95a1656459fc86a219ab75b1b455460809712309dbf605b069f0274aa) in December 2026 carried signatures of six council members and three Foundation owners.

## Reviewer notes

### Mechanism

The board checks no signature itself: it asks the council's contract and the Foundation's Safe (ERC-1271). The council accepts six of its eight members, all Safes. Six of those need one signature each, and each has a plain ECDSA key among its owners, so six keys are enough. The Foundation's Safe needs three, and its six owners are all plain keys. That makes nine. The board then calls executeEmergencyUpgrade on the upgrade handler 0xe30dca30, which has no delay on this path and makes any call. The handler owns the proxy admin 0xc2a36181 of the shared vault, so one call replaces the vault's code.

Anyone may submit the signatures.

Rating: the fix needs no protocol change, but several parties act: three of the eight council Safes, or the Foundation's Safe, have to stop accepting ECDSA keys, and each Safe changes its owners itself, on its owners' signatures. The handler can also be given another board, by an upgrade. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 4,417 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1: verified, name EmergencyUpgradeBoard
- `value.usd` is what the shared vault 0xbed1eb54 holds at the block, by tools/new_finding.py: ETH and 30 priced tokens. The board holds nothing. The vault's own card counts the same money.
- Also in `value.usd`, from [a second run](https://github.com/ethereum/pq-chain-analysis/blob/eecbceacdd231431dd27233ad52300f083e4c1c7/multisig-power/fork/other-escrows/zksync.txt): Lido's wstETH bridge to Era, `0x41527b2d`, $244,680, and a USDC bridge to other ZKsync chains, `0xf553e6d9`, $153,478 (no card for either). They pay out when Era's contract or the Bridgehub calls a message true. The nine keys make both say yes to any, and three false messages empty them.
- Whose money: users', who pay it in (checks deposit, lido-depositors and usdc-depositors).
- The run adds test keys to six council Safes and to the Foundation's Safe; every contract runs its real code. Refused: five council members, or two Foundation signatures.
- The run takes ETH and USDC. The vault's other tokens can leave the same way; they were not moved in the run.
- Not read: the slower upgrade path, which needs a vote on ZKsync Era.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing the contracts that act as owner on a signature or another chain's message (#209); judgment, checks and the run written.
- 2026-12-30: after skylenet's reading (#6595), the owners of all nine Safes are read and the keys counted from them: nine stands. The project and the vault's ETH now have checks.
- 2027-01-01: two bridges that believe ZKsync's contracts added, each from a run: value 86,497,058 to 86,895,216 (#209). MEDIUM stands.
