---
id: sp1verifiergateway-3b604117-plonk-gateway-frozen-routes
format: 2
title: SP1 PLONK gateway reopens to forged BN254 proofs if its owner adds a route
status: confirmed
severity: LOW
justification: "All four routes are frozen; one known owner (a 2-of-n Safe) decides whether a new BN254 route opens."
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
  for: [what, notes]
- id: route-first
  call: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  fn: routes(bytes4)(address,bool)
  args: ["0x801c66ac"]
  is: ["0xfe2bb0ad7f2c44bd1289234af08ad6fdec0d54a2", true]
  says: the first route is frozen
  for: [what, notes]
- id: route-third
  call: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  fn: routes(bytes4)(address,bool)
  args: ["0xfedc1fcc"]
  is: ["0x36b353776af6ef3a2bd707049e783f52c4209017", true]
  says: the third route is frozen
  for: [what, notes]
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
  says: only the owner adds a route, for a verifier whose selector has no route yet
  for: [action, justification, notes]
- id: freeze-route
  source: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  file: SP1VerifierGateway.sol
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the owner freezes a route; the gateway has no function that unfreezes or repoints one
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
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all four routes read frozen at the block (route-*); addRoute and freezeRoute are onlyOwner (lines 37, 54) and no function unfreezes; the routed verifier ends in precompile 8"
  claims: "977a0bc866a963ee1b0d5dd45c2048c41513ded12917365bf815d697c68e1aa0"
related: []
---

## What happens

Succinct's SP1 PLONK gateway routes every SP1 proof to the verifier named by the proof's first four bytes. Its four routes are all frozen, so no proof verifies today. Only its owner can add a route; one to a BN254 verifier like those it froze would accept forged proofs for every contract behind it.

## Evidence

- `routes(0xc430ff7f)` names BN254 verifier [0xc350f063](https://etherscan.io/address/0xc350f063c13a3ca21331610fe159e697a5c9c2fb) and reads frozen at block 26,660,000 on the [gateway](https://etherscan.io/address/0x3b6041173b80e77f038f3f2c0f9744f04837185e#code).
- Taiko's Shasta mainnet deployment names this gateway as its SP1 PLONK verifier in its [layer-1 config](https://github.com/taikoxyz/taiko-mono/blob/c97a7243d2b0d5dccfdfc6de2134f633527649ca/packages/protocol/script/layer1/core/DeployShastaMainnet.s.sol).

## Reviewer notes

### Mechanism

A caller passes an SP1 proof to `verifyProof`; the gateway reads the proof's first four bytes, looks up `routes[selector]`, reverts if the route is missing or frozen, and forwards to the routed verifier. A routed verifier ends in the BN254 pairing precompile (PlonkVerifier.sol line 878), so a classical BN254 break forges proofs for any consumer behind an open route. The owner (a 2-of-n Safe, 0xcafef00d…) is the only account that can add or freeze a route; a frozen route never unfreezes, and addRoute refuses a selector that already has a route, so reopening means a new verifier. The gateway is generic: any SP1 PLONK program's proofs can be checked through it. Taiko's Shasta mainnet deployment script pins this gateway as `sp1PlonkVerifier` alongside its SGX and Groth16 verifier configs.

### Checks

- Etherscan verified source of the gateway (SP1VerifierGateway, not upgradeable, no proxy) and of routed verifier 0xc350f063 (SP1Verifier v1.1.0 with PlonkVerifier).
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xcafef00d348adbd57c37d1b77e0619c6244c6878
- Sourcify/Blockscout/Routescan for 0x3b6041173b80e77f038f3f2c0f9744f04837185e: verified, name SP1VerifierGateway
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- `routes()` read for all four selectors (0x801c66ac, 0x8c5bc5e4, 0xfedc1fcc, 0xc430ff7f) at block 26,660,000 and at head: all frozen.
- The three other routed verifiers (0x331b350d, 0xfe2bb0ad, 0x36b35377) are uncarded per tools/find.py.
- Ruled out elsewhere in the #3763 scan: the Telepathy router (checks no signature; its three light clients are carded), Polyhedra's V1 zkBridge oracle (every blockUpdaters entry is zero at the block, so its verification path cannot run), SP1 Helios (no Ethereum mainnet deployment found), Brevis light clients (deployed on L2s only).

### History

- 2026-12-19 filed from the #3763 scan of beacon light clients and ZK verifiers on Ethereum mainnet.
- 2026-12-20: #3829: second reading from the verified source: all four routes are checked frozen; the reopening condition is the owner's addRoute for a new verifier; the title and What happens no longer say a new route must be BN254. Not established: whether Taiko's deployed Shasta contracts store this gateway (the ref is the deployment config).

