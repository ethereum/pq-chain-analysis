---
id: contract-de185d79-sp1-proof
format: 2
title: A test NFT bridge mints on SP1 proofs a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: 'A forged proof mints a bridged NFT to the wrong owner; the router can switch only once a new client is built.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xde185d7902340086cc4c37322584e246dc5ee198"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x563153c0ffeb02fd091d3623a3b5b33fc16eb8e22b712b35447cc5738b548941.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Retire the test bridge, or have the router migrate cosmoshub-0 to a client with a post-quantum verifier.'
evidence_level: trace
checks:
- id: selector
  bytecode: '0xde185d7902340086cc4c37322584e246dc5ee198'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: batch-tx
  tx: '0x1c70b53d8b393746a2de64b441eeb75b816e1d2359fd13b48adcd85d59c07bc3'
  ok: true
  says: a batch went through submitBatch, which read the client and called the gateway's verifyProof
  for: [what, evidence-1]
- id: proven-events
  logs: '0xde185d7902340086cc4c37322584e246dc5ee198'
  topic: '0xab4892936b69275a0ac9be42d1b7b9e2fc2ccf2eb3e8553b2921c7310afa29c6'
  from: 26078631
  to: 26078631
  count: 10
  says: that batch recorded ten tokens' recipients (Proven events)
  for: [what, evidence-1]
- id: submit-selector
  bytecode: '0xde185d7902340086cc4c37322584e246dc5ee198'
  has: 76b1905c
  says: the code holds submitBatch(uint64,(uint128,bytes32,bytes32),(bytes32,bytes,bytes))
  for: [what]
- id: claim-selector
  bytecode: '0xde185d7902340086cc4c37322584e246dc5ee198'
  has: '04951891'
  says: and claim(uint32), which mints a proven token
  for: [what]
- id: token-name
  call: '0xde185d7902340086cc4c37322584e246dc5ee198'
  fn: name()(string)
  is: 'ReeceBadTest'
  says: the NFT collection's name
  for: [what, notes]
- id: light-client
  call: '0xde185d7902340086cc4c37322584e246dc5ee198'
  fn: lightClient()(address)
  is: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  says: it uses the SP1ICS07Tendermint client for the Cosmos Hub
  for: [what, evidence-2]
- id: router-in-code
  call: '0xde185d7902340086cc4c37322584e246dc5ee198'
  fn: ROUTER()(address)
  is: '0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7'
  says: it looks its client up through the IBC router
  for: [what, justification, notes]
- id: client-id
  call: '0xde185d7902340086cc4c37322584e246dc5ee198'
  fn: clientId()(string)
  is: 'cosmoshub-0'
  says: under client id cosmoshub-0
  for: [justification, notes]
- id: router-client
  call: '0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7'
  fn: getClient(string)(address)
  args: ['cosmoshub-0']
  is: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  says: the router maps cosmoshub-0 to that client
  for: [what, evidence-2]
- id: client-verifier
  call: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  fn: VERIFIER()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the client's verifier is Succinct's SP1 gateway
  for: [what, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: migrate
  source: '0x17fa3a98d0239a399927c7c3ccde142e08deb7b5'
  file: utils/ICS02ClientUpgradeable.sol
  lines: [142, 148]
  has: 'restricted'
  says: the router's authority can migrate a client to another address
  for: [justification, action]
- id: router-authority
  call: '0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7'
  fn: authority()(address)
  is: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  says: the router's restricted functions are governed by this AccessManager
  for: [justification, notes]
- id: admin-holder
  call: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  data: '0xd1f856ee0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b3999b2d30dd8c9faece5a8a503fae42b8b1b614'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: a timelock holds the AccessManager's admin role, which migrateClient needs
  for: [justification, notes]
- id: timelock-delay
  call: '0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614'
  fn: getMinDelay()(uint256)
  is: 259200
  says: the timelock waits three days before it executes
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25b7d-4c67-75ec-b1c1-ed04ce5b3a90, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all checks ok and the tx trace shows submitBatch verifying an SP1 Groth16/BN254 proof via the router's client before Proven/claim mints; no duplicate filed"
  claims: "8dab9ddd23866c5c02625d4aee9e836d5a0046ab04dbc57235e1fa08ffe833cf"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: the router's timelock (3 days) can migrate cosmoshub-0, but only to a client nobody has built; the gateway owner's freeze is not the bridge's own fix; decompiled test bridge."
  claims: "c80e7ef7cfbb213e8317cf79e0d08ab569a88c699ffc6881fde9ee45a3b16e03"
related: []
---

## What happens

This unverified contract is a test copy of BadBridge: anyone submits a batch of Cosmos Hub escrow entries with an SP1 membership proof, checked by the light client the IBC router names, through Succinct's gateway to Groth16 on BN254. A quantum computer could forge one and mint escrowed NFTs at will.

## Evidence

- [Contract 0xde185d79](https://etherscan.io/address/0xde185d7902340086cc4c37322584e246dc5ee198#code) recorded ten tokens' recipients in a [batch](https://etherscan.io/tx/0x1c70b53d8b393746a2de64b441eeb75b816e1d2359fd13b48adcd85d59c07bc3) after the gateway accepted its SP1 proof.
- Its client, named by the [IBC router](https://etherscan.io/address/0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7#code), verifies through the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route runs Groth16 over BN254.

## Reviewer notes

### Mechanism

The decompiled code and the batch's call tree show BadBridge's flow: submitBatch (0x76b1905c) asks the router for client cosmoshub-0 (getClient), reads its consensus state hash and verifier, calls the gateway's verifyProof, and emits Proven(tokenId, recipient) for each entry; claim (0x04951891) mints a proven token. Its collection is named ReeceBadTest. A forged membership proof against a real consensus root names any recipient for an unproven token. The client's verifier is immutable, but the router's authority can migrate cosmoshub-0 to another client: migrateClient needs the AccessManager's admin role, held by a timelock with a three-day delay. The gateway's owner can also freeze the route. The new client has to be built first: MEDIUM. A freeze by Succinct isn't this app's fix.

### Checks

- eth_getCode at block 26,588,000: 12,680 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xde185d7902340086cc4c37322584e246dc5ee198: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Decompiled with heimdall 0.9.2 from its runtime code at the block; the batch's call tree read with debug_traceTransaction.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: identified as a test copy of BadBridge from its decompiled code, its Proven events and the call tree of transaction 0x1c70b53d (Xatu traces, then an archive node).
- 2026-12-09: rated LOW (step 2): the router's timelock can migrate the client it reads, and the gateway's owner can freeze the route.
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).
