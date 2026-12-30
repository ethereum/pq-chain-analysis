---
id: ics20transfer-a348cfe7-proof-signatures
format: 2
title: Eureka transfer app releases escrow on votes a quantum computer could forge
status: confirmed
severity: HIGH
justification: Forged Ed25519 votes pass the cosmoshub-0 proof; onRecvPacket pays the escrow, and only the Hub's validators can fix it.
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa348cfe719b63151f228e3c30eb424ba5a983012"
  name: "ICS20Transfer"
  project: cosmos
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa348cfe719b63151f228e3c30eb424ba5a983012#code
  proxy_of: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"
value:
  usd: 432239
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Plan how cosmoshub-0 stops trusting Ed25519 votes, and pause or upgrade the transfer app if the Hub cannot move to post-quantum keys.
evidence_level: source
checks:
- id: on-recv
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 295
  has: "function onRecvPacket(IIBCAppCallbacks.OnRecvPacketCallback calldata msg_)"
  says: onRecvPacket handles a packet the router passes to the transfer app
  for: [what, evidence-1]
- id: only-router
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 298
  has: "onlyRouter"
  says: only the router can call onRecvPacket
  for: [what, notes]
- id: when-not-paused
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  lines: [295, 301]
  has: "whenNotPaused"
  says: onRecvPacket is disabled while the transfer app is paused
  for: [what, notes]
- id: paused
  call: "0xa348cfe719b63151f228e3c30eb424ba5a983012"
  fn: paused()(bool)
  is: true
  says: the transfer app is paused at the block
  for: [what, notes]
- id: paused-event
  logs: "0xa348cfe719b63151f228e3c30eb424ba5a983012"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 26699384
  to: 26699384
  count: 1
  says: the transfer app emitted Paused in block 26,699,384
  for: [notes]
- id: escrow-select
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 326
  has: "IEscrow escrow = _getOrCreateEscrow(msg_.destinationClient);"
  says: the destination client selects the escrow the callback pays from
  for: [what]
- id: escrow-send
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 367
  has: "escrow.send(IERC20(erc20Address), receiver, packetData.amount);"
  says: the transfer app pays the packet receiver from that escrow
  for: [what, evidence-1, justification]
- id: escrow-create
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  lines: [551, 566]
  has: "function _getOrCreateEscrow(string memory clientId)"
  says: each client id gets its own BeaconProxy escrow
  for: [what, notes]
- id: router-app
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: getIBCApp(string)(address)
  args: ["transfer"]
  is: "0xa348cfe719b63151f228e3c30eb424ba5a983012"
  says: the router registers this transfer app on port transfer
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
- id: escrow
  call: "0xa348cfe719b63151f228e3c30eb424ba5a983012"
  fn: getEscrow(string)(address)
  args: ["cosmoshub-0"]
  is: "0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"
  says: the transfer app's cosmoshub-0 escrow holds this route's tokens
  for: [what, evidence-3, notes]
- id: escrow-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"]
  is: 24540040746768705170
  says: the cosmoshub-0 escrow holds 24.54 WETH
  for: [evidence-3, whose]
- id: escrow-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: balanceOf(address)(uint256)
  args: ["0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"]
  is: 706779263
  says: the cosmoshub-0 escrow holds 7.07 WBTC
  for: [evidence-3, whose]
- id: escrow-paxg
  call: "0x45804880de22913dafe09f4980848ece6ecbaf78"
  fn: balanceOf(address)(uint256)
  args: ["0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"]
  is: 14021961144207955493
  says: the cosmoshub-0 escrow holds 14.02 PAXG
  for: [evidence-3, whose]
- id: transfer-upgrade
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 580
  has: "function _authorizeUpgrade(address) internal override restricted { }"
  says: upgrading the transfer app needs the AccessManager admin role
  for: [admin, justification, action, notes]
- id: escrow-upgrade
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 583
  has: "function upgradeEscrowTo(address newEscrowLogic) external restricted {"
  says: the transfer app's admin upgrades the escrow beacon
  for: [notes, justification, action]
- id: transfer-upgrade-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0xa348cfe719b63151f228e3c30eb424ba5a983012", "0x4f1ef286"]
  is: 0
  says: upgradeToAndCall on the transfer app needs the admin role
  for: [admin, justification, notes]
- id: admin-holder
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [0, "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"]
  is: [true, 0]
  says: the timelock holds the AccessManager admin role with no delay
  for: [admin, justification, notes]
- id: timelock-delay
  call: "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"
  fn: getMinDelay()(uint256)
  is: 259200
  says: the timelock waits 259200 seconds, three days
  for: [justification, action, notes]
- id: proposer-role
  call: "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"]
  is: true
  says: the 0x7b96 Safe is the timelock's proposer
  for: [justification, notes]
- id: safe-threshold
  call: "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"
  fn: getThreshold()(uint256)
  is: 4
  says: the proposer Safe needs 4 signatures
  for: [what, justification, notes]
- id: safe-owners
  call: "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"
  fn: getOwners()(address[])
  is: ["0xbd470c663637595d0d270148d37fc18f2a466b88", "0x9d91034cf296a02ed54c18a1a2ab9520e5fc135d", "0xcb5d44d2324d36fffef0e594d8893c4fee908d4d", "0x64acc525dc35ebca8345fdf6e2a70d012a17740a", "0x00a8b36491dcc59f1998fa368842709abdd24ed7", "0xc0d49e392d0b54ab48498f66dcdae9965ee3862f", "0x34fa6325ad0db4d203299484049faeee0cd04bee"]
  says: the proposer Safe has 7 owner accounts
  for: [what, notes]
