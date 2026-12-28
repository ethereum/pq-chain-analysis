---
id: blsapkregistry-a80f2401-finality-bls-bn254
format: 2
title: Manta BLSApkRegistry accepts BN254 BLS quorums a quantum attacker could forge
status: confirmed
severity: LOW
justification: "Manta's oracle dropped the call this registry fed; only its admin Safe can restore it, by an upgrade."
category: classical-exposure
pattern: PQ-6
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa80f2401c8ae7d95c7995295dc2c0d651f25fd60'
  name:
  project: manta
  code: bytecode
  code_url: https://etherscan.io/address/0x8ad2384aaf9525bd7b4d3f73e8cc07421af2046f#code
  proxy_of: '0x8ad2384aaf9525bd7b4d3f73e8cc07421af2046f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xab64a3da57886cd4205176c72b8be63c34e46366'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move operator attestations to a post-quantum scheme in a new implementation before re-enabling the finality
  shortcut.
evidence_level: bytecode
checks:
- id: c1
  source: "0x59a6f1539fc71d340e3e9efa92e85509722b7259"
  file: src/bls/BLSApkRegistry.sol
  line: 110
  has: BN254.pairing(
  says: key registration verifies a BN254 pairing
  for:
  - evidence-3
  - what
- id: c6
  source: "0x59a6f1539fc71d340e3e9efa92e85509722b7259"
  file: src/libraries/BN254.sol
  line: 236
  has: success := staticcall(pairingGas, 8, input, mul(12, 0x20), out, 0x20)
  says: safePairing calls the BN254 pairing precompile
  for:
  - evidence-2
  - justification
  - what
- id: c7
  source: "0x59a6f1539fc71d340e3e9efa92e85509722b7259"
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol
  line: 102
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the contract has an owner with admin powers
  for:
  - action
  - justification
- id: chk-sig
  source: "0x59a6f1539fc71d340e3e9efa92e85509722b7259"
  file: src/bls/BLSApkRegistry.sol
  has: function checkSignatures(bytes32 msgHash
  line: 128
  says: checkSignatures is the quorum signature check
  for:
  - evidence-1
  - what
- id: chk-pair
  source: "0x59a6f1539fc71d340e3e9efa92e85509722b7259"
  file: src/bls/BLSApkRegistry.sol
  has: BN254.safePairing(
  line: 178
  says: signature verification is a BN254 pairing
  for:
  - evidence-2
  - what
- id: chk-valid
  source: "0x59a6f1539fc71d340e3e9efa92e85509722b7259"
  file: src/bls/BLSApkRegistry.sol
  has: require(signatureIsValid
  line: 150
  says: an invalid pairing result reverts
  for:
  - evidence-1
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000008ad2384aaf9525bd7b4d3f73e8cc07421af2046f0000000000000000000000000000000000000000000000000000000000001fe4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020380000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x60069632546c9a08eff2da1e5d64cce33eefc9ad807755f8bc417888483f0dcb"
  says: "this contract's code, its 2 immutable words zeroed, hashes to this"
  for: [action, evidence-1, evidence-2, evidence-3, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000059a6f1539fc71d340e3e9efa92e85509722b72590000000000000000000000000000000000000000000000000000000000001fe4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020380000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x60069632546c9a08eff2da1e5d64cce33eefc9ad807755f8bc417888483f0dcb"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, evidence-2, evidence-3, justification, what]
- id: manager-oracle
  call: "0x8e132b3bd37f3f6e223cd23add390111e674c94e"
  fn: "l2OutputOracle()(address)"
  is: "0x30c789674ad3b458886bbc9abf42eee19ea05c1d"
  says: "the finality manager that uses this registry calls oracle 0x30c78967"
  for: [justification, what, notes]
- id: portal-oracle
  call: "0x9168765ee952de7c6f8fc6fad5ec209b960b7622"
  fn: "L2_ORACLE()(address)"
  is: "0x30c789674ad3b458886bbc9abf42eee19ea05c1d"
  says: "Manta Pacific's portal reads withdrawals from oracle 0x30c78967"
  for: [justification, notes]
- id: oracle-impl
  storage: "0x30c789674ad3b458886bbc9abf42eee19ea05c1d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000c9e9b111c5a14c0c75ef753e26ea5d4d7d2610fe"
  says: "the implementation behind that oracle"
  for: [justification, notes]
- id: no-hook
  selector: "0xc9e9b111c5a14c0c75ef753e26ea5d4d7d2610fe"
  fn: "proposalChangeFinalizationPeriodSeconds(bytes32,uint256)"
  absent: true
  says: "that oracle has no function to shorten a withdrawal window, so a forged quorum changes nothing there"
  for: [what, justification, action, notes]
- id: oracle-admin
  storage: "0x30c789674ad3b458886bbc9abf42eee19ea05c1d"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000a2dca85bb892de55d8b262d1806114733106e8d1"
  says: "the oracle's proxy admin, which alone can upgrade it"
  for: [justification, notes]
- id: oracle-admin-owner
  call: "0xa2dca85bb892de55d8b262d1806114733106e8d1"
  fn: "owner()(address)"
  is: "0x3c46c05c2eba8edd0b0f0c8b1d2fbf9fc53ea01e"
  says: "the owner of that proxy admin is the Safe 0x3c46c05c"
  for: [justification, notes]
- id: oracle-admin-safe
  call: "0x3c46c05c2eba8edd0b0f0c8b1d2fbf9fc53ea01e"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "that Safe needs 5 signatures"
  for: [justification, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0xa80f2401
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review21 (0xa80f2401 registry, manager and Manta Pacific L2OutputOracle reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: review (Review01)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "feaa41d5f5e112cb80c5957436d80943709167fb2deac99039ff839c7812ce27"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The oracle this registry fed has no function to shorten the window; only a 5-signature Safe can upgrade it; withdrawals run on the normal window."
  claims: "afb5b6476878cf363e57765e2264382a390c96bf24f4d82534daab925b8514dc"
related: []
---

## What happens

This registry checks BN254 BLS quorum signatures from Manta's finality operators for the FinalityRelayerManager. A quantum attacker who recovers operator BLS keys from their public keys can forge a quorum. Nothing acts on one today: the oracle dropped the call.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x59a6f1539fc71d340e3e9efa92e85509722b7259#code) accepts a quorum only if the BN254 pairing verifies.
- [trySignatureAndApkVerification](https://etherscan.io/address/0x59a6f1539fc71d340e3e9efa92e85509722b7259#code) runs the pairing precompile on the aggregate key.
- [registerBLSPublicKey](https://etherscan.io/address/0x59a6f1539fc71d340e3e9efa92e85509722b7259#code) checks key possession with a BN254 pairing.

## Reviewer notes

### Mechanism

FinalityRelayerManager.VerifyFinalitySignature calls BLSApkRegistry.checkSignatures (lines 128-158). That function subtracts non-signer keys from currentApk (line 142) and calls trySignatureAndApkVerification (line 147, defined at line 165). The verification uses BN254.safePairing, which calls precompile 8 (BN254.sol line 236). It requires signatureIsValid (line 150). registerBLSPublicKey checks proof of possession via BN254.pairing (line 110). Recovering BLS secret keys forges any quorum. The manager then calls the L2OutputOracle's proposalChangeFinalizationPeriodSeconds. Manta Pacific's oracle has no such function (no-hook), so the call reverts.

### Checks

- Etherscan shows source for 0x8ad2384aaf9525bd7b4d3f73e8cc07421af2046f only as a Similar Match of 0x59a6f1539fc71d340e3e9efa92e85509722b7259, which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: Oracle hook removed in Manta Pacific's current L2OutputOracle, so the withdrawal window cannot be shortened.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): the oracle has no hook for the quorum, only its proxy admin's Safe can add one, and withdrawals run on the normal window, so nobody is stranded. The old reason cited what it holds; the oracle and its admin are now checked.
