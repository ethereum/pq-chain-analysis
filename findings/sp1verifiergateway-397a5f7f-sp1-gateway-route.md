---
id: sp1verifiergateway-397a5f7f-sp1-gateway-route
format: 2
title: SP1 gateway routes proofs to a BN254 verifier classical attacks can fool
status: confirmed
severity: MEDIUM
justification: Forged proofs pass for every contract behind it; the fix is a new route, a freeze and new proofs.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  name: "SP1VerifierGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code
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
  txs_90d: 6963
  last: 2026-12-08
impact: funds-loss
action: "Add a post-quantum SP1 verifier route and freeze the BN254 routes once callers' provers can use it."
evidence_level: source
checks:
- id: kalqix-dependency
  call: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  fn: sp1Verifier()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: KalqiXSP1Verifier stores this gateway
  for: [notes]
- id: ics07-dependency
  call: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  fn: VERIFIER()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: SP1ICS07Tendermint stores this gateway
  for: [notes]
- id: orion-dependency
  call: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  fn: verifier()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the Orion consumer stores this gateway
  for: [notes]
- id: vapp-dependency
  call: '0x5ad5bc4b18f7c173dce17a57682cb0dc8788951f'
  fn: verifier()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: SuccinctVApp stores this gateway
  for: [notes]
- id: route-lookup
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: SP1VerifierGateway.sol
  line: 33
  has: "ISP1Verifier(route.verifier).verifyProof(programVKey, publicValues, proofBytes);"
  says: the gateway passes every proof to the verifier its route names, chosen by the proof's first 4 bytes
  for: [what, evidence-1]
- id: route-v6
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: routes(bytes4)(address,bool)
  args: ["0x4388a21c"]
  is: ["0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2", false]
  says: the v6.1.0 route points to the Groth16 verifier and is open
  for: [what, evidence-1]
- id: route-v5
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: routes(bytes4)(address,bool)
  args: ["0xa4594c59"]
  is: ["0x50acfbedecf4cbe350e1a86fc6f03a821772f1e5", true]
  says: the v5.0.0 route is frozen
  for: [notes]
- id: v6-selector
  source: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  file: SP1VerifierGroth16.sol
  line: 59
  has: "revert WrongVerifierSelector(receivedSelector, expectedSelector);"
  says: the v6.1.0 verifier checks only that the proof starts with its 4-byte selector
  for: [what]
- id: v6-groth16
  source: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  file: SP1VerifierGroth16.sol
  line: 80
  has: "this.verifyProof(proof, inputs);"
  says: it then runs the Groth16 check on the program key and public-values digest
  for: [what, evidence-1]
- id: v6-pairing
  source: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  file: Groth16Verifier.sol
  line: 557
  has: "success := staticcall(gas(), PRECOMPILE_VERIFY, f, 0x300, f, 0x20)"
  says: the Groth16 check ends in the BN254 pairing precompile
  for: [what, evidence-1]
- id: add-route
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: SP1VerifierGateway.sol
  line: 37
  has: "function addRoute(address verifier) external onlyOwner {"
  says: only the owner adds a route
  for: [action, justification, notes]
- id: freeze-route
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: SP1VerifierGateway.sol
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the owner freezes a route; nothing removes or repoints one
  for: [action, justification, notes]
- id: owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: owner()(address)
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway's owner
  for: [admin, action, notes]
- id: owner-threshold
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe needing 2 signatures
  for: [notes]
- id: routed-tx
  tx: "0xc13513428d2b0f07fe57c048f957416d293505679e178bdb0c4672819256cb1a"
  to: "0xff53125b3ca2bb2879c26248d28c8ea8c05b0345"
  ok: true
  says: a proof routed through the gateway to v6.1.0 passed on the block's day
  for: [evidence-2]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25bf2-fcf0-7683-b6fd-bf216e7c50ec, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: route-v6 and v6-pairing settle it: the open v6.1.0 route 0x4388a21c\u21920xb69f\u2026f4e2 ends in the BN254 pairing (Groth16Verifier.sol:557) and routed-tx shows a proof passing through it"
  claims: "0463a47ae03a426bc286bab2fa13481846eec0303cd2593ff15bb91f32e118cc"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The v6.1.0 route is open and ends in the BN254 pairing; the v5.0.0 route is frozen; only the owner adds or freezes routes, and it is a Safe with threshold 2. Freezing alone does not fix it: a post-quantum verifier is new software and every consumer's prover must produce new proofs, so MEDIUM."
  claims: "5742ac2824caaf6406b041ed023025029427b2662a5b4161b766a02496c5d802"
related: [gnosissafe-cafef00d-admin-owner-keys]
---

## What happens

Succinct's SP1 gateway sends each proof to the verifier its first bytes name. Its open v6.1.0 route ends in a Groth16
check over BN254, which an attacker with classical computing forges with the setup's trapdoor. A forged proof then
passes for every contract that trusts this gateway.

## Evidence

- [verifyProof](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) routes on the proof's first 4 bytes; the v6.1.0 route is open and its [verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) ends in the BN254 pairing.
- Callers rely on it: a [proof](https://etherscan.io/tx/0xc13513428d2b0f07fe57c048f957416d293505679e178bdb0c4672819256cb1a) routed through it to v6.1.0 passed on the block's day.

## Reviewer notes

### Mechanism

verifyProof (SP1VerifierGateway.sol 20-34) reads routes[proof[:4]], reverts when the route is missing or frozen,
then calls the route's verifier (33). Route 0x4388a21c is SP1Verifier v6.1.0 0xb69f…f4e2, open; route 0xa4594c59
(v5.0.0, 0x50ac…f1e5) is frozen. v6.1.0 checks the selector, exit code and vk root, then runs Groth16 over BN254
(SP1VerifierGroth16.sol 51-81; pairing at Groth16Verifier.sol 557). With the setup trapdoor any (vkey, public values)
passes. The owner, Safe 0xcafe…6878 (threshold 2), can add a route and freeze one (37-66); nothing repoints a route. The
fix is a post-quantum route plus freezing the BN254 routes, and then each consumer's prover must produce the new
proofs: several parties. Callers that store this gateway (KalqiX 0x1250…ec95, SP1ICS07Tendermint 0x4bb8…62e9, Orion
0xd1ac…e5bf, SuccinctVApp 0x5ad5…951f and others) are listed on the task, each a later entry. Rated MEDIUM, as the
v5.0.0 verifier's card is.

### Checks

- Block 26,588,000: both routes, the owner, its threshold and four consumer getters. Activity in the header is the finder's XATU count; the per-consumer counts were not independently reproduced here.
- Value: nothing held; basis escrow, as what a forged proof releases sits with the callers.

### History

- 2026-12-09: filed from issue #339 (SP1 verifier gateway) by parithosh:01a257ba-645f.
- 2026-12-09: the rating question settled at MEDIUM, not LOW: a route change is a setting, but freezing the BN254 routes
is only half the fix. A post-quantum verifier is new software from Succinct, each consumer's prover must then produce
new proofs, and the consumers must repoint what they trust; AGENTS.md treats that as not a simple update.
- 2026-12-09: confirmed at block 26,588,000: the v6.1.0 route is open and ends in the BN254 pairing, the v5.0.0 route is
frozen, the owner is a Safe with threshold 2, and the fix needs new prover software and several parties, so MEDIUM.
