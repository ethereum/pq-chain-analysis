---
id: teeproverregistry-1af2a7e5-tee-prover-nitro-attestation
format: 2
title: TEE prover registry admits signers through AWS Nitro's P-384 chain
status: confirmed
severity: MEDIUM
justification: "A forged Nitro attestation can admit a TEE prover for Base withdrawals; fixing it takes an upgrade, not a setting"
category: quantum-exposure
pattern: PQ-32
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  name: "TEEProverRegistry"
  project: base
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa#code
  proxy_of: "0x1d8728cabc8bc022005dd08d02a749b8a32af440"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0475cbcaebd9ce8afa5025828d5b98dfb67e059e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Plan an upgrade so no prover key is admitted on a P-384 Nitro attestation alone: a post-quantum attestation, or ZK-only games"
evidence_level: source
checks:
- id: "nitro-validator"
  call: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  fn: "NITRO_VALIDATOR()(address)"
  is: "0x47c1ab20fac92c789d9e5708d06641c79b03c460"
  says: "the registry's AWS Nitro attestation validator"
  for: [what, evidence-1]
- id: "validate"
  source: "0x1d8728cabc8bc022005dd08d02a749b8a32af440"
  file: "src/L1/proofs/tee/TEEProverRegistry.sol"
  line: 164
  has: "INitroValidator.Ptrs memory ptrs = NITRO_VALIDATOR.validateAttestationWithHints(tbs, signature, hints);"
  says: "registerSigner admits a signer only through the Nitro attestation check"
  for: [what, evidence-1]
- id: "register"
  source: "0x1d8728cabc8bc022005dd08d02a749b8a32af440"
  file: "src/L1/proofs/tee/TEEProverRegistry.sol"
  lines: [187, 189]
  has: "address enclaveAddress = address(uint160(uint256(publicKeyHash))); isRegisteredSigner[enclaveAddress] = true;"
  says: "the key named in the attestation becomes a registered signer"
  for: [what, evidence-2]
- id: "root-ca"
  source: "0x7227d8c477cd0a9ec1446a19b1fcf940ba3fba17"
  file: "src/CertManager.sol"
  line: 41
  has: "bytes32 public constant ROOT_CA_CERT_HASH = 0x311d96fcd5c5e0ccf72ef548e2ea7d4c0cd53ad7c4cc49e67471aed41d61f185;"
  says: "the certificate cache pins AWS Nitro's root CA certificate"
  for: [what]
- id: "attestation-sig"
  source: "0x47c1ab20fac92c789d9e5708d06641c79b03c460"
  file: "src/NitroValidator.sol"
  lines: [164, 166]
  has: "p384Verifier.verifyP384SignatureWithHints(hash, signature, leafCert.pubKey, attestationSigHints),"
  says: "the attestation is checked with P-384 ECDSA against the chain's leaf key"
  for: [what, evidence-1]
- id: "factory"
  call: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  fn: "DISPUTE_GAME_FACTORY()(address)"
  is: "0x43edb88c4b80fdd2adff2412a7bebf9df42cb40e"
  says: "the dispute game factory whose games consult this registry"
  for: [notes]
- id: "deregister"
  source: "0x1d8728cabc8bc022005dd08d02a749b8a32af440"
  file: "src/L1/proofs/tee/TEEProverRegistry.sol"
  line: 197
  has: "function deregisterSigner(address signer) external onlyOwnerOrManager {"
  says: "the owner or manager can remove a signer"
  for: [notes]
- id: "manager-eoa"
  code: "0xd87488dbb5b6f47cc6c15dd95bb60c83d3031b04"
  is: empty
  says: "the manager, who registers signers, is a key without code"
  for: [what, notes]
- id: "tee-recover"
  source: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  file: "lib/contracts/src/multiproof/tee/TEEVerifier.sol"
  line: 75
  has: "(address signer, ECDSA.RecoverError err) = ECDSA.tryRecover(journal, signature);"
  says: "a TEE proof is an ECDSA signature recovered over the journal"
  for: [notes]
- id: "tee-registered"
  source: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  file: "lib/contracts/src/multiproof/tee/TEEVerifier.sol"
  line: 86
  has: "if (!TEE_PROVER_REGISTRY.isRegisteredSigner(signer)) {"
  says: "a proof signed by any registered signer is accepted"
  for: [what, evidence-2, notes]
- id: "verifier-registry"
  call: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  fn: "TEE_PROVER_REGISTRY()(address)"
  is: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  says: "the TEE verifier reads this registry"
  for: [evidence-2, notes]
- id: "game-impl"
  call: "0x43edb88c4b80fdd2adff2412a7bebf9df42cb40e"
  fn: "gameImpls(uint32)(address)"
  args: [621]
  is: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  says: "game type 621 is played by this AggregateVerifier"
  for: [notes]
- id: "av-tee"
  call: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  fn: "TEE_VERIFIER()(address)"
  is: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  says: "the AggregateVerifier uses this TEE verifier"
  for: [evidence-2, notes]
- id: "threshold"
  source: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  file: "src/L1/proofs/AggregateVerifier.sol"
  line: 87
  has: "uint256 public constant PROOF_THRESHOLD = 1;"
  says: "one proof resolves a game"
  for: [what, justification, notes]
- id: "delay"
  source: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  file: "src/L1/proofs/AggregateVerifier.sol"
  line: 70
  has: "uint64 public constant SLOW_FINALIZATION_DELAY = 5 days;"
  says: "a single-proof game resolves after five days"
  for: [what, notes]
- id: "challenge"
  source: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  file: "src/L1/proofs/AggregateVerifier.sol"
  line: 580
  has: "function challenge("
  says: "anyone may challenge a game with a ZK proof"
  for: [what, notes]
