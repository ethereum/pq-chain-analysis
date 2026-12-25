---
id: upgradebeaconproxy-5d94309e-signer-key
format: 2
title: "Nomad bridge replica accepts roots on one updater's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key installs a false message root; a 2-of-3 recovery Safe can replace the updater or the code."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5d94309e5a0090b165fa4181519701637b6daeba"
  name: "UpgradeBeaconProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d94309e5a0090b165fa4181519701637b6daeba#code
  proxy_of: "0x7f221a1850c12b57fed1f0831dd25399a13b68c2"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3009c99d370b780304d2098196f1ebf779a4777a"
value:
  usd: 305
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the replica to check a post-quantum updater signature, or retire it."
evidence_level: source
checks:
- id: recover
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/NomadBase.sol
  line: 135
  has: return (ECDSA.recover(_digest, _signature) == updater);
  says: the signature is recovered with ECDSA and must equal the stored updater
  for:
  - what
  - evidence-1
- id: update
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/Replica.sol
  lines:
  - 136
  - 141
  has: _isUpdaterSignature(_oldRoot, _newRoot, _signature),
  says: update requires the updater's signature on the old and new root
  for:
  - what
  - evidence-1
- id: no-1271
  bytecode: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
  - evidence-1
  - notes
- id: no-1271-legacy
  bytecode: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: updater
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: updater()(address)
  is: '0x5067c8a9cbf708f885195aa318f8d7a3f2f5d112'
  says: the stored updater at the block
  for:
  - what
  - evidence-1
  - notes
- id: updater-code
  code: '0x5067c8a9cbf708f885195aa318f8d7a3f2f5d112'
  is: empty
  says: the updater account has no code
  for:
  - what
  - notes
- id: updater-nonce
  nonce: '0x5067c8a9cbf708f885195aa318f8d7a3f2f5d112'
  is: 0
  says: the updater account has sent no transaction
  for:
  - notes
