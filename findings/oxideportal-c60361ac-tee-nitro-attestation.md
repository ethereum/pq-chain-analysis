---
id: oxideportal-c60361ac-tee-nitro-attestation
format: 2
title: Oxide's L1 bridge trusts AWS Nitro to admit the key that pays withdrawals
status: confirmed
severity: CRITICAL
justification: "The Nitro trust root is fixed and signs every payout; its owner can still open the portal, and nobody can fix it."
category: quantum-exposure
pattern: PQ-32
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  name: "OxidePortal"
  project: oxide
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc60361ac37cf7265e58177685e5973458fa7f4ac#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a portal that does not trust AWS Nitro attestation, and have depositors withdraw through it instead of this one.
evidence_level: source
checks:
- id: "project-oxide"
  source: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  file: "src/core/OxidePortal.sol"
  line: 32
  has: "contract OxidePortal is"
  says: "the verified source is Oxide's OxidePortal"
  for: [project]
- id: "cert-manager"
  call: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  fn: "TEE_CERT_MANAGER()(address)"
  is: "0xafaaa111eebd49036086fee300d7e27b68410e1d"
  says: "the portal's trusted AWS Nitro certificate cache"
  for: [what, evidence-1]
- id: "nitro-validator"
  call: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  fn: "TEE_NITRO_VALIDATOR()(address)"
  is: "0xa11aa452ea40587ceb1b83fda07a17860f8faf76"
  says: "the portal's trusted AWS Nitro attestation validator"
  for: [what, evidence-1]
- id: "root-ca"
  source: "0xafaaa111eebd49036086fee300d7e27b68410e1d"
  file: "src/core/lib/CertManager.sol"
  line: 36
  has: "bytes32 public constant ROOT_CA_CERT_HASH = 0x311d96fcd5c5e0ccf72ef548e2ea7d4c0cd53ad7c4cc49e67471aed41d61f185;"
  says: "the certificate cache pins AWS Nitro's root CA certificate"
  for: [what, evidence-1]
- id: "cert-sig"
  source: "0xafaaa111eebd49036086fee300d7e27b68410e1d"
  file: "src/core/lib/CertManager.sol"
  line: 322
  has: "require(ECDSA384Jacobian.verify(params, hash, sig, pubKey), \"invalid sig\");"
  says: "each certificate in the chain is checked by an ECDSA P-384 signature from its issuer"
  for: [what, evidence-1]
- id: "curve"
  source: "0xafaaa111eebd49036086fee300d7e27b68410e1d"
  file: "lib/nitro-validator/src/ECDSA384Curve.sol"
  line: 7
  has: "// ECDSA384 curve parameters (NIST P-384)"
  says: "the curve of every signature in the chain is NIST P-384"
  for: [what]
- id: "attestation-sig"
  source: "0xa11aa452ea40587ceb1b83fda07a17860f8faf76"
  file: "src/core/lib/NitroValidator.sol"
  lines: [185, 186]
  has: "bytes memory hash = Sha2Ext.sha384(attestationTbs, 0, attestationTbs.length); _verifySignature(parent.pubKey, hash, signature);"
  says: "the enclave's attestation document is checked against the chain's leaf key, the same P-384 ECDSA"
  for: [what, evidence-1]
- id: "register"
  source: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  file: "src/core/lib/TEERegistrationLib.sol"
  line: 193
  has: "function registerTee("
  says: "the portal's TEE registration goes through the attestation check"
  for: [what]
- id: "assert-active"
  source: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  file: "src/core/OxidePortal.sol"
  line: 797
  has: "function _assertTeeActive(address _tee) internal view {"
  says: "a withdrawal's recovered signer must be an admitted TEE key"
  for: [what, evidence-2]
- id: "withdraw-recover"
  source: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  file: "src/core/OxidePortal.sol"
  line: 835
  has: "address signer = ECDSA.recover(finalDigest, _teeSignature);"
  says: "a withdrawal is released once an admitted TEE key's signature over it checks out"
  for: [what, evidence-2, justification]
