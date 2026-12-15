---
id: dkimverifier-e69307f1-dkim-rsa-proofs
format: 2
title: Email proof verifier accepts RSA DKIM signatures an attacker could forge
status: confirmed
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
impact: funds-loss
action: Rotate the registry's RSA keys or move the wallet's email proofs to a post-quantum scheme; this verifier cannot change.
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
- id: consumer
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines: [78, 80]
  has: 'bytes memory modulus = dkimManager.dkim(info.ds); require(modulus.length != 0, "Not find modulus!"); require(IVerifier(dkimVerifier).verifier(owner, modulus, info), "Verification failed!");'
  says: The Crescent wallet's addOwner reads the modulus from DKIMManager and requires this verifier's pass.
  for: [what, evidence-3, justification, action]
- id: only-proof
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines: [164, 172]
  has: 'bool isAddOwner = bytes4(userOp.callData) == 0x350bddaa; if (userOp.initCode.length != 0 && !isAddOwner) { revert("wallet: not allow"); } if (!isAddOwner) {'
  says: An addOwner op skips the wallet's owner-signature check, which sits inside if (!isAddOwner).
  for: [what, evidence-3]
- id: owner-powers
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  line: 116
  has: function transfer(address payable dest, uint256 amount) external onlyAdmin {
  says: A wallet owner can move the wallet's ETH out.
  for: [what]
- id: wallet-live
  storage: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  says: The Crescent wallet proxy in use runs this implementation.
  for: [what, notes]
- id: wiring
  call: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  fn: dkimVerifier()(address)
  is: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  says: The Crescent wallet proxy in use points its dkimVerifier at this contract.
  for: [what, evidence-3, justification, action]
- id: registry-owner
  call: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  fn: owner()(address)
  is: '0xfdac4435e163d98d6acaf2fc428c93356b8b29f9'
  says: The registry its caller reads keys from has a set owner, the one who can rotate them.
  for: [justification, action]
- id: no-admin
  call: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  fn: owner()(bool)
  reverts: true
  says: 'The verifier has no owner(): nothing can change its keys or its code.'
  for: [action]
- id: no-proxy
  storage: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'Not a proxy: there is no implementation behind it to upgrade.'
  for: [action]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a27b7e-7797-70c2-abc6-9de7e1f38cb9, Z.ai GLM"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on checks re-run ok at the block; the RSA check against the caller's modulus, the immutable verifier (owner() reverts, no proxy) and the wallet wiring match the verified sources."
  claims: "53d831939c1710a679fe5da4a4b174aea9da680744bd5d711a14db8d09d8697a"
related:
- dkimmanager-50c18f1e-dkim-rsa-keys
---

## What happens

This contract checks an email proof: a Groth16 proof over BN254, the body hash, and the DKIM RSA signature against the modulus its caller passes, via the modexp precompile. A factored modulus passes; the verifier cannot change. The Crescent wallet calls it to add an owner, who can spend its funds.

## Evidence

- [verifier](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) checks the proof, then the DKIM signature with RSA against the caller's modulus.
- [pkcs1Sha256Verify](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) runs the RSA operation through the modexp precompile.
- [addOwner](https://sourcify.dev/server/repo-ui/1/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d) of the Crescent wallet requires this verifier's pass, with no owner signature, to add an owner.

## Reviewer notes

### Mechanism

verifier(publicKey, modulus, info) (DKIMVerifier.sol lines 24-47) builds the public inputs from the header hash, body hash and signed base (getInput), checks the Groth16 proof (line 31), that the body hash matches the body (line 35), that the body contains the given address (line 39), and that the DKIM signature is a valid RSA PKCS#1 SHA-256 signature of the base under the caller's modulus (line 43, SolRsaVerify, modexp at line 105). The modulus is not stored here: callers read it from a DKIM key registry. The Groth16 verifying key is baked into the code (verifier.sol, verifyingKey is internal pure); the contract holds no state and has no setter, owner or proxy, so it cannot change. The proof side rests on a BN254 trusted setup, PQ-7, recorded here only.

The known caller is the Crescent wallet: proxy 0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7 runs CrescentWallet 0x14f8d1dec1c3a2f814b718bb0569668a5625c83d, read at the block, and its public dkimVerifier() returns this contract. addOwner (CrescentWallet.sol lines 74-85) takes the modulus from DKIMManager 0x50c18f1e36174e8bc852bc7a240c968ac11fba07 (whose owner() is a set address) and requires this verifier's pass; for an addOwner user operation the wallet's owner-signature check is skipped (the require sits inside if (!isAddOwner)), so a forged DKIM signature under a factored registered modulus adds the proven address as an owner, and an owner can move the wallet's funds. Rated LOW by who can change the trusted keys: the registry's owner.

### Checks

- eth_getCode at block 26,620,000: 23,931 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,620,000: no answer
- Sourcify/Blockscout/Routescan for 0xe69307f1d9dabe82dd78d39aec547d140c44a126: verified, name DKIMVerifier
- value at block 26,620,000: 0.00 ETH + 0 priced tokens = $0
- dkimVerifier() on the proxy 0x8e6b88e1 at block 26,620,000: 0xe69307f1...; implementation slot = 0x14f8d1de... (CrescentWallet); DKIMManager owner() = 0xfdac4435...; owner() on this verifier reverts
- CrescentWallet source read on Sourcify for 0x14f8d1dec1c3a2f814b718bb0569668a5625c83d: addOwner lines 74-85, the signature check lines 162-173, transfer line 116; the wallet tree holds no setter for dkimVerifier or dkimManager

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-15: impact answered from the Crescent wallet's addOwner path; confirmed and moved to findings/ by a second reader (Z.ai GLM).