- id: "project"
  source: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  file: "src/L1/proofs/AggregateVerifier.sol"
  line: 94
  has: "Base mainnet"
  says: "the verified source names Base"
  for: [project]
- id: "respected"
  call: "0x49048044d57e1c92a77f79988d21fa8faf74e97e"
  fn: "respectedGameType()(uint32)"
  is: "621"
  says: "Base's portal accepts withdrawals proven against game type 621"
  for: [what, justification, notes]
- id: "portal-asr"
  call: "0x49048044d57e1c92a77f79988d21fa8faf74e97e"
  fn: "anchorStateRegistry()(address)"
  is: "0x909f6cf47ed12f010a796527f562bfc26c7f4e72"
  says: "the portal trusts the anchor state registry of these games"
  for: [notes]
- id: "pa-owner"
  call: "0x0475cbcaebd9ce8afa5025828d5b98dfb67e059e"
  fn: "owner()(address)"
  is: "0x7bb41c3008b3f03fe483b28b8db90e19cf07595c"
  says: "the ProxyAdmin's owner can upgrade the registry"
  for: [justification, action, notes]
- id: "pa-owner-threshold"
  call: "0x7bb41c3008b3f03fe483b28b8db90e19cf07595c"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: "the upgrade key is a 2-of-n Safe"
  for: [notes]
- id: "pa-owner-live"
  call: "0x7bb41c3008b3f03fe483b28b8db90e19cf07595c"
  fn: "nonce()(uint256)"
  is: "24"
  says: "that Safe has executed 24 transactions, so it is live"
  for: [justification, notes]
- id: "factory-owner"
  call: "0x43edb88c4b80fdd2adff2412a7bebf9df42cb40e"
  fn: "owner()(address)"
  is: "0x7bb41c3008b3f03fe483b28b8db90e19cf07595c"
  says: "the same Safe can set a new game implementation"
  for: [action, notes]
sources:
- who: "casparschwa:T-01a25f50-1b78-7271-be26-94dccc8332eb"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerSigner (TEEProverRegistry.sol:164-189) registers the attested key after NitroValidator's P-384 check (certManager 0x7227 pins AWS root); TEEVerifier:86 trusts it; 1 proof, 5-day delay"
  claims: "d424319e16bf3782773744bf53094149a68fca485cb3d42c1cd34e17c0416b81"
related: [teeverifier-1fba0c57-tee-signer-keys]
---

## What happens

This registry admits a TEE prover's key once an AWS Nitro attestation, checked with P-384 ECDSA, names it. A quantum attacker who forges one and has it submitted gets a prover whose single proof can settle Base's withdrawal games after five days, unless someone challenges with a ZK proof.

## Evidence

- [registerSigner](https://etherscan.io/address/0x1d8728cabc8bc022005dd08d02a749b8a32af440#code) admits a key only through the [NitroValidator](https://etherscan.io/address/0x47c1ab20fac92c789d9e5708d06641c79b03c460#code), which checks the attestation with P-384 ECDSA.
- The key the attestation names becomes a [registered signer](https://etherscan.io/address/0x1d8728cabc8bc022005dd08d02a749b8a32af440#code) for the dispute games' TEE proofs.

## Reviewer notes

### Mechanism

registerSigner (owner or manager only) passes the attestation to NITRO_VALIDATOR.validateAttestationWithHints, which walks the cached certificate chain to AWS's pinned root and checks the document's P-384 signature, then registers the address of the attested public key with its PCR0. TEEVerifier checks that PCR0 against the AggregateVerifier's image hash when a proof is submitted.

### Checks

- eth_getCode at block 26,598,000: 1,658 bytes
- EIP-1967 implementation slot at block 26,598,000: 0x1d8728cabc8bc022005dd08d02a749b8a32af440
- EIP-1967 admin slot at block 26,598,000: 0x0475cbcaebd9ce8afa5025828d5b98dfb67e059e
- Sourcify/Blockscout for 0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa: verified, name Proxy
- Sourcify/Blockscout for 0x1d8728cabc8bc022005dd08d02a749b8a32af440: verified, name TEEProverRegistry
- value at block 26,598,000: 0.00 ETH + 0 priced tokens = $0

- Found by the scan of #1140: P-384 constants in runtime code, then the contracts that embed the NitroValidator address, then the EIP-1967 Upgraded log naming the implementation.

- Rated by the quantum-exposure table: (1) a forged attestation admits a prover whose one proof (PROOF_THRESHOLD 1) resolves a game type 621 output root after five days unless a permissionless ZK challenge wins; Base's OptimismPortal (respectedGameType 621) held 936,423.84 ETH at the block, read with eth_getBalance; (2) the fix is an upgrade or a new AggregateVerifier/TEEVerifier deployment, which a live 2-of-2 Safe (ProxyAdmin owner, also the factory's owner) can make; (3) MEDIUM. Not LOW: deregistering signers leaves only the ZK path, itself pre-quantum, so no post-quantum alternative exists today.
- registerSigner still needs the owner (3-of-6 Safe) or the manager (an account without code) to submit the forged attestation; the manager's own key is ECDSA.
- Ruled out here, a card of its own: each registered signer is a secp256k1 key whose full public key is in its registration calldata (tx 0x955d14e2, key at byte 4477; keccak of x||y is the signer 0x14e5…f22c), so a CRQC holder could sign TEE proofs with no new registration. That is an operator-key exposure on the TEEVerifier (0x1fba0c57), not this registry's attestation path.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: judgment written for issue #1140.
- 2026-12-10: reviewed for #1233 by parithosh:01a257b2-46d3 (Claude): the two questions answered below; severity left open.
- 2026-12-10: rated MEDIUM for #1264 by fradamt-agent (Claude): upgrade fix by a live Safe, no post-quantum alternative path; confirmed.