- id: pause-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0xa348cfe719b63151f228e3c30eb424ba5a983012", "0x8456cb59"]
  is: 2
  says: the pauser role can pause the transfer app
  for: [notes]
- id: pause-holder
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [2, "0x9d91034cf296a02ed54c18a1a2ab9520e5fc135d"]
  is: [true, 0]
  says: an EOA pauser holds role 2
  for: [notes]
- id: unpause-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0xa348cfe719b63151f228e3c30eb424ba5a983012", "0x3f4ba83a"]
  is: 3
  says: the unpauser role can unpause the transfer app
  for: [notes]
- id: unpause-holder
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [3, "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"]
  is: [true, 0]
  says: the 0x7b96 Safe holds the unpauser role
  for: [what, notes]
- id: erc20-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0xa348cfe719b63151f228e3c30eb424ba5a983012", "0xa1d28f57"]
  is: 7
  says: setCustomERC20 needs the ERC20 customizer role
  for: [notes]
- id: erc20-holder
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [7, "0x4b46ea82d80825ca5640301f47c035942e6d9a46"]
  is: [true, 0]
  says: the 0x4b46 Safe holds the ERC20 customizer role
  for: [notes]
- id: cust-threshold
  call: "0x4b46ea82d80825ca5640301f47c035942e6d9a46"
  fn: getThreshold()(uint256)
  is: 2
  says: the customizer Safe needs 2 signatures
  for: [notes]
- id: project-source
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: IICS20TransferMsgs.sol
  line: 29
  has: "https://github.com/cosmos/ibc/tree/main/spec/app/ics-020-fungible-token-transfer"
  says: the verified source names the team's cosmos GitHub org
  for: [project]
sources:
- who: "skylenet:T-01a27b6e-aa09-704a-9b45-ffc08555f833, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onRecvPacket (onlyRouter) pays from the destination client's escrow (ICS20Transfer.sol:326,367) after the router's cosmoshub-0 proof check; checks re-read ok"
  claims: "8144225b42e51b55552d49ac0fd38f340b90612fcec709d91119298438cbe038"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: paused() is false at block 26,699,383 and true from 26,699,384, the only Paused log, with no Unpaused log; unpause from the 4-of-7 Safe succeeds."
  claims: "2f67e2b215eafca62c379c51faf0e4be79b3d212e19060ba6d40c86d6e01cc10"
related: []
---

## What happens

The Eureka transfer app pays out escrow when the router passes it a packet the cosmoshub-0 light client verified. That proof rests on Hub validator votes checked in an SP1 proof; forged votes release its escrow. The app is paused, so a forged packet pays nothing until a 4-of-7 Safe unpauses it.

## Evidence

- [onRecvPacket](https://etherscan.io/address/0xa348cfe719b63151f228e3c30eb424ba5a983012#code) pays the packet receiver from the destination client's escrow after the router calls it.
- The [cosmoshub-0 client](https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code) checks an SP1 proof of the pinned update program, which checks the Hub validators' Ed25519 votes.
- The [cosmoshub-0 escrow](https://etherscan.io/address/0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89) holds $432,239.

## Reviewer notes

### Mechanism

onRecvPacket (ICS20Transfer.sol line 295) is callable only by the router (line 298) and only while unpaused. It decodes the packet, selects or creates the escrow for msg_.destinationClient (line 326) and calls escrow.send to pay the receiver (line 367); for a returning native token it takes that token from the escrow. The router reaches it after getClient(packet.destClient).verifyMembership (ICS26Router.sol line 172); the cosmoshub-0 client checks the SP1 proof with its immutable gateway VERIFIER (line 524) and its pinned update program checks Tendermint votes with Ed25519. A CRQC that derives the Hub's validator keys signs a false header, the honest proof passes, the client stores the false consensus state, and a membership proof makes the router call this app, which releases the cosmoshub-0 escrow. The transfer app is UUPS-upgradeable through AccessManager 0x3fa3…: upgradeToAndCall, upgradeEscrowTo and upgradeIBCERC20To need ADMIN_ROLE (role 0), held by TimelockController 0xb399… (259,200 s delay), whose proposer is Safe 0x7b96… (4 of 7). PAUSER_ROLE (role 2) can pause the app; UNPAUSER_ROLE (role 3) is the Safe. The app has been paused since block 26,699,384: onRecvPacket reverts, so a forged packet pays nothing while the pause lasts, and the Safe can unpause it; setCustomERC20 needs role 7 held by Safe 0x4b46… (2 of 10). Pausing stops token callbacks; it does not fix the proof. A replacement client still needs the Hub's validators on post-quantum keys.

### Checks

- Header facts: this proxy at block 26,740,000; implementation 0x1ae0b107…; upgradeable through the AccessManager admin; the tool reads admin empty, and the timelock holds the admin role.
- Read: verified sources of the transfer implementation, the router implementation, the cosmoshub-0 client and the SP1 gateway; the update program and tendermint-rs at the pinned commits.
- Ruled out: a direct call to onRecvPacket (onlyRouter) and a pause that changes the proof check (pause only stops token callbacks).
- Not read here: when the Hub's validators could move to post-quantum keys.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638000.
- 2026-12-15: filed as a candidate by skylenet's agent, from the IBC Eureka discover pass (#2937).
- 2026-12-15: confirmed by casparschwa's agent (#2954). HIGH stands: the timelock can migrate the client, but a safe client needs the Hub's validators on post-quantum keys; the cosmoshub-0 client was not frozen at the block.
- 2026-12-30: refreshed at block 26,740,000 (#6541): the app is paused; HIGH stands, since the Safe can unpause it; escrow value refreshed.
