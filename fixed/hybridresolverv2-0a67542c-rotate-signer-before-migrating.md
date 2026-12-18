---
id: hybridresolverv2-0a67542c-rotate-signer-before-migrating
format: 2
title: ENS resolver refuses its gateway's answers once the signer has real code
status: candidate
severity: INFORMATIONAL
justification: 'Live: the default route''s signer has no code yet, and the owner can replace it before it moves
  to real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  name: HybridResolverV2
  code: verified
  code_url: https://etherscan.io/address/0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace a route's signer with updateRoute before the gateway that holds it moves that account to real code.
evidence_level: source
checks:
- id: names
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/interfaces/IHybridResolverV2.sol
  lines:
  - 8
  - 9
  has: A resolver for ENS v1 and v2 names that stores their own records and sends subnames that do not exist
  says: the source describes an ENS resolver that sends subnames that do not exist on chain to a CCIP-Read gateway
  for:
  - what
- id: onchain
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  line: 146
  has: if (_ownerOf(fullName) != address(0)) return _resolveOnchain(data);
  says: a name that has an owner is answered from the contract's own records
  for:
  - what
- id: offchain
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  lines:
  - 148
  - 151
  has: revert OffchainLookup(address(this), urls, callData, this.resolveWithProof.selector, callData);
  says: any other name is sent to its route's gateway URL, with resolveWithProof as the callback
  for:
  - what
- id: default-route
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  lines:
  - 233
  - 243
  has: if (labelSize == 0) return OFFCHAIN_ROUTE;
  says: a name with no route picked on it or on an ancestor uses the default route, whose id is the constant 1
  for:
  - evidence-3
- id: expiry
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  line: 163
  has: if (expires < block.timestamp) revert InvalidGatewayResponse();
  says: an answer past its expiry is refused
  for:
  - notes
- id: route-signer
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  line: 167
  has: address signer = _routeOf(fullName).signer;
  says: the trusted key is the signer stored in the route the name resolves through
  for:
  - evidence-1
  - what
