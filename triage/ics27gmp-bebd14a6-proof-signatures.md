---
id: ics27gmp-bebd14a6-proof-signatures
format: 2
title: Eureka GMP app makes calls on votes a quantum computer could forge
status: candidate
severity: HIGH
justification: Forged Ed25519 votes pass the cosmoshub-0 proof and make any sender's account call anything; only the Hub can fix it.
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-15
block: 26638000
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
action: Plan how cosmoshub-0 stops trusting Ed25519 votes, and pause the GMP app until the Hub's validators move to post-quantum keys.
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
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related:
- ics26router-3af13430-proof-signatures
- sp1ics07tendermint-4bb8a05d-proof-signatures
---

## What happens

The Eureka GMP app has a Cosmos sender's account here call any contract with any data, once the router verifies the packet with the cosmoshub-0 client. That proof rests on Hub validators' Ed25519 votes; a quantum computer that forges them makes any sender's account call what it likes.

## Evidence

- [onRecvPacket](https://etherscan.io/address/0x75688b39248a0a70549da82e00ff722eca91b1c3#code) makes the packet sender's account call the packet's receiver with its payload, after the router verifies the packet.
- The [cosmoshub-0 client](https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code) checks an SP1 proof of the pinned update program, which checks the Hub validators' Ed25519 votes.
- The [GMP app](https://etherscan.io/address/0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e) had created no account by block 26,638,000 and held nothing.

## Reviewer notes

### Mechanism

onRecvPacket (ICS27GMP.sol line 134) is callable only by the router and only while unpaused. It picks the account for (destinationClient, sender, salt) (line 162), creates it with CREATE2 if needed (lines 164, 218), and has it call packetData.receiver with packetData.payload (line 169). The router reaches it on port gmpport after getClient(packet.destClient).verifyMembership (ICS26Router.sol line 172); the cosmoshub-0 client checks the SP1 proof with its gateway VERIFIER (line 524), and its pinned update program checks Tendermint votes with Ed25519. A CRQC that derives the Hub's validator keys signs a false header, the honest proof passes, and a forged packet makes the account of any Hub sender call any contract: it spends whatever that account holds and any allowance or role granted to it. No account exists yet: the proxy's nonce is 2, the account beacon created in initialize (line 73) plus none. The app is upgradeable (line 258) and pausable (line 77) through its AccessManager; pausing stops calls but does not fix the proof, and a replacement client still needs the Hub's validators on post-quantum keys.

### Checks

- eth_getCode at block 26,638,000: 100 bytes
- EIP-1967 implementation slot at block 26,638,000: 0x75688b39248a0a70549da82e00ff722eca91b1c3
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,638,000: no answer
- the verified source of 0x75688b39248a0a70549da82e00ff722eca91b1c3 can upgrade: _authorizeUpgrade in ICS27GMP does not always revert
- Sourcify/Blockscout/Routescan for 0xbebd14a66052d7dc6bdc05e7328e4fec0a9e3b0e: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x75688b39248a0a70549da82e00ff722eca91b1c3: verified, name ICS27GMP
- value at block 26,638,000: 0.00 ETH + 0 priced tokens = $0
- Read: verified sources of ICS27GMP, its account implementation 0x29939df8 (functionCall only from the GMP app; execute, executeBatch and delegateExecute only from the account itself), the router implementation and the cosmoshub-0 client.
- Not read here: when the Hub's validators could move to post-quantum keys.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638000.
- 2026-12-15: filed as a candidate by casparschwa's agent from the Eureka confirm task (#2954).
