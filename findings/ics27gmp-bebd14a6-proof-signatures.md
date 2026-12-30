---
id: ics27gmp-bebd14a6-proof-signatures
format: 2
title: Eureka GMP app makes calls on votes a quantum computer could forge
status: confirmed
severity: HIGH
justification: Forged Ed25519 votes make any sender's account call anything once the app is unpaused; only the Hub can fix the proof.
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e"
  name: "ICS27GMP"
  project: cosmos
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e#code
  proxy_of: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the GMP app paused until the Hub's validators move to post-quantum keys, and plan how cosmoshub-0 stops trusting Ed25519.
evidence_level: source
checks:
- id: on-recv
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  line: 134
  has: "function onRecvPacket(IIBCAppCallbacks.OnRecvPacketCallback calldata msg_)"
  says: onRecvPacket handles a packet the router passes to the GMP app
  for: [what, evidence-1]
- id: only-router
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  lines: [134, 139]
  has: "onlyRouter"
  says: only the router can call onRecvPacket
  for: [what, notes]
- id: when-not-paused
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  lines: [134, 139]
  has: "whenNotPaused"
  says: onRecvPacket is disabled while the GMP app is paused
  for: [notes]
- id: account-id
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  line: 162
  has: "clientId: msg_.destinationClient, sender: packetData.sender, salt: packetData.salt"
  says: the account is chosen by the destination client and the packet's sender and salt
  for: [what, notes]
- id: account-create
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  line: 164
  has: "IICS27Account account = _getOrCreateAccount(accountId);"
  says: onRecvPacket creates the sender's account if it does not exist
  for: [what, notes]
- id: account-call
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  line: 169
  has: "bytes memory result = account.functionCall(receiver, packetData.payload);"
  says: the account calls the packet's receiver with the packet's payload
  for: [what, evidence-1, justification]
- id: create2
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  line: 218
  has: "address accountAddress = Create2.deploy(0, accountIdHash, bytecode);"
  says: each new account is deployed by this proxy with CREATE2
  for: [notes]
- id: beacon-create
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  line: 73
  has: "$._accountBeacon = new UpgradeableBeacon(accountLogic, address(this));"
  says: initialize deploys the account beacon from this proxy
  for: [notes]
- id: nonce
  nonce: "0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e"
  is: 2
  says: the proxy has deployed only the account beacon (a contract starts at nonce 1), so no account exists
  for: [notes, evidence-3]
- id: router-app
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: getIBCApp(string)(address)
  args: ["gmpport"]
  is: "0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e"
  says: the router registers this GMP app on port gmpport
  for: [what, evidence-1]
- id: router-recv
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS26Router.sol
  line: 172
  has: "getClient(msg_.packet.destClient).verifyMembership(membershipMsg);"
  says: the router verifies an incoming packet with the light client before calling this app
  for: [what, evidence-1, justification]
- id: router-client
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: getClient(string)(address)
  args: ["cosmoshub-0"]
  is: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  says: the router uses the cosmoshub-0 light client
  for: [what, evidence-2]
- id: client-verify
  source: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  file: SP1ICS07Tendermint.sol
  line: 524
  has: "VERIFIER.verifyProof(proof.vKey, proof.publicValues, proof.proof);"
  says: the client checks every update and membership proof with its verifier
  for: [what, evidence-2]
- id: client-program
  call: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  fn: UPDATE_CLIENT_PROGRAM_VKEY()(bytes32)
  is: "0x00d38536f65ab10e7eff0895b1b9f7cf12f89691631742bb487fe090027e0e6d"
  says: the client pins one update program by its key
  for: [what, evidence-2, notes]
- id: program-source
  ref: "https://github.com/lfdt-ibc/ibc-contracts/blob/04b976779b51360ceba9a6eb023ca33086ac30e4/packages/tendermint-light-client/update-client/src/lib.rs#L160"
  says: the update program checks the header with tendermint's ProdVerifier
  for: [what, evidence-2, justification]
- id: ed25519
  ref: "https://github.com/cometbft/tendermint-rs/blob/d8c361ec5597e3f9a005d7211eec9c74eb9b04df/tendermint/src/crypto/default/signature.rs#L8-L20"
  says: tendermint-rs verifies each validator vote with Ed25519
  for: [what, evidence-2, justification]
