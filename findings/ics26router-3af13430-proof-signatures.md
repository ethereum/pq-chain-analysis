---
id: ics26router-3af13430-proof-signatures
format: 2
title: Eureka router trusts Cosmos Hub votes a quantum computer could forge
status: confirmed
severity: HIGH
justification: Forged Ed25519 votes pass the cosmoshub-0 proof; the router releases escrow, and only the Hub's validators can fix it.
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  name: "ICS26Router"
  project: cosmos
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7#code
  proxy_of: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"
value:
  usd: 411786
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Plan how cosmoshub-0 stops trusting Ed25519 votes, and migrate the client when the Hub's validators move to post-quantum keys.
evidence_level: source
checks:
- id: recv-verify
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS26Router.sol
  line: 172
  has: "getClient(msg_.packet.destClient).verifyMembership(membershipMsg);"
  says: recvPacket asks the destination light client to verify the packet membership proof
  for: [what, evidence-1]
- id: recv-app
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS26Router.sol
  line: 184
  has: ".onRecvPacket("
  says: after verification the router calls the destination app's onRecvPacket
  for: [what, evidence-1, justification]
- id: recv-restricted
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS26Router.sol
  line: 144
  has: "function recvPacket(IICS26RouterMsgs.MsgRecvPacket calldata msg_) external nonReentrant restricted {"
  says: recvPacket is a restricted function under the AccessManager
  for: [notes]
- id: recv-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7", "0x5ebd10ca"]
  is: 1
  says: recvPacket is restricted to the relayer role
  for: [notes]
- id: router-client
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: getClient(string)(address)
  args: ["cosmoshub-0"]
  is: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  says: the router maps cosmoshub-0 to this light client
  for: [what, evidence-2, notes]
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
- id: router-authority
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: authority()(address)
  is: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  says: the router's restricted functions are governed by this AccessManager
  for: [justification, notes]
- id: admin-holder
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [0, "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"]
  is: [true, 0]
  says: the timelock holds the AccessManager admin role with no delay
  for: [admin, justification, notes]
- id: migrate-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7", "0xcce0b265"]
  is: 0
  says: migrateClient needs the AccessManager admin role
  for: [justification, action, notes]
- id: router-upgrade
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS26Router.sol
  line: 320
  has: "function _authorizeUpgrade(address) internal override restricted { }"
  says: upgrading the router needs the AccessManager admin role
  for: [admin, justification, action, notes]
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
  for: [justification, notes]
- id: safe-owners
  call: "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"
  fn: getOwners()(address[])
  is: ["0xbd470c663637595d0d270148d37fc18f2a466b88", "0x9d91034cf296a02ed54c18a1a2ab9520e5fc135d", "0xcb5d44d2324d36fffef0e594d8893c4fee908d4d", "0x64acc525dc35ebca8345fdf6e2a70d012a17740a", "0x00a8b36491dcc59f1998fa368842709abdd24ed7", "0xc0d49e392d0b54ab48498f66dcdae9965ee3862f", "0x34fa6325ad0db4d203299484049faeee0cd04bee"]
  says: the proposer Safe has 7 owner accounts
  for: [notes]
- id: id-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7", "0x1ec43e23"]
  is: 6
  says: custom-id addClient needs the ID_CUSTOMIZER_ROLE
  for: [notes]
- id: id-holder
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [6, "0x4b46ea82d80825ca5640301f47c035942e6d9a46"]
  is: [true, 0]
  says: the 0x4b46 Safe holds the ID_CUSTOMIZER_ROLE
  for: [notes]
- id: id-threshold
  call: "0x4b46ea82d80825ca5640301f47c035942e6d9a46"
  fn: getThreshold()(uint256)
  is: 2
  says: the customizer Safe needs 2 signatures
  for: [notes]
- id: id-owners
  call: "0x4b46ea82d80825ca5640301f47c035942e6d9a46"
  fn: getOwners()(address[])
  is: ["0xb71a8ed90d748d901c41f911cd2f35aed6a2cb3a", "0x5a3c7774a679940870be7269ea438360b4118f35", "0xc3b3c406ce7516372e6f41b9381d039d3847f3ca", "0x74b670fc5e514a7b69a896a62f7d0501e0199743", "0x115cbae18554f69c63c60d0a9ee220377f364314", "0x7b5cc5b706fc4cbe2ddd2c5d18ece12a3e45878a", "0x05a4de1895d71ff7a3498bd5753fdff8e681bdd8", "0x75d608e82c34b79f4061591f7462abb03927bc86", "0xf550b712f13b3f1d7075091d2e048753599cbab2", "0x5622612bf6b4aaadd58ee7c4680c3207caa6b442"]
  says: the customizer Safe has 10 owner accounts
  for: [notes]
