---
id: emergencyupgradeboard-3dbd9c38-forged-upgrade
format: 2
title: "Forged council signatures upgrade ZKsync's contracts with no delay"
status: candidate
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
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 86497058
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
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

The board checks no signature itself: it asks the council's contract and the Foundation's Safe (ERC-1271). The council accepts six of its eight members, all Safes. Six of those need one signature each and two need two, so six keys are enough; the Foundation's Safe needs three. The board then calls executeEmergencyUpgrade on the upgrade handler 0xe30dca30, which has no delay on this path and makes any call. The handler owns the proxy admin 0xc2a36181 of the shared vault, so one call replaces the vault's code.

Anyone may submit the signatures.

Rating: the fix needs no protocol change, but several parties act: three of the eight council Safes, or the Foundation's Safe, have to stop accepting ECDSA keys, and each Safe changes its owners itself. The handler can also be given another board, by an upgrade. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 4,417 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x3dbd9c38cc4a0d380fe9e32ace0d2b147ad29ff1: verified, name EmergencyUpgradeBoard
- `value.usd` is what the shared vault 0xbed1eb54 holds at the block, by tools/new_finding.py: ETH and 30 priced tokens. The board holds nothing. The vault's own card counts the same money.
- The run adds test keys to six council Safes and to the Foundation's Safe; every contract runs its real code. Refused: five council members, or two Foundation signatures.
- The run takes ETH and USDC. The vault's other tokens can leave the same way; they were not moved in the run.
- Not read: the slower upgrade path, which needs a vote on ZKsync Era.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing the contracts that act as owner on a signature or another chain's message (#209); judgment, checks and the run written.