- id: gmp-upgrade
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  line: 258
  has: "function _authorizeUpgrade(address) internal override restricted { }"
  says: upgrading the GMP app needs a role from its AccessManager
  for: [justification, action, notes]
- id: gmp-pause
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS27GMP.sol
  line: 77
  has: "function pause() external restricted {"
  says: the GMP app has a pause restricted by its AccessManager
  for: [action, notes]
- id: project-source
  source: "0x75688b39248a0a70549da82e00ff722eca91b1c3"
  file: ICS24Host.sol
  line: 11
  has: "https://github.com/cosmos/ibc/tree/main/spec/core/ics-024-host-requirements"
  says: the verified source names the team's cosmos GitHub org
  for: [project]
- id: beacon-impl
  call: "0x097b74fbce8882d22e6e683c5881a18f5893f4e3"
  fn: implementation()(address)
  is: "0x29939df86144f13ff030c0dcdf2d0d5e362cf10d"
  says: every GMP account runs the ICS27Account code at 0x29939df8 through the beacon
  for: [notes]
- id: account-only-gmp
  source: "0x29939df86144f13ff030c0dcdf2d0d5e362cf10d"
  file: node_modules/@cosmos/solidity-ibc-eureka/contracts/utils/ICS27Account.sol
  line: 54
  has: "function functionCall(address target, bytes calldata data) external onlyICS27 returns (bytes memory) {"
  says: only the GMP app can make an account call out
  for: [what, notes]
- id: account-self
  source: "0x29939df86144f13ff030c0dcdf2d0d5e362cf10d"
  file: node_modules/@cosmos/solidity-ibc-eureka/contracts/utils/ICS27Account.sol
  line: 74
  has: "function delegateExecute(address target, bytes calldata data) external onlySelf returns (bytes memory) {"
  says: a call from the account to itself can also run delegatecalls and send value
  for: [notes]
- id: gmp-authority
  call: "0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e"
  fn: authority()(address)
  is: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  says: the GMP app's restricted functions are governed by the router's AccessManager
  for: [justification, notes]
- id: gmp-upgrade-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e", "0x4f1ef286"]
  is: 0
  says: upgrading the GMP app needs the AccessManager admin role
  for: [justification, notes]
- id: gmp-pause-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e", "0x8456cb59"]
  is: 2
  says: pausing the GMP app needs the pauser role
  for: [action, notes]
- id: timelock-admin
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [0, "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"]
  is: [true, 0]
  says: the timelock holds the AccessManager admin role
  for: [justification, notes]
- id: timelock-delay
  call: "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"
  fn: getMinDelay()(uint256)
  is: 259200
  says: the timelock waits three days
  for: [notes]
- id: timelock-proposer
  call: "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"]
  is: true
  says: the 0x7b96 Safe proposes the timelock's operations
  for: [notes]
- id: no-port-removal
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: node_modules/@cosmos/solidity-ibc-eureka/contracts/ICS26Router.sol
  line: 102
  has: "require(address($._apps[portId]) == address(0), IBCPortAlreadyExists(portId));"
  says: a port, once registered, cannot be registered again; the router has no function that removes one
  for: [notes]
- id: paused
  call: "0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e"
  fn: paused()(bool)
  is: true
  says: the GMP app is paused at the block
  for: [what, evidence-3, justification, action, notes]
- id: paused-event
  logs: "0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 26699415
  to: 26699415
  count: 1
  says: it was paused at block 26,699,415
  for: [notes]
- id: unpause-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e", "0x3f4ba83a"]
  is: 3
  says: unpausing the GMP app needs role 3
  for: [evidence-3, notes]
- id: unpause-holder
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [3, "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"]
  is: [true, 0]
  says: the 0x7b96 Safe holds that role, with no delay
  for: [evidence-3, notes]
- id: unpause-works
  call: "0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e"
  data: "0x3f4ba83a"
  from: "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"
  is: "0x"
  says: called by the Safe, unpausing succeeds
  for: [evidence-3, justification, notes]
- id: unpause-refused
  call: "0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e"
  data: "0x3f4ba83a"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: another account may not
  for: [notes]
- id: safe-threshold
  call: "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe acts on 4 signatures
  for: [evidence-3, notes]
