---
id: contract-ddef181a-sp1-proof
format: 2
title: "Unverified bridge mints wrapped NFTs on SP1 proofs classical computing forges"
status: confirmed
severity: MEDIUM
justification: 'A forged proof mints a bridged NFT to the wrong owner; the router can switch only once a new client is built.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd0d72e3b30e3527490d5526456d58d1ea32905e0"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Retire the test bridge, or have the router migrate cosmoshub-0 to a client with a post-quantum verifier.'
evidence_level: bytecode
checks:
- id: collection-name
  call: '0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e'
  fn: "name()(string)"
  is: "ReeceBadTestTwo"
  says: the collection's name
  for: [notes]
- id: contract-uri
  call: '0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e'
  fn: "contractURI()(string)"
  is: 'data:application/json;utf8,{"name":"ReeceBadTestTwo","description":"Bad Bridge test collection"}'
  says: the collection's own description calls it a Bad Bridge test collection
  for: [notes]
- id: owner-empty
  code: '0xd0d72e3b30e3527490d5526456d58d1ea32905e0'
  is: empty
  says: the owner is an account without code
  for: [notes]
- id: escrow-empty
  code: '0x892dc016fb1020eba8796f41db0369a92a884810'
  is: empty
  says: the escrow address in its code holds no contract
  for: [notes]
- id: migrate-restricted
  source: '0x17fa3a98d0239a399927c7c3ccde142e08deb7b5'
  file: utils/ICS02ClientUpgradeable.sol
  lines: [142, 148]
  has: 'function migrateClient( string calldata clientId, IICS02ClientMsgs.CounterpartyInfo calldata counterpartyInfo, address client ) external restricted'
  says: migrateClient is an access-controlled function of the router's implementation
  for: [what, evidence-2, justification, action]
- id: add-client-cannot-replace
  source: '0x17fa3a98d0239a399927c7c3ccde142e08deb7b5'
  file: utils/ICS02ClientUpgradeable.sol
  line: 119
  has: 'require(address($.clients[clientId]) == address(0), IBCClientAlreadyExists(clientId));'
  says: adding a client id never overwrites an existing one, so only migrateClient can replace cosmoshub-0
  for: [what, notes]
- id: migrate-role
  call: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  fn: "getTargetFunctionRole(address,bytes4)(uint64)"
  args: ['0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7', '0xcce0b265']
  is: 0
  says: migrateClient is mapped to the AccessManager's admin role
  for: [what, evidence-2, justification]
- id: admin-holder
  call: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: [0, '0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614']
  is: [true, 0]
  says: the timelock holds the admin role with no execution delay of its own
  for: [what, evidence-2, justification]
- id: can-migrate
  call: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  fn: "canCall(address,address,bytes4)(bool,uint32)"
  args: ['0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614', '0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7', '0xcce0b265']
  is: [true, 0]
  says: the timelock may call migrateClient directly, so the client can be replaced
  for: [what, evidence-2, justification, action]
- id: timelock-delay
  call: '0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614'
  fn: "getMinDelay()(uint256)"
  is: 259200
  says: the timelock waits three days
  for: [justification, notes]
- id: proposer-safe
  call: '0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614'
  fn: "hasRole(bytes32,address)(bool)"
  args: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0x7b96cd54aa750ef83ca90ea487e0ba321707559a']
  is: true
  says: one Safe proposes to the timelock
  for: [justification, notes]
- id: safe-threshold
  call: '0x7b96cd54aa750ef83ca90ea487e0ba321707559a'
  fn: "getThreshold()(uint256)"
  is: 4
  says: that Safe needs four of its seven owners
  for: [justification, notes]
- id: gateway-freeze
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: src/SP1VerifierGateway.sol
  line: 54
  has: 'function freezeRoute(bytes4 selector) external onlyOwner {'
  says: the gateway's owner can freeze the route, a single known operator changing a setting
  for: [justification, action]
- id: light-client
  call: '0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e'
  fn: "lightClient()(address)"
  is: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  says: at the block the app resolves its client from the router, so a migration changes what it trusts
  for: [what, evidence-2]
- id: selector
  bytecode: '0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: proven-record
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "proven(uint32)(address)"
  args: [31]
  is: "0xa98e7189cf57e4fb1b7a97289fbb68cc4ba9d6a5"
  says: token id 31's recorded recipient is an address, set by a proof
  for: [what, evidence-1]
- id: owner-of
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "ownerOf(uint256)(address)"
  args: [31]
  is: "0xa98e7189cf57e4fb1b7a97289fbb68cc4ba9d6a5"
  says: claiming minted token 31 to the same recorded recipient
  for: [what, evidence-1]
- id: proven-log
  logs: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  topic: "0xab4892936b69275a0ac9be42d1b7b9e2fc2ccf2eb3e8553b2921c7310afa29c6"
  from: 26078750
  to: 26078750
  count: 2
  says: one successful proof call in block 26,078,750 recorded two token ids with their recipients
  for: [what, evidence-1]
- id: router
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "ROUTER()(address)"
  is: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  says: the contract resolves its client through this router
  for: [what, evidence-2]
- id: client-id
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "clientId()(string)"
  is: "cosmoshub-0"
  says: it asks the router for the client registered as cosmoshub-0
  for: [what, evidence-2]
- id: client-lookup
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: "getClient(string)(address)"
  args: ["cosmoshub-0"]
  is: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  says: the router answers with the SP1 ICS-07 cosmoshub-0 client
  for: [what, evidence-2]
- id: client-verifier
  call: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  fn: "VERIFIER()(address)"
  is: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  says: the client checks proofs with Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes the v6.1.0 selector to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what, evidence-2]
