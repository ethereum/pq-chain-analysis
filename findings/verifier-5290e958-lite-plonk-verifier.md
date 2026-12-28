---
id: verifier-5290e958-lite-plonk-verifier
format: 2
title: zkSync Lite verifier accepts BN254 PLONK proofs a quantum attacker could forge
status: confirmed
severity: LOW
justification: "zkSync Lite shut down and refuses block proofs; only its upgrade master can reopen it, and users claim elsewhere."
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5290e9582b4fb706eadf87bb1c129e897e04d06d'
  name: Verifier
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0x57b09100e6160503abdebc76012b6c358ea4e462#code
  proxy_of: '0x57b09100e6160503abdebc76012b6c358ea4e462'
  copies: 1
  upgradeable: 'yes'
  admin: '0x38a43f4330f24fe920f943409709fc9a6084c939'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: c4
  source: '0x57b09100e6160503abdebc76012b6c358ea4e462'
  file: cache/solpp-generated-contracts/PlonkCore.sol
  line: 233
  has: function pairing(G1Point[] memory p1, G2Point[] memory p2) internal view returns (bool) {
  says: pairing helper over BN254
  for:
  - what
- id: c5
  source: '0x57b09100e6160503abdebc76012b6c358ea4e462'
  file: cache/solpp-generated-contracts/PlonkCore.sol
  line: 249
  has: success := staticcall(gas(), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)
  says: calls the BN254 pairing precompile
  for:
  - evidence-2
  - justification
  - what
- id: c7
  source: '0x57b09100e6160503abdebc76012b6c358ea4e462'
  file: cache/solpp-generated-contracts/PlonkCore.sol
  line: 268
  has: return pairing(p1, p2);
  says: pairingProd2 delegates to pairing
  for:
  - evidence-2
- id: c8
  source: '0x57b09100e6160503abdebc76012b6c358ea4e462'
  file: cache/solpp-generated-contracts/PlonkCore.sol
  line: 968
  has: valid = PairingsBn254.pairingProd2(
  says: verify decides validity by a pairing check
  for:
  - evidence-2
  - what
- id: v-agg
  source: '0x57b09100e6160503abdebc76012b6c358ea4e462'
  file: cache/solpp-generated-contracts/Verifier.sol
  has: function verifyAggregatedBlockProof(
  line: 22
  says: block proof verification entry point
  for:
  - evidence-1
  - justification
  - what
- id: v-exit
  source: '0x57b09100e6160503abdebc76012b6c358ea4e462'
  file: cache/solpp-generated-contracts/Verifier.sol
  has: return verify_old(proof, vk);
  line: 79
  says: exit proofs verified with the old PLONK verifier
  for:
  - what
- id: exodus
  call: "0xabea9132b05a70803a4e85094fd0e1800777fbef"
  fn: "exodusMode()(bool)"
  is: true
  says: "zkSync Lite is in exodus mode"
  for: [what, justification, notes]
- id: target
  call: "0xabea9132b05a70803a4e85094fd0e1800777fbef"
  fn: "getTarget()(address)"
  is: "0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff"
  says: "its implementation is 0x803b96fa"
  for: [justification, notes]
- id: prove-refused
  source: "0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff"
  file: "cache/solpp-generated-contracts/ZkSync.sol"
  lines: [568, 569]
  has: "requireActive();"
  says: "proveBlocks first requires that the rollup is active"
  for: [justification, what, notes]
- id: active-body
  source: "0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff"
  file: "cache/solpp-generated-contracts/Storage.sol"
  lines: [197, 198]
  has: "require(!exodusMode, \"L\");"
  says: "requireActive reverts in exodus mode"
  for: [justification, notes]
- id: gatekeeper
  call: "0xabea9132b05a70803a4e85094fd0e1800777fbef"
  fn: "getMaster()(address)"
  is: "0x38a43f4330f24fe920f943409709fc9a6084c939"
  says: "the upgrade gatekeeper 0x38a43f43 is the proxy's master"
  for: [justification, notes]
- id: master
  call: "0x38a43f4330f24fe920f943409709fc9a6084c939"
  fn: "getMaster()(address)"
  is: "0xe24f4870ab85de8e356c5fc56138587206c70d99"
  says: "the gatekeeper answers to the Safe 0xe24f4870"
  for: [justification, notes]
- id: claims
  source: "0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff"
  file: "cache/solpp-generated-contracts/ZkSync.sol"
  lines: [185, 197]
  has: "l1ClaimDistributor = _claimDistributor;"
  says: "the shutdown stores a claim contract and its Merkle root, which pay users without this verifier"
  for: [justification, notes]
- id: no-exit-call
  bytecode: "0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff"
  has: "f7e13636"
  absent: true
  says: "zkSync Lite's implementation does not hold the selector of verifyExitProof"
  for: [notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: zkSync Lite is in exodus mode and refuses block proofs; only its upgrade master can change that; users claim from a Merkle distributor."
  claims: "30bcaebb66fda901b1671a22b5e8cb751ba7339b42e6168e07dfb6467f255a2a"
related: []
---

## What happens

This verifier checks zkSync Lite block proofs and exit proofs as PLONK proofs on BN254, using the pairing precompile. A quantum attacker who recovers the setup trapdoor could forge proofs that this check accepts. zkSync Lite has shut down and takes no block proofs.

## Evidence

- [verifyAggregatedBlockProof](https://etherscan.io/address/0x57b09100e6160503abdebc76012b6c358ea4e462#code) verifies block proofs with recursion over BN254 commitments.
- [verify](https://etherscan.io/address/0x57b09100e6160503abdebc76012b6c358ea4e462#code) accepts a proof when a two-pair BN254 pairing check passes.

## Reviewer notes

### Mechanism

Verifier.verifyAggregatedBlockProof (Verifier.sol lines 22-46) calls verify_serialized_proof_with_recursion, which reaches verify_recursive (PlonkCore.sol 978-1008); this runs aggregate_for_verification and then PairingsBn254.pairingProd2 (line 1006), which calls pairing (233-253), the precompile at address 8 (line 249). verifyExitProof (48-80) uses verify_old on the same curve. Soundness rests on the BN254 trusted setup and discrete log. ZkSync.proveBlocks calls this verifier, but first requires that the rollup is active, and exodus mode is set (exodus, prove-refused, active-body).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: verifyExitProof is no longer called by the current ZkSync implementation (no-exit-call)

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): exodus mode refuses block proofs, only the upgrade master can change the code, and users claim from a distributor by Merkle proof. Exodus mode and the master are now checked.