- id: setter
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/Replica.sol
  line: 233
  has: function setUpdater(address _updater) external onlyOwner {
  says: the owner can replace the updater
  for:
  - justification
  - action
  - evidence-2
  - notes
- id: setconf
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/Replica.sol
  lines:
  - 244
  - 250
  has: confirmAt[_root] = _confirmAt;
  says: the owner can set any root's confirmation time without a signature
  for:
  - justification
  - notes
- id: owner
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: owner()(address)
  is: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  says: the owner is the governance router
  for:
  - justification
  - action
  - evidence-2
  - admin
  - notes
- id: inrec
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  fn: inRecovery()(bool)
  is: true
  says: the governance router is in recovery mode at the block
  for:
  - justification
  - evidence-3
  - notes
- id: recman
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  fn: recoveryManager()(address)
  is: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  says: the recovery manager that runs governance in recovery mode
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: recman-threshold
  call: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  fn: getThreshold()(uint256)
  is: 2
  says: the recovery manager Safe needs two signatures
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: recman-owners
  call: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  fn: getOwners()(address[])
  is:
  - '0xea24ac04defb338ca8595c3750e20166f3b4998a'
  - '0xde9cfb1216889dee0cab8afb04c63911427659e4'
  - '0xcc20f031b2f06374e4986af33a36bdda55bed21d'
  says: the recovery manager Safe has three owners
  for:
  - evidence-3
  - notes
- id: recman-nonce
  call: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  fn: nonce()(uint256)
  is: 4
  says: the recovery manager Safe has executed four transactions
  for:
  - notes
- id: governor
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  fn: governor()(address)
  is: '0x93277b8f5939975b9e6694d5fd2837143afbf68a'
  says: the governor address at the block
  for:
  - notes
- id: gov-mod
  source: '0xe9f0a0a787ceea82f1c8fe7a783826ebd181e707'
  file: packages/contracts-core/contracts/governance/GovernanceRouter.sol
  lines:
  - 168
  - 178
  has: msg.sender == recoveryManager || msg.sender == address(this),
  says: in recovery mode the recovery manager may call governance functions
  for:
  - justification
  - action
  - notes
- id: gov-exec
  source: '0xe9f0a0a787ceea82f1c8fe7a783826ebd181e707'
  file: packages/contracts-core/contracts/governance/GovernanceRouter.sol
  lines:
  - 250
  - 273
  has: _callLocal(_localCalls[i]);
  says: executeGovernanceActions makes local calls from the router, the replica's owner
  for:
  - justification
  - action
  - notes
- id: beacon-in-proxy
  bytecode: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  has: 0876dfe4acae0e1c0a43302716483f5752298b71
  says: the proxy's code holds its upgrade beacon
  for:
  - proxy_of
  - upgradeable
- id: beacon-impl
  call: '0x0876dfe4acae0e1c0a43302716483f5752298b71'
  data: '0x00000000'
  is: '0x0000000000000000000000007f221a1850c12b57fed1f0831dd25399a13b68c2'
  says: the beacon returns the Replica implementation
  for:
  - proxy_of
  - upgradeable
- id: beacon-ctrl
  bytecode: '0x0876dfe4acae0e1c0a43302716483f5752298b71'
  has: db378579c2af11817eea21474a39f95b5b9dfd7e
  says: the beacon's code holds its controller, the one caller that can change the implementation
  for:
  - upgradeable
  - notes
- id: ctrl-upgrade
  source: '0xdb378579c2af11817eea21474a39f95b5b9dfd7e'
  file: contracts/upgrade/UpgradeBeaconController.sol
  lines:
  - 31
  - 33
  has: onlyOwner
  says: the controller's owner upgrades a beacon
  for:
  - upgradeable
  - action
  - justification
  - notes
- id: ctrl-owner
  call: '0xdb378579c2af11817eea21474a39f95b5b9dfd7e'
  fn: owner()(address)
  is: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  says: the governance router owns the beacon controller
  for:
  - upgradeable
  - notes
- id: committed
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: committedRoot()(bytes32)
  is: '0x6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb1'
  says: the committed root at the block
  for:
  - what
  - notes
- id: confirm-committed
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: confirmAt(bytes32)(uint256)
  args:
  - '0x6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb1'
  is: 1674255491
  says: the committed root became confirmable on 2023-01-20
  for:
  - what
  - notes
- id: last-update
  logs: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  topic: '0x608828ad904a0c9250c09004ba7226efb08f35a5c815bb3f76b5a8a271cd08b2'
  from: 16450900
  to: 16451100
  topics:
  - null
  - null
  - '0x6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb1'
  count: 1
  says: the Update that set the current committed root was at block 16,450,999
  for:
  - notes
- id: state
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: state()(uint8)
  is: 1
  says: the replica is active at the block
  for:
  - notes
- id: optimistic
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: optimisticSeconds()(uint256)
  is: 1800
  says: a new root waits 1,800 seconds before it is confirmable
  for:
  - notes
- id: remotedomain
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: remoteDomain()(uint32)
  is: 1635148152
  says: the domain of the home chain it follows
  for:
  - notes
- id: xcm
  call: '0xfe8874778f946ac2990a29eba3cfd50760593b2f'
  fn: isReplica(address)(bool)
  args:
  - '0x5d94309e5a0090b165fa4181519701637b6daeba'
  is: true
  says: the connection manager enrolls this address as a replica
  for:
  - what
  - notes
- id: xcm-domain
  call: '0xfe8874778f946ac2990a29eba3cfd50760593b2f'
  fn: domainToReplica(uint32)(address)
  args:
  - 1635148152
  is: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  says: domain 1635148152 maps to this address
  for:
  - notes
- id: test-update
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  data: '0xb31c01fb6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb11111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410669be303744668561eb13f66e0adf57ca5dee24c393a23daf95f7c875f2adee75614f13124c8d85accbe6de5e9dba0e99795b0ff420f1110117bc811ed9f13b1c00000000000000000000000000000000000000000000000000000000000000'
  override: &id001
    '0x5d94309e5a0090b165fa4181519701637b6daeba':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000065': '0x000000000000000000000001f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with a test key in the updater slot (stateDiff), update passes
  for:
  - what
  - evidence-1
  - notes
- id: test-update-no
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  data: '0xb31c01fb6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb11111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410669be303744668561eb13f66e0adf57ca5dee24c393a23daf95f7c875f2adee75614f13124c8d85accbe6de5e9dba0e99795b0ff420f1110117bc811ed9f13b1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '!updater sig'
  says: without the test key the signature is refused
  for:
  - what
  - evidence-1
  - notes
- id: test-update-old
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  data: '0xb31c01fb22222222222222222222222222222222222222222222222222222222222222221111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410669be303744668561eb13f66e0adf57ca5dee24c393a23daf95f7c875f2adee75614f13124c8d85accbe6de5e9dba0e99795b0ff420f1110117bc811ed9f13b1c00000000000000000000000000000000000000000000000000000000000000'
  override: *id001
  reverts_with: not current update
  says: an update not building on the committed root is refused
  for:
  - what
  - notes
- id: test-update-bad
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  data: '0xb31c01fb6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb11111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410669be303744668561eb12f66e0adf57ca5dee24c393a23daf95f7c875f2adee75614f13124c8d85accbe6de5e9dba0e99795b0ff420f1110117bc811ed9f13b1c00000000000000000000000000000000000000000000000000000000000000'
  override: *id001
  reverts_with: '!updater sig'
  says: a changed signature is refused
  for:
  - notes
- id: set-ok
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  data: '0x9d54f419000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  is: 0x
  says: the router can replace the updater
  for:
  - justification
  - action
  - evidence-2
  - notes
- id: set-no
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  data: '0x9d54f419000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: 'Ownable: caller is not the owner'
  says: another sender cannot replace the updater
  for:
  - notes
- id: exec-gov
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  data: '0x81dccd56000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000005d94309e5a0090b165fa4181519701637b6daeba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000249d54f419000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  is: 0x
  says: the recovery manager Safe can make the router replace the updater
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: exec-gov-no
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  data: '0x81dccd56000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000005d94309e5a0090b165fa4181519701637b6daeba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000249d54f419000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '! called by recovery manager'
  says: another sender cannot make the router act
  for:
  - notes
- id: exec-gov-up
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  data: '0x81dccd5600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000db378579c2af11817eea21474a39f95b5b9dfd7e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004499a88ec40000000000000000000000000876dfe4acae0e1c0a43302716483f5752298b710000000000000000000000003009c99d370b780304d2098196f1ebf779a4777a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  is: 0x
  says: the recovery manager Safe can make the router upgrade the beacon
  for:
  - justification
  - action
  - upgradeable
  - notes
- id: up-ok
  call: '0xdb378579c2af11817eea21474a39f95b5b9dfd7e'
  data: '0x99a88ec40000000000000000000000000876dfe4acae0e1c0a43302716483f5752298b710000000000000000000000003009c99d370b780304d2098196f1ebf779a4777a'
  from: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  is: 0x
  says: the router can replace the implementation through the controller
  for:
  - upgradeable
  - justification
  - action
  - notes
- id: up-no
  call: '0xdb378579c2af11817eea21474a39f95b5b9dfd7e'
  data: '0x99a88ec40000000000000000000000000876dfe4acae0e1c0a43302716483f5752298b710000000000000000000000003009c99d370b780304d2098196f1ebf779a4777a'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: 'Ownable: caller is not the owner'
  says: another sender cannot replace the implementation
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5d94309e5a0090b165fa4181519701637b6daeba'
  is: 144032249056287041928
  says: the replica holds 144.03 DAI at the block
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: frax
  call: '0x853d955acef822db058eb8505911ed77f175b99e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5d94309e5a0090b165fa4181519701637b6daeba'
  is: 162605255415879677493
  says: the replica holds 162.61 FRAX at the block
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: dai-tx
  tx: '0x62414731101e352301a1a55a5a9ec1f4265ff8b62dc94df1b84a3484a392748d'
  to: '0x6b175474e89094c44da98b954eedeac495271d0f'
  ok: true
  says: an ordinary account sent the DAI to the replica in a plain transfer
  for:
  - evidence-3
  - whose
  - notes
- id: frax-tx
  tx: '0x1ea4f95897567082e24657cdb7ececdaba49c0439c42284c2411c033e094362e'
  to: '0x853d955acef822db058eb8505911ed77f175b99e'
  ok: true
  says: an ordinary account sent the FRAX to the replica in a plain transfer
  for:
  - evidence-3
  - whose
  - notes
- id: dai-log
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - null
  - '0x0000000000000000000000005d94309e5a0090b165fa4181519701637b6daeba'
  from: 15259863
  to: 15259863
  count: 1
  says: one DAI transfer to the replica at block 15,259,863
  for:
  - evidence-3
  - whose
  - notes
- id: frax-log
  logs: '0x853d955acef822db058eb8505911ed77f175b99e'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - null
  - '0x0000000000000000000000005d94309e5a0090b165fa4181519701637b6daeba'
  from: 15259539
  to: 15259539
  count: 1
  says: one FRAX transfer to the replica at block 15,259,539
  for:
  - evidence-3
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6d-0637-76e7-95f8-5a61ed7998e4, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tools/verify_card.py, another model, from --prepare: all checks pass; test-key update passes with updater slot stateDiff; recovery Safe 2-of-3 can setUpdater and upgrade; MEDIUM kept"
  claims: "604f94619cad7077746160470d74c6877667f201cd2ce000bab12332eaf7891c"
- who: "skylenet:T-01a2aa6d-0637-76e7-95f8-5a61ed7998e4, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tools/verify_card.py, another model, from --prepare: all checks pass; test-key update passes with updater slot stateDiff; recovery Safe 2-of-3 can setUpdater and upgrade; MEDIUM kept"
  claims: "75b690548c6163697a1e2b614c6c7b05f34686797e3f5619eb6dae2d65e0b743"
related:
- upgradebeaconproxy-5d94309e-rotate-signer-before-migrating
---

## What happens

This Nomad contract holds the message root of another chain and accepts a new one when its stored updater has signed it with ECDSA. A quantum attacker who derives that key can install a false root and prove messages that were never sent.

## Evidence

- [update](https://etherscan.io/address/0x7f221a1850c12b57fed1f0831dd25399a13b68c2#code) recovers the signer with ECDSA and requires the stored updater.
- The [owner](https://etherscan.io/address/0x3009c99d370b780304d2098196f1ebf779a4777a), Nomad's governance router, can replace the updater.
- Its [recovery manager](https://etherscan.io/address/0xda2f881f7f4e9d2b9559f97c7670472a85c1986a), a 2-of-3 Safe, runs governance while recovery is on.

## Reviewer notes

### Mechanism

The address is an UpgradeBeaconProxy whose immutable beacon 0x0876dfe4… returns the Replica implementation 0x7f221a18…. Replica.update (Replica.sol, lines 130 to 149) requires _oldRoot == committedRoot (line 136), recovers the signer with ECDSA over the eth-signed keccak256(homeDomainHash || oldRoot || newRoot) and compares it with the stored updater (NomadBase.sol, line 135); it then sets confirmAt[_newRoot] and committedRoot. The updater 0x5067c8a9… has no code and nonce 0; the committed root 0x6706f6fb… was set by an update at block 16,450,999 and became confirmable on 2023-01-20, so no update has run since. The owner is the GovernanceRouter proxy 0x3009c99d…, in recovery (recoveryActiveAt 1668451007): its 2-of-3 recovery manager Safe 0xda2f881f… can call executeGovernanceActions with local calls (GovernanceRouter.sol, lines 250 to 273), which lets it call setUpdater (Replica.sol, line 233) or the UpgradeBeaconController 0xdb378579… (owned by the router) to change the implementation. The Replica holds 144.03 DAI and 162.61 FRAX ($305), sent by two ordinary accounts in plain transfers at blocks 15,259,863 and 15,259,539; the implementation has no function to move them. Rated MEDIUM (exposure rubric, step 3): a governance action by the recovery manager Safe.

### Checks

- eth_getCode at block 26,700,000: 439 bytes; the beacon 0x0876dfe4… returns the Replica 0x7f221a18…; the controller 0xdb378579… is owned by the router 0x3009c99d…
- owner() 0x3009c99d…; inRecovery() true; recoveryManager() 0xda2f881f…, a Safe with 3 owners and threshold 2, nonce 4
- updater() 0x5067c8a9… (no code, nonce 0); committedRoot 0x6706f6fb…; confirmAt(committedRoot) 1674255491 (2023-01-20); state 1; optimisticSeconds 1800; remoteDomain 1635148152; the connection manager 0xfe887477… maps domain 1635148152 to this address
- signed path: with a test key in the updater slot (stateDiff), update passes; without it, with a changed signature or a different old root it reverts (!updater sig, not current update)
- owner paths: setUpdater and the controller's upgrade sent from the router pass; from another sender they revert; executeGovernanceActions from the recovery manager Safe with a local setUpdater or upgrade call passes; from another sender it reverts
- value at block 26,700,000: 144.03 DAI + 162.61 FRAX = $305; each sent by an ordinary account in a plain transfer at blocks 15,259,863 and 15,259,539
- Ruled out: ERC-1271 (no isValidSignature selector); the updater has no code; no update since block 16,450,999
- Ruled out: a way to pass the check without the key.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; added the beacon and controller, the recovery manager and its governance calls, the updater key, the holdings and their senders, and test-key update checks.