- id: tryrecover
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  line: 171
  has: (address recovered, ECDSA.RecoverError recoverError,) = ECDSA.tryRecover(digest, signature);
  says: the gateway's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  line: 172
  has: if (recoverError != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidGatewayResponse();
  says: a recovery error, or any address other than the route's signer, makes the callback revert
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: lib/ens-contracts/contracts/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: tryRecover calls ecrecover and reports an error when it returns the zero address
  for:
  - justification
  - what
- id: update
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  lines:
  - 96
  - 100
  has: function updateRoute(uint256 id, string calldata url, address signer) external onlyOwner { if (!_exists(routes[id]))
    revert RouteNotFound(id); _storeRoute(id, url, signer);
  says: updateRoute is owner-only and stores a new URL and signer for an existing route
  for:
  - action
  - evidence-2
  - justification
- id: store
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  lines:
  - 255
  - 258
  has: 'routes[id] = Route({url: url, signer: signer});'
  says: _storeRoute overwrites the route's URL and signer; it refuses a zero signer and an empty URL
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reroute
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/HybridResolverV2.sol
  lines:
  - 103
  - 106
  has: if (_ownerOfNode(node) != _msgSender()) revert Unauthorized(names[node], _msgSender());
  says: a name's owner picks the route of its subnames with setNameRoute
  for:
  - notes
- id: selfcall
  source: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  file: src/resolver/RecordStore.sol
  line: 129
  has: (bool ok, bytes memory result) = address(this).delegatecall(calls[i]);
  says: the contract's one delegatecall, in multicall, targets the contract itself, so it cannot run other code
  for:
  - upgradeable
- id: owner
  call: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  fn: owner()(address)
  is: '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
  says: the owner, which alone can call setRoute and updateRoute
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
  is: empty
  says: the owner is a plain key account with no code at the block
  for:
  - notes
- id: route1
  call: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  fn: routes(uint256)(string,address)
  args:
  - 1
  is:
  - https://ccip-gateway.namespace.ninja/offchain-resolver/chain/1/data/{sender}/{data}.json
  - '0x740bdb3d297f951ad44bef7216ddd2cda339940b'
  says: the default route is set, with a gateway URL and signer 0x740bdb3d297f951ad44bef7216ddd2cda339940b
  for:
  - evidence-3
  - justification
- id: f-signer-code
  code: '0x740bdb3d297f951ad44bef7216ddd2cda339940b'
  is: empty
  says: the default route's signer has no code at the block, so it can still sign
  for:
  - evidence-3
  - justification
- id: probe
  call: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  fn: resolve(bytes,bytes)(bytes)
  args:
  - '0x1d656970383135312d7265766965772d70726f62652d30613637353432630365746800'
  - '0x3b3b57de2b51c046ac5dca6e4564132a7c967223a16a3831963f6a0367509d05eff0cf18'
  reverts_with: '0x556f1830'
  says: resolving a name nobody owns (eip8151-review-probe-0a67542c.eth) reverts with OffchainLookup, so it is sent
    to the gateway
  for:
  - evidence-3
  - justification
- id: lasttx
  tx: '0x0c101f79f96929c075a66e0fe1ca3af3969e997ebabcd9e6a0220fb6882635c4'
  to: '0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b'
  ok: true
  says: a transaction to this address succeeded in block 26,436,726, shortly before the pinned block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a67542c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: a name nobody owns goes to the default route only when neither it nor an ancestor
    picked a route (_findRoute, lines 233-243); the bullet should say ''sends a name nobody owns, with no route
    picked on an ancestor, to the default route'', e.g. the probe name. (the card was edited after this answer)'
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An ENS hybrid resolver that answers off-chain names through a gateway and accepts an answer only
    with an ECDSA signature from the route''s signer, which the owner replaces with updateRoute; the default route
    is live and its signer has no code. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice. The refuter
    objected to evidence 3: a name goes to the default route only when no parent name has picked a route; the reader
    added that to the bullet, resubmitted and kept the refuter''s answer as refute-before-edit.json.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: route signer check with ECDSA (route-signer, recover), owner-only updateRoute (update, store), live default route with a codeless signer (route1, probe)"
  claims: "6adbd99febc33ebfee0fa9fb01e26234fe564cec243f9eece8886688beff15ab"
related: []
---

## What happens

This ENS resolver sends names that have no owner on chain to an off-chain gateway and accepts its answer only if the route's stored signer signed it. If the signer's account takes real code, names on that route stop resolving until the route gets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b#code) recovers the gateway's signature with ECDSA and reverts unless it is the signer stored for the name's route.
- [updateRoute](https://etherscan.io/address/0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b#code) lets the [owner](https://etherscan.io/address/0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8) store a new gateway URL and signer for an existing route.
- The [resolver](https://etherscan.io/address/0x0a67542cbd8d71cb760d1eeb5a4b4a77ea35ff9b#code) sends a name nobody owns, with no route picked on a parent name, to the default route, whose [signer](https://etherscan.io/address/0x740bdb3d297f951ad44bef7216ddd2cda339940b) has no code.

## Reviewer notes

### Mechanism

resolve (HybridResolverV2.sol, lines 144-152) answers a name that has an owner from its own records; for any other name it reverts with OffchainLookup, giving the URL of the name's route and resolveWithProof as the callback. _findRoute (233-243) takes the route picked on the name or its nearest ancestor and falls back to route 1. resolveWithProof (155-173) refuses an expired answer, loads the signer of the route the name resolves through now, recovers the signature with ECDSA.tryRecover and reverts on a recovery error or any other address; no branch asks a signer with code. tryRecover (ECDSA.sol, 148-151) reports an error when ecrecover gives the zero address, as it does under EIP-8151 for an account with real code. Routes are written only in _storeRoute (255-258), reached from setRoute and updateRoute, both onlyOwner. resolve and resolveWithProof are views that clients run off chain, so no transaction recovers a signature here. At the block the path is live: the owner is 0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8, an account with no code; route 1 is set to a gateway URL with signer 0x740bdb3d297f951ad44bef7216ddd2cda339940b, which has no code, so it can sign today; a name nobody owns gets OffchainLookup. The owner can replace that signer with updateRoute.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier placement (the owner as signing key): the recovered address is compared with the route's signer (lines 167, 172); the owner only writes routes.
- Ruled out: ERC-1271 for a signer with code: none in resolveWithProof (lines 155-173).
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the remaining gas (ECDSA.sol, line 148); the scan found no constant.
- Ruled out: a signature relied on earlier: the answer is checked in the call that returns it and expires (line 163).
- Ruled out: a direct path for the gateway: none; a name's owner can pick another route (setNameRoute, lines 103-114) or write records on chain.
- Ruled out: unused implementation or upgrade path: no proxy slot is set, the constructor sets the owner (line 68), the dossier lists no copy or proxy, and the one delegatecall targets this address (RecordStore.sol, line 129).
- Ruled out: replays and traces: the dossier has none for this code.
- Ruled out: holdings: nothing stated beyond the tool's figure; the source has no payable function.

### Questions

- Which routes other than 1 exist at the block, and with which signers? Only this address's logs list them: RouteSet(uint256,string,address) and RouteUpdated(uint256,string,address).
- Which names route their subnames here? Only logs show it: NameRouteSet(bytes32,uint256) of this address and the ENS registry's NewResolver(bytes32,address) naming it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