- id: "underlying"
  call: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  fn: "UNDERLYING()(address)"
  is: "0x6440f144b7e50d6a8439336510312d2f54beb01d"
  says: "the token the portal escrows"
  for: [notes]
- id: "owner"
  call: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  fn: "owner()(address)"
  is: "0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601"
  says: "the portal's owner"
  for: [notes, justification]
- id: "immutable-trust"
  source: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  file: "src/core/OxidePortal.sol"
  lines: [49, 50]
  has: "ICertManager public immutable TEE_CERT_MANAGER; INitroValidator public immutable TEE_NITRO_VALIDATOR;"
  says: "the certificate cache and the attestation validator are immutables, set once at deployment"
  for: [justification, action, notes]
- id: "can-open"
  call: "0xc60361ac37cf7265e58177685e5973458fa7f4ac"
  fn: "initialize(bytes32)()"
  args: ["0x1111111111111111111111111111111111111111111111111111111111111111"]
  from: "0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601"
  is: []
  says: "the owner can still initialize the portal at the block, which opens deposits"
  for:
  - justification
  - notes
sources:
- who: "casparschwa:T-01a25f50-1b78-7271-be26-94dccc8332eb"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26598000: withdrawals need a signature by a TEE key admitted through an AWS Nitro attestation checked with P-384 ECDSA against a pinned root; registerTee is permissionless once the PCR0 is approved; trust root immutable, no owner: PQ-32, MEDIUM like the carded sibling."
  claims: "461b077d17292bc04a57bc3b413dbd6af805392c4f13e58514aa2613381240b4"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: 20 checks pass; withdrawals and freeze refunds still need an admitted TEE signature, the Nitro trust contracts are immutable, and the owner can still initialize."
  claims: "4a58525685d899f048eba1d2d4a8d75a212221087f9345a73c9db218ab278925"
related: []
---

## What happens

This bridge pays withdrawals only on a TEE key admitted through an AWS Nitro attestation, checked with P-384 ECDSA against a pinned root. A quantum attacker forging that root can attest its own signer and drain what is escrowed here.

## Evidence

- [CertManager](https://etherscan.io/address/0xafaaa111eebd49036086fee300d7e27b68410e1d#code) chains every certificate to a pinned AWS root with ECDSA P-384, and [NitroValidator](https://etherscan.io/address/0xa11aa452ea40587ceb1b83fda07a17860f8faf76#code) checks the enclave's attestation the same way.
- [Withdrawals](https://etherscan.io/address/0xc60361ac37cf7265e58177685e5973458fa7f4ac#code) recover the signer of a TEE signature and require it to be an admitted key before releasing funds.

## Reviewer notes

### Mechanism

registerTee (TEERegistrationLib.sol:193) asks the NitroValidator 0xa11aa452 to parse the CBOR attestation, chain its certificates through the CertManager 0xafaaa111 up to AWS's pinned root (all ECDSA over NIST P-384) and check the document's COSE signature the same way. Once the owner has approved the enclave measurement (PCR0), the attested key becomes a TEE binding. Withdrawals recover an ECDSA signer and require it to be bound (_assertTeeActive, OxidePortal.sol:797). TEE_CERT_MANAGER and TEE_NITRO_VALIDATOR are immutables. A quantum computer that recovers AWS's root or an intermediate P-384 key signs an attestation naming its own key, with any measurement the portal approved, and then signs withdrawals. The portal was never initialized, but its owner still can (check can-open), and deposits then come in. Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does.

### Checks

- eth_getCode at block 26,598,000: 20,631 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,598,000: 0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601
- Sourcify/Blockscout for 0xc60361ac37cf7265e58177685e5973458fa7f4ac: verified, name OxidePortal
- value at block 26,598,000: 0.00 ETH + 0 priced tokens = $0

- Same code as the confirmed card oxideportal-df410ad4-tee-nitro-attestation; this is another OxidePortal deployment, found by the scan of #1140 (P-384 constants in runtime code, then the contracts that embed the CertManager and NitroValidator addresses).
- The owner at the block is 0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601 (owner check); the certificate cache and the validator are immutables (immutable-trust), so no owner action replaces them.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: judgment written for issue #1140.
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.
