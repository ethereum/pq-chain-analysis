---
id: sp1verifiergateway-3b604117-plonk-gateway-frozen-routes
format: 2
title: SP1 PLONK gateway's owner can add a BN254 route forged proofs fool
status: candidate
severity: LOW
justification: All four BN254 routes are frozen; one owner call adds a new one and forged proofs pass for every consumer
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  name: "SP1VerifierGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3b6041173b80e77f038f3f2c0f9744f04837185e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the routes frozen until a post-quantum verifier route exists and freeze any new BN254 route.
evidence_level: source
checks:
- id: route-lookup
  source: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  file: SP1VerifierGateway.sol
  line: 33
  has: "ISP1Verifier(route.verifier).verifyProof(programVKey, publicValues, proofBytes);"
  says: the gateway passes every proof to the verifier its route names, chosen by the proof's first 4 bytes
  for: [what, evidence-1]
- id: route-latest
  call: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  fn: routes(bytes4)(address,bool)
  args: ["0xc430ff7f"]
  is: ["0xc350f063c13a3ca21331610fe159e697a5c9c2fb", true]
  says: the newest route points to a BN254 verifier and is frozen
  for: [what, evidence-1]
- id: route-early
  call: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  fn: routes(bytes4)(address,bool)
  args: ["0x8c5bc5e4"]
  is: ["0x331b350dda287d0a65ce43103984cd44cb4da9f0", true]
  says: the second route also points to a BN254 verifier and is frozen
  for: [notes]
- id: route-bn254
  source: "0xc350f063c13a3ca21331610fe159e697a5c9c2fb"
  file: PlonkVerifier.sol
  line: 878
  has: "let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)"
  says: the routed verifier ends in the BN254 pairing precompile
  for: [what, evidence-1]
- id: add-route
  source: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  file: SP1VerifierGateway.sol
  line: 37
  has: "function addRoute(address verifier) external onlyOwner {"
  says: only the owner adds a route; a new route reopens a BN254 path
  for: [action, justification, notes]
- id: freeze-route
  source: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  file: SP1VerifierGateway.sol
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the owner freezes a route; nothing unfreezes or repoints one
  for: [action, justification, notes]
- id: owner-threshold
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe needing 2 signatures
  for: [notes]
- id: taiko-config
  ref: "https://github.com/taikoxyz/taiko-mono/blob/c97a7243d2b0d5dccfdfc6de2134f633527649ca/packages/protocol/script/layer1/core/DeployShastaMainnet.s.sol"
  says: Taiko's Shasta mainnet deployment config names this gateway as its SP1 PLONK verifier
  for: [what, evidence-2]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Succinct's SP1 PLONK gateway routes every SP1 proof to the verifier named by the proof's first four bytes. Its four routes all point to BN254 verifiers and all are frozen, so no proof verifies today. One owner call adds a route, and a forged BN254 proof then passes for every contract behind it.

## Evidence

- `routes(0xc430ff7f)` names BN254 verifier [0xc350f063](https://etherscan.io/address/0xc350f063c13a3ca21331610fe159e697a5c9c2fb) and reads frozen at block 26,660,000 on the [gateway](https://etherscan.io/address/0x3b6041173b80e77f038f3f2c0f9744f04837185e#code).
- Taiko's Shasta mainnet deployment names this gateway as its SP1 PLONK verifier in its [layer-1 config](https://github.com/taikoxyz/taiko-mono/blob/c97a7243d2b0d5dccfdfc6de2134f633527649ca/packages/protocol/script/layer1/core/DeployShastaMainnet.s.sol).

## Reviewer notes

### Mechanism

A caller passes an SP1 proof to `verifyProof`; the gateway reads the proof's first four bytes, looks up `routes[selector]`, reverts if the route is missing or frozen, and forwards to the routed verifier. A routed verifier ends in the BN254 pairing precompile (PlonkVerifier.sol line 878), so a classical BN254 break forges proofs for any consumer behind an open route. The owner (a 2-of-n Safe, 0xcafef00d…) is the only account that can add or freeze a route; a frozen route never unfreezes. Four routes were added between July and August 2024; three freezes are direct owner transactions, the fourth selector (0xc430ff7f) reads frozen at the block with no direct freeze transaction in the gateway's list, so it was frozen from an internal call. Taiko's Shasta mainnet deployment script pins this gateway as `sp1PlonkVerifier` alongside its SGX and Groth16 verifier configs.

### Checks

- Etherscan verified source of the gateway (SP1VerifierGateway, not upgradeable, no proxy) and of routed verifier 0xc350f063 (SP1Verifier v1.1.0 with PlonkVerifier).
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xcafef00d348adbd57c37d1b77e0619c6244c6878
- Sourcify/Blockscout/Routescan for 0x3b6041173b80e77f038f3f2c0f9744f04837185e: verified, name SP1VerifierGateway
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- `routes()` read for all four selectors (0x801c66ac, 0x8c5bc5e4, 0xfedc1fcc, 0xc430ff7f) at block 26,660,000 and at head: all frozen.
- Creation at block 20,233,410; nine lifetime direct transactions (four `addRoute`, three visible `freezeRoute`, two `transferOwnership`), the last in August 2024 per Etherscan txlist, so the gateway has had no direct activity since.
- The three other routed verifiers (0x331b350d, 0xfe2bb0ad, 0x36b35377) are uncarded per tools/find.py.
- Ruled out elsewhere in the #3763 scan: the Telepathy router (checks no signature; its three light clients are carded), Polyhedra's V1 zkBridge oracle (every blockUpdaters entry is zero at the block, so its verification path cannot run), SP1 Helios (no Ethereum mainnet deployment found), Brevis light clients (deployed on L2s only).

### History

- 2026-12-19 filed from the #3763 scan of beacon light clients and ZK verifiers on Ethereum mainnet.

### Questions

- Do Taiko's deployed Shasta layer-1 contracts store this gateway, and can Taiko's multisig repoint them? The ref names the deployment config only.
- Which SP1 programs' proofs would route here once the owner adds a route? The gateway is generic, so any SP1 PLONK program can use it.
