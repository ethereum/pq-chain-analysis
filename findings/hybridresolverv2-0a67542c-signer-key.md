---
id: hybridresolverv2-0a67542c-signer-key
format: 2
title: "Hybrid ENS resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  name: "HybridResolverV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and have each name's owner point its ENS record at it."
evidence_level: source
checks:
- id: "route-signer"
  source: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  file: "src/HybridResolverV2.sol"
  line: 167
  has: "address signer = _routeOf(fullName).signer;"
  says: "the trusted key is the signer stored in the route the name resolves through"
  for:
  - evidence-1
  - what
- id: "tryrecover"
  source: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  file: "src/HybridResolverV2.sol"
  line: 171
  has: "(address recovered, ECDSA.RecoverError recoverError,) = ECDSA.tryRecover(digest, signature);"
  says: "the gateway's signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  file: "src/HybridResolverV2.sol"
  line: 172
  has: "if (recoverError != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidGatewayResponse();"
  says: "a recovery error, or any address other than the route's signer, makes the callback revert"
  for:
  - evidence-1
- id: "update"
  source: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  file: "src/HybridResolverV2.sol"
  lines: [96, 100]
  has: "function updateRoute(uint256 id, string calldata url, address signer) external onlyOwner { if (!_exists(routes[id])) revert RouteNotFound(id); _storeRoute(id, url, signer);"
  says: "updateRoute is owner-only and stores a new URL and signer for an existing route"
  for:
  - evidence-2
  - justification
  - action
- id: "store"
  source: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  file: "src/HybridResolverV2.sol"
  lines: [255, 258]
  has: "routes[id] = Route({url: url, signer: signer});"
  says: "_storeRoute overwrites the route's URL and signer; it refuses a zero signer and an empty URL"
  for:
  - evidence-2
- id: "owner"
  call: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  fn: "owner()(address)"
  is: "0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8"
  says: "the owner, which alone can call setRoute and updateRoute"
  for:
  - evidence-2
- id: "offchain"
  source: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  file: "src/HybridResolverV2.sol"
  lines: [148, 151]
  has: "revert OffchainLookup(address(this), urls, callData, this.resolveWithProof.selector, callData);"
  says: "any other name is sent to its route's gateway URL, with resolveWithProof as the callback"
  for:
  - what
- id: "owner-code"
  code: "0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8"
  is: "empty"
  says: "the owner is a plain key account with no code at the block"
  for:
  - notes
  - justification
- id: "route1"
  call: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  fn: "routes(uint256)(string,address)"
  args: [1]
  is: ["https://ccip-gateway.namespace.ninja/offchain-resolver/chain/1/data/{sender}/{data}.json", "0x740bdb3d297f951ad44bef7216ddd2cda339940b"]
  says: "the default route is set, with a gateway URL and signer 0x740bdb3d297f951ad44bef7216ddd2cda339940b"
  for:
  - notes
  - justification
- id: "f-signer-code"
  code: "0x740bdb3d297f951ad44bef7216ddd2cda339940b"
  is: "empty"
  says: "the default route's signer has no code at the block, so it can still sign"
  for:
  - notes
  - justification
- id: "probe"
  call: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  fn: "resolve(bytes,bytes)(bytes)"
  args: ["0x1d656970383135312d7265766965772d70726f62652d30613637353432630365746800", "0x3b3b57de2b51c046ac5dca6e4564132a7c967223a16a3831963f6a0367509d05eff0cf18"]
  reverts_with: "0x556f1830"
  says: "resolving a name nobody owns (eip8151-review-probe-0a67542c.eth) reverts with OffchainLookup, so it is sent to the gateway"
  for:
  - notes
  - justification
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0xbe62861b5d8e475536757ca6a7aecfb879f9f6a2c7806ba45d7471b99a58f498"]
  is: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  says: "the ENS registry names this contract the resolver of thbt.eth"
  for: [evidence-3, action, justification, notes, what]