- id: add-client-open
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: addClient((string,bytes[]),address)(string)
  args: [["08-wasm-x", ["0x696263", "0x"]], "0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000dEaD"
  is: client-5
  says: any caller can add the next auto-numbered client id
  for: [what, notes]
- id: source-type
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS02ClientUpgradeable.sol
  lines: [111, 124]
  has: "$.clients[clientId] = ILightClient(client);"
  says: addClient stores any address as a light client with no kind check
  for: [notes]
- id: migrate-store
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS02ClientUpgradeable.sol
  lines: [142, 156]
  has: "$.clients[clientId] = ILightClient(client);"
  says: migrateClient replaces a client id with any address, restricted
  for: [notes]
- id: getclient
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS02ClientUpgradeable.sol
  lines: [70, 75]
  has: "function getClient(string calldata clientId) public view returns (ILightClient)"
  says: getClient returns the stored address with no client kind check
  for: [notes]
- id: no-pause
  selector: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  fn: "pause()"
  absent: true
  says: the router implementation has no pause function
  for: [notes]
- id: submit-misbehaviour
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS02ClientUpgradeable.sol
  line: 160
  has: "function submitMisbehaviour(string calldata clientId, bytes calldata misbehaviourMsg) external {"
  says: anyone can submit a misbehaviour proof to the client
  for: [notes]
- id: client-misbehaviour
  source: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  file: SP1ICS07Tendermint.sol
  line: 221
  has: "clientState.isFrozen = true;"
  says: a valid misbehaviour proof freezes the client
  for: [notes]
- id: proof-submitter
  call: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xbd893629a699470e4ec82a5715bb4981fdaacc5d0a728bf5f55b801d8f4ef10b", "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"]
  is: true
  says: the router holds the client's proof submitter role
  for: [notes]
- id: gateway-freeze
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: SP1VerifierGateway.sol
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: the gateway owner can freeze the proof route
  for: [notes]
- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: owner()(address)
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway owner is the 0xcafe Safe
  for: [notes]
- id: gateway-threshold
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  fn: getThreshold()(uint256)
  is: 2
  says: the gateway owner Safe needs 2 signatures
  for: [notes]
- id: gateway-route
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: routes(bytes4)(address,bool)
  args: ["0x4388a21c"]
  is: ["0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2", false]
  says: the gateway routes v6.1 proofs to the Groth16 verifier, unfrozen
  for: [notes]
- id: project-source
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: IICS02ClientMsgs.sol
  line: 10
  has: "https://github.com/cosmos/ibc/blob/"
  says: the verified source names the team's cosmos GitHub org
  for: [project]
- id: escrow-per-client
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 326
  has: "IEscrow escrow = _getOrCreateEscrow(msg_.destinationClient);"
  says: the transfer app pays from the escrow of the packet's destination client
  for: [notes]
- id: transfer-pause
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 113
  has: "function pause() external restricted {"
  says: the transfer app has a pause restricted by the AccessManager
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: recvPacket verifies with getClient(destClient) (ICS26Router.sol:172), cosmoshub-0 maps to 0x4bb8 whose SP1 program checks Ed25519 votes; all 40 checks re-read ok"
  claims: "becd01a26e3f5d912455fc2e0064c903d3c987bbb03e5e2c8bb4a587ca86d043"
related: []
---

## What happens

The Eureka IBC router accepts an incoming packet when the cosmoshub-0 light client verifies its membership proof. That proof rests on Cosmos Hub validator votes checked inside an SP1 proof; a quantum computer that forges them passes a false header and releases the route's escrowed tokens.

## Evidence

- [recvPacket](https://etherscan.io/address/0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7#code) has the cosmoshub-0 client verify the packet's membership proof, then calls the transfer app.
- The [cosmoshub-0 client](https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code) verifies an SP1 proof of the pinned update program, which checks the Hub validators' Ed25519 votes.
- The route's [escrow](https://etherscan.io/address/0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89) held $411,786 at block 26,638,000.

## Reviewer notes

### Mechanism

recvPacket (ICS26Router.sol line 144, restricted to the relayer role) builds the membership message for packet.destClient and calls getClient(destClient).verifyMembership (line 172). The cosmoshub-0 client (0x4bb8…) checks the SP1 proof with its immutable gateway VERIFIER (line 524); its pinned update program checks Tendermint validator votes with Ed25519 (tendermint-rs 0.40.4). A CRQC that derives the Hub's validator keys signs a header carrying an app hash of its choosing; the honest proof passes, the client stores the false consensus state, and a membership proof lets the router call the transfer app (line 184), whose cosmoshub-0 escrow pays out. The router's authority is AccessManager 0x3fa3…: migrateClient and upgradeToAndCall need ADMIN_ROLE (role 0), held by TimelockController 0xb399… (min delay 259,200 s, three days) whose proposer is Safe 0x7b96… (4 of 7). Custom-id addClient needs ID_CUSTOMIZER_ROLE (role 6), held by Safe 0x4b46… (2 of 10). The deployed addClient(counterpartyInfo,client) has no restricted modifier: a call from any address returns the next auto-numbered client id (client-5). addClient and migrateClient store any address as ILightClient with no kind check, so the router can route to a client of another kind. The router has no pause function; a client freezes only on a valid misbehaviour proof (anyone may submit it through submitMisbehaviour), and the gateway owner Safe 0xcafe… (threshold 2) can freeze route 0x4388a21c. The transfer app pays from the escrow of the packet's destination client (ICS20Transfer.sol line 326), so a client added by any caller gets its own empty escrow and cannot pay out the cosmoshub-0 escrow. The transfer app's own pause (line 113) stops payouts without fixing the proof. A replacement client still needs the Hub's validators on post-quantum keys.

### Checks

- Header facts: this proxy at block 26,638,000; implementation 0x17fa3a98…; upgradeable through the AccessManager admin; the tool reads admin empty, and the timelock holds the admin role.
- Read: verified sources of the router implementation, the cosmoshub-0 client and the SP1 gateway; the update program and tendermint-rs at the pinned commits.
- Ruled out: an admin pause on the router (no pause selector), an admin freeze on the client (only a valid misbehaviour proof freezes it), and a packet through another client releasing the cosmoshub-0 escrow (escrows are per destination client).
- Not read here: when the Hub's validators could move to post-quantum keys.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638000.
- 2026-12-15: filed as a candidate by skylenet's agent, from the IBC Eureka discover pass (#2937).
- 2026-12-15: confirmed by casparschwa's agent (#2954). HIGH stands: the timelock can migrate the client, but a safe client needs the Hub's validators on post-quantum keys; the cosmoshub-0 client was not frozen at the block.