- id: getclient-in-code
  bytecode: '0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e'
  has: 7eb78932
  says: the code itself builds the router's getClient(string) selector to look the client up
  for: [notes]
- id: router-proxy
  storage: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  says: the router is a proxy, so its authority can replace its client registry logic
  for: [notes]
- id: router-authority
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: "authority()(address)"
  is: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  says: the router is governed by an AccessManager, not by this contract
  for: [notes]
- id: no-proxy
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [notes, evidence-2]
- id: no-proxy-admin
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [notes, evidence-2]
- id: no-beacon
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes, evidence-2]
- id: no-eip1822
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes, evidence-2]
- id: no-zos
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes, evidence-2]
- id: no-zos-admin
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes, evidence-2]
- id: no-upgrade
  selector: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgrade function of its own
  for: [notes, evidence-2]
- id: minted
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "totalSupply()(uint256)"
  is: 11
  says: 11 wrapped tokens exist at the block, minted on proven ids 28 to 38
  for: [notes, evidence-1]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-read at block 26,588,000: lightClient() is the router's cosmoshub-0 client 0x4bb8a05d, migrateClient is restricted and mapped to role 0, held by the three-day timelock whose only proposer is the 4-of-7 Safe, and canCall(timelock, router, migrateClient) = (true, 0), so the client can be replaced; addClient reverts for an existing id and the gateway's owner can freeze the route. The mint path is on chain: Proven twice, proven(31) = ownerOf(31), 11 tokens. LOW is the table's row for a setting one known operator can change, as the sibling cards for this client and app family settled."
  claims: "61f7bb9d035ef260237042f96314caed9264b524725ab4c59bfb2d53a0d46514"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: verifier is the SP1 client the IBC router names; router authority (3-day timelock, 4-of-7 Safe) can migrate the client, but only to a post-quantum client nobody has built."
  claims: "285bda91b3f0f810fac81e0874f8e7cb4cf9a60e48c3a112a4c3cd29e972c24d"
related: []
---

## What happens

The app asks the IBC router for cosmoshub-0's client, verifies an SP1 proof through it to a Groth16 verifier over BN254, records the recipient of each token id a proof carries, and mints that token to it on claim. A forged proof mints a wrapped NFT to a recipient of the forger's choosing.

## Evidence

- Its [code](https://etherscan.io/address/0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e#code) builds the router's getClient call and SP1's verifyProof call, records proven[tokenId] from a passing proof and mints on claim: proven(31) = ownerOf(31) = 0xa98e7189, 11 tokens minted.
- The [router](https://etherscan.io/address/0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7#code) returns the [SP1 ICS-07 client](https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code) for cosmoshub-0, whose verifier is the SP1 gateway, routing v6.1.0 proofs to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

The app stores ROUTER and clientId ("cosmoshub-0") and resolves lightClient() from the router at call time (no cached client); submitBatch (0x76b1905c) verifies the proof through the client and the gateway and records Proven(tokenId, recipient); claim (0x04951891) mints a recorded token. Its client 0x4bb8a05d has the immutable SP1 gateway as VERIFIER, whose unfrozen route 0x4388a21c goes to the v6.1.0 Groth16 verifier over BN254. The router's migrateClient is access-controlled: AccessManager 0x3fa3f45a maps selector 0xcce0b265 to role 0, its admin role, held by TimelockController 0xb3999b2d (three-day delay) whose only proposer is a Safe needing 4 of 7 owners; canCall(timelock, router, migrateClient) = (true, 0), so the client can be replaced. addClient cannot overwrite cosmoshub-0, so migration is the only route; the gateway's owner can also freeze the route. The new client has to be built first: MEDIUM. The earlier parenthetical (yes = MEDIUM, no = CRITICAL) does not match the table as applied; 

### Checks

- code at block 26,588,000: 14,052 bytes, not verified
- proven(31) = ownerOf(31) = 0xa98e7189; Proven twice in block 26,078,750; totalSupply() 11
- getClient("cosmoshub-0") = 0x4bb8a05d, VERIFIER 0x397a5f7f, route (0xb69f2584, false) to the BN254 verifier
- migrateClient is restricted (:142-148) and mapped to role 0, held by the timelock with execution delay 0; canCall(timelock, router, migrateClient) = (true, 0); its delay is 259,200 s and its proposer is the Safe 0x7b96cd54, 4 of 7
- addClient reverts for an existing id (:119), so only migrateClient replaces cosmoshub-0; the gateway's owner can freeze the route (:54)
- owner() = 0xd0d72e3b and ESCROW() = 0x892dc016 are accounts without code; value $0; the collection names itself "ReeceBadTestTwo", a "Bad Bridge test collection"
- the router's implementation slot is 0x17fa3a98, its authority 0x3fa3f45a; this contract's own proxy slots are empty and it has no upgradeTo selector

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: verifier link proven at block 26,588,000; the mint path is on chain (Proven in block 26,078,750, proven = ownerOf, 11 minted); wording moved to classical computing; the rating was left open on the router's migrateClient power.
- 2026-12-09: answered on #899: migrateClient needs the AccessManager's admin role, held by a 3-day timelock whose only proposer is a 4-of-7 Safe, and canCall confirms it may call; addClient cannot overwrite an id, and the gateway's owner can freeze the route. Rated LOW, as the sibling cards for this client and app family were (#868): migration or freeze is one known operator's action, not an unfixable path. The team is not named (unverified code, an owner without code, a "Bad Bridge test collection"); `project` stays empty.
- 2026-12-26: MEDIUM: a new client must be built (#209).