- id: name-owner
  call: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  fn: ownerOf(uint256)(address)
  args: ["86113517814950498568296384536508878379673240658761071166148494703888009065624"]
  is: "0x6febcd41a044575edfb380076e80f6dd942334bd"
  says: "the owner of thbt.eth, which is held in the ENS name wrapper, is 0x6febcd41"
  for: [evidence-3, action, justification, notes]
- id: name-resolver-2
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x8664f8807f700fdabab3f93215fff65b019961d48c91c300254dc7c660cc3abd"]
  is: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  says: "the ENS registry names this contract the resolver of the name with node 0x8664f880"
  for: [justification, notes]
- id: name-owner-2
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x8664f8807f700fdabab3f93215fff65b019961d48c91c300254dc7c660cc3abd"]
  is: "0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e"
  says: "the owner of the name with node 0x8664f880 in the ENS registry is 0x926a19d7"
  for: [justification, notes]
- id: name-resolver-3
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x2018ec49760523290fb9aac72559b6114de546dd326b10609676034a83f53a72"]
  is: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  says: "the ENS registry names this contract the resolver of the name with node 0x2018ec49"
  for: [justification, notes]
- id: name-owner-3
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x2018ec49760523290fb9aac72559b6114de546dd326b10609676034a83f53a72"]
  is: "0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e"
  says: "the owner of the name with node 0x2018ec49 in the ENS registry is 0x926a19d7"
  for: [justification, notes]
- id: name-resolver-4
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x516ab54a146671a28579c440a64783695f658e687608feac6d96dc70a8ddb02a"]
  is: "0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b"
  says: "the ENS registry names this contract the resolver of shivamsrivastava.eth"
  for: [justification, notes]
- id: name-owner-4
  call: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  fn: ownerOf(uint256)(address)
  args: ["36825877737384297462113087328512785086951195692637286387105908500444739383338"]
  is: "0x65bf22e92df1abd9136bb074359025fa693d53b3"
  says: "the owner of shivamsrivastava.eth, which is held in the ENS name wrapper, is 0x65bf22e9"
  for: [justification, notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-3, action, justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires an ECDSA-recovered signer the contract stores; a codeless signer and the key that replaces it read at the block"
  claims: "90062abf7d29153b34e952b2f228c0c0dfbcbeab42d9d172d52c16c43cd62e34"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; Four names use it, with three owners in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "f5e9dec6ac158f5c778373c731b662495b7c9a6fda133878d08ffe80d8ad7b33"
related:
- hybridresolverv2-0a67542c-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b#code) recovers the gateway's signature with ECDSA and reverts unless it is the signer stored for the name's route.
- [updateRoute](https://etherscan.io/address/0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b#code) lets the [owner](https://etherscan.io/address/0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8) store a new gateway URL and signer for an existing route.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of thbt.eth. Its [owner](https://etherscan.io/address/0x6febcd41a044575edfb380076e80f6dd942334bd), a key-held account, can pick another.

## Reviewer notes

### Mechanism

resolve (HybridResolverV2.sol, lines 144-152) answers a name that has an owner from its own records; for any other name it reverts with OffchainLookup, giving the URL of the name's route and resolveWithProof as the callback. _findRoute (233-243) takes the route picked on the name or its nearest ancestor and falls back to route 1. resolveWithProof (155-173) refuses an expired answer, loads the signer of the route the name resolves through now, recovers the signature with ECDSA.tryRecover and reverts on a recovery error or any other address; no branch asks a signer with code. Routes are written only in _storeRoute (255-258), reached from setRoute and updateRoute, both onlyOwner. resolve and resolveWithProof are views that clients run off chain, so no transaction recovers a signature here. The owner can replace that signer with updateRoute. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. Four names use it at the block, with three owners in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of thbt.eth, a key-held account, 0x6febcd41, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks. The path is live at the block: the default route has a signer without code, a name nobody owns is sent to it, and the owner that edits routes is a key without code.

### Checks

- eth_getCode at block 26,700,000: 19,627 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8
- Sourcify for 0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b: verified, name HybridResolverV2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the default route, its signer and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and the check guards only name lookups).
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
