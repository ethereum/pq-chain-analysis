---
id: dkimverifier-e69307f1-dkim-rsa-proofs
format: 2
title: Email proof verifier accepts RSA DKIM signatures an attacker could forge
status: candidate
severity: LOW
justification: A factored DKIM modulus passes its RSA check; the key comes from a registry one owner can change.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0xe69307f1d9dabe82dd78d39aec547d140c44a126"
  name: "DKIMVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Have callers move to a post-quantum email proof; this verifier has no admin and cannot change.
evidence_level: source
checks:
- id: entry
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/DKIMVerifier.sol
  line: 28
  has: ') external view returns (bool)  {'
  says: verifier() is the external check of an email proof.
  for: [what, evidence-1]
- id: proof
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/DKIMVerifier.sol
  line: 31
  has: if (!verifyProof(info.a, info.b, info.c, input)) {
  says: The proof part is checked first.
  for: [what, evidence-1]
- id: rsa
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/DKIMVerifier.sol
  line: 43
  has: if (!sha256Verify(info.base, info.rb, info.e, modulus)) {
  says: The DKIM signature is checked with RSA against the modulus the caller passes.
  for: [what, evidence-1, justification]
- id: modexp
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/SolRsaVerify.sol
  line: 105
  has: pop(staticcall(sub(gas(), 2000), 5, add(input,0x20), inputlen, add(decipher,0x20), decipherlen))
  says: The RSA operation runs through the modexp precompile.
  for: [what, evidence-2]
- id: pairing
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/verifier.sol
  line: 111
  has: success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)
  says: The proof is a pairing check on the BN254 precompile.
  for: [what, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related:
- dkimmanager-50c18f1e-dkim-rsa-keys
---

## What happens

This contract checks an email proof: a Groth16 proof over BN254, the email body hash, and the DKIM RSA signature against the modulus its caller passes in, through the modexp precompile. A modulus someone has factored passes the RSA check. The contract has no admin and cannot change.

## Evidence

- [verifier](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) checks the proof, then the DKIM signature with RSA against the caller's modulus.
- [pkcs1Sha256Verify](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) runs the RSA operation through the modexp precompile.

## Reviewer notes

### Mechanism

verifier(publicKey, modulus, info) (DKIMVerifier.sol lines 24-47) builds the public inputs from the header hash, body hash and signed base (getInput), checks the Groth16 proof (line 31), that the body hash matches the body (line 35), that the body contains the given address (line 39), and that the DKIM signature is a valid RSA PKCS#1 SHA-256 signature of the base under the caller's modulus (line 43, SolRsaVerify, modexp at line 105). The modulus is not stored here: callers read it from a DKIM key registry. The Groth16 side (verifyProof, pairing precompile at verifier.sol line 111) rests on a BN254 trusted setup, PQ-7, recorded here only. Rated LOW by who can change the trusted keys: the registry's owner.

### Checks

- eth_getCode at block 26,620,000: 23,931 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,620,000: no answer
- Sourcify/Blockscout/Routescan for 0xe69307f1d9dabe82dd78d39aec547d140c44a126: verified, name DKIMVerifier
- value at block 26,620,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.

### Questions

- impact: what a forged email proof lets a caller of this verifier do; left for the confirmer.