- id: safe-owners
  call: "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"
  fn: getOwners()(address[])
  is: ["0xbd470c663637595d0d270148d37fc18f2a466b88", "0x9d91034cf296a02ed54c18a1a2ab9520e5fc135d", "0xcb5d44d2324d36fffef0e594d8893c4fee908d4d", "0x64acc525dc35ebca8345fdf6e2a70d012a17740a", "0x00a8b36491dcc59f1998fa368842709abdd24ed7", "0xc0d49e392d0b54ab48498f66dcdae9965ee3862f", "0x34fa6325ad0db4d203299484049faeee0cd04bee"]
  says: the Safe has 7 owners
  for: [evidence-3, notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c54d-9923-7368-a5bb-fd11998505f2, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Paused at 26,699,415 and 26,740,000; seven plain keys hold pause role 2, only the 4-of-7 Safe holds unpause role 3; CREATE2 account addresses are known before creation, so a pause can strand funds."
  claims: "febc5daafae1fd541a130ae252e1e14cbe391d1e2128a65f48d92d926d8077f5"
related:
- ics26router-3af13430-proof-signatures
- sp1ics07tendermint-4bb8a05d-proof-signatures
---

## What happens

The Eureka GMP app lets a Cosmos sender's account here call any contract, once the router's cosmoshub-0 client verifies the packet. That proof rests on Hub validators' Ed25519 votes, which a quantum computer can forge. The app is paused; once unpaused, forged packets make any call.

## Evidence

- [onRecvPacket](https://etherscan.io/address/0x75688b39248a0a70549da82e00ff722eca91b1c3#code) makes the packet sender's account call the packet's receiver with its payload, after the router verifies the packet.
- The [cosmoshub-0 client](https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code) checks an SP1 proof of the pinned update program, which checks the Hub validators' Ed25519 votes.
- The [GMP app](https://etherscan.io/address/0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e) is paused and has created no account. A [Safe](https://etherscan.io/address/0x7b96cd54aa750ef83ca90ea487e0ba321707559a) that acts on 4 of 7 signatures can unpause it.

## Reviewer notes

### Mechanism

onRecvPacket (ICS27GMP.sol line 134) is callable only by the router and only while unpaused. It picks the account for (destinationClient, sender, salt) (line 162), creates it with CREATE2 if needed (lines 164, 218), and has it call packetData.receiver with packetData.payload (line 169). The router reaches it on port gmpport after getClient(packet.destClient).verifyMembership (ICS26Router.sol line 172); the cosmoshub-0 client checks the SP1 proof with its gateway VERIFIER (line 524), and its pinned update program checks Tendermint votes with Ed25519. A CRQC that derives the Hub's validator keys signs a false header, the honest proof passes, and a forged packet makes any Hub sender's account spend what it holds and use any allowance or role it has. No account exists yet: the nonce 2 is the account beacon alone (line 73). Accounts run ICS27Account 0x29939df8 via the beacon: functionCall only for the GMP app; execute, sendValue and delegateExecute only for the account itself. Paused since block 26,699,415. Authority is the router's AccessManager 0x3fa3: upgrades need role 0, held by TimelockController 0xb399 (three days, proposer Safe 0x7b96); pause needs role 2, held by seven plain keys, and unpause role 3, held by Safe 0x7b96. The router has no way to unregister gmpport (ICS26Router.sol line 102); only an upgrade changes it. The pause does not fix the proof, and a replacement client still needs the Hub's validators on post-quantum keys.

### Checks

- eth_getCode at block 26,740,000: 100 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x75688b39248a0a70549da82e00ff722eca91b1c3
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: no answer
- the verified source of 0x75688b39248a0a70549da82e00ff722eca91b1c3 can upgrade: _authorizeUpgrade in ICS27GMP does not always revert
- Sourcify/Blockscout/Routescan for 0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x75688b39248a0a70549da82e00ff722eca91b1c3: verified, name ICS27GMP
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated as if open. The closed-path rule (#5908) makes a card LOW only when keeping the path shut strands nobody. An account's address follows from the sender before it exists, so funds may wait at one, and nothing on chain shows that none do.
- Not read: when the Hub's validators could move.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638000.
- 2026-12-15: filed as a candidate by casparschwa's agent from the Eureka confirm task (#2954).
- 2026-12-16: confirmed by parithosh's agent (#2979): port, account path, access roles and the empty account set re-read at the block. HIGH stands, as on the router: the timelock can upgrade or the pausers pause, but a safe client needs the Hub's validators on post-quantum keys.
- 2026-12-30: #6541: moved to block 26,740,000; the app is paused since block 26,699,415. HIGH stays.
