---
id: contract-1b3228b1-tee-tpm-attestation
format: 2
title: TPM attestation gate admits a prover on a forged Google RSA root certificate
status: confirmed
severity: MEDIUM
justification: The gate admits TEE provers on Google's RSA-rooted TPM chain; a real fix needs Google's PQ roots plus contract changes
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1b3228b15f34d1e08181c5740a9475226e5c465b"
  name:
  project:
  label:
  code: decompiled
  code_url: code/b1238e41ec64f5573a264804c54808261a688eac4d25e87304e7601a4eb24c68.sol
  proxy_of: "0xe0e862f25d6209d48164a4f0da7ea624152e7432"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb083baa19681eefad1ce0a0d90b887f00948fbc3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 20
  last: 2026-12-01
impact: funds-loss
action: Re-pin the TPM root and swap the quote verifiers once Google and Intel issue post-quantum certificate chains.
evidence_level: bytecode
primitive: rsa
checks:
- id: proxy-code
  code: "0x1b3228b15f34d1e08181c5740a9475226e5c465b"
  is: contract
  bytes: 184
  says: the proxy is a thin 184-byte contract that holds no logic
  for: [what]
- id: impl-slot
  storage: "0x1b3228b15f34d1e08181c5740a9475226e5c465b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xe0e862f25d6209d48164a4f0da7ea624152e7432"
  says: the standard EIP-1967 implementation slot holds the unverified gate logic
  for: [what, proxy_of]
- id: gate-owner
  call: "0x1b3228b15f34d1e08181c5740a9475226e5c465b"
  fn: owner()(address)
  is: "0xb083baa19681eefad1ce0a0d90b887f00948fbc3"
  says: one owner key controls the gate
  for: [justification, admin, evidence-3]
- id: owner-nonce
  nonce: "0xb083baa19681eefad1ce0a0d90b887f00948fbc3"
  is: 9
  says: the owner key has sent nine transactions, so it is live
  for: [justification, evidence-3]
- id: dcap-dep
  call: "0x1b3228b15f34d1e08181c5740a9475226e5c465b"
  fn: dcapAttestation()(address)
  is: "0x0387ab2edab2a138a43437e36af63689bb7030f4"
  says: the gate's Intel DCAP quote verifier
  for: [what]
- id: tpm-dep
  call: "0x1b3228b15f34d1e08181c5740a9475226e5c465b"
  fn: tpmAttestation()(address)
  is: "0x8efe171739157aed847415714d1069764f8bb4f7"
  says: the gate's TPM attestation verifier, the contract that pins the root
  for: [what]
- id: snp-dep
  call: "0x1b3228b15f34d1e08181c5740a9475226e5c465b"
  fn: snpAttestation()(address)
  is: "0x000000000000000000000000000000000000dead"
  says: the AMD SEV-SNP verifier slot is disabled
  for: [notes]
- id: entry
  selector: "0xe0e862f25d6209d48164a4f0da7ea624152e7432"
  fn: verifyAttestationAndGetMeasurementHash(uint8,uint8,uint8,bytes,(bytes,bytes,(uint256,bytes32,bytes32[],uint256[],bool)[],bytes,bytes,bytes[]))
  says: the gate's entry takes a TEE report and returns its measurement hash
  for: [what]
- id: tpm-quote-fn
  selector: "0xe0e862f25d6209d48164a4f0da7ea624152e7432"
  fn: verifyTpmQuote(bytes,bytes,bytes[])
  says: the gate forwards a TPM quote, its signature and its certificate chain
  for: [what, evidence-2]
- id: pcr-fn
  selector: "0xe0e862f25d6209d48164a4f0da7ea624152e7432"
  fn: checkPcrMeasurements(bytes,(uint256,bytes32,bytes32[],uint256[],bool)[])
  says: the gate checks the report's PCR measurements
  for: [what]
- id: final-hash-fn
  selector: "0xe0e862f25d6209d48164a4f0da7ea624152e7432"
  fn: toFinalMeasurement((uint256,bytes32,bytes32[],uint256[],bool)[])
  says: the verifier computes the final measurement hash the gate returns
  for: [what]
- id: update-deps
  selector: "0xe0e862f25d6209d48164a4f0da7ea624152e7432"
  fn: updateDependencies(address,address,address)
  says: an owner-only function can swap all three verifiers without an upgrade
  for: [justification, action, evidence-3]
- id: upgrade
  selector: "0xe0e862f25d6209d48164a4f0da7ea624152e7432"
  fn: upgradeTo(address)
  says: the gate logic is UUPS-upgradeable
  for: [justification, upgradeable, evidence-3]
- id: dcap-call
  bytecode: "0xe0e862f25d6209d48164a4f0da7ea624152e7432"
  has: "0x631c6c240560e11b"
  says: the gate computes selector 0x38d8480a verifyAndAttestOnChain(bytes) as a shifted constant, for its call to the DCAP verifier
  for: [what, evidence-2]
- id: pinned-root
  call: "0x8efe171739157aed847415714d1069764f8bb4f7"
  fn: verifiedCA(bytes32)(bool)
  args: ["0x34819dc9e0ba50b51d5db55436c6a1c87e0e1105774e2b65ca8a1321986493e8"]
  is: true
  says: the TPM verifier trusts the keccak256 of Google's EK/AK CA Root certificate
  for: [what, evidence-1]
- id: tpm-owner
  call: "0x8efe171739157aed847415714d1069764f8bb4f7"
  fn: owner()(address)
  is: "0xdd0ea8f770ce80e49fd51951185f55048f200217"
  says: the account that pinned the root through addCA, which is owner-only
  for: [notes, evidence-3]
- id: addca-tx
  tx: "0x66c9d5a314f914a944606f8a1b4401ad18ad936c6ef9d977d77ea321949c9c61"
  to: "0x8efe171739157aed847415714d1069764f8bb4f7"
  ok: true
  says: the transaction that pinned the root, sent by the verifier's owner
  for: [evidence-3]
- id: addca-logs
  logs: "0x8efe171739157aed847415714d1069764f8bb4f7"
  topic: "0xd461c913fce314baf01ff0a42420ced03018026a298b95ad3ec46f4604ec451c"
  from: 26089860
  count: 1
  says: exactly one root CA certificate has ever been pinned, and none removed
  for: [evidence-1]
- id: quote-verified-logs
  logs: "0x8efe171739157aed847415714d1069764f8bb4f7"
  topic: "0x2c17d3d94d8af4f1c0c204587ea9a4b36d46e7de6c5cd7a60789cfee51d2f54b"
  from: 26091663
  count: 18
  says: 18 TPM quotes have been verified between the first attestation and the pinned block
  for: [what, evidence-2]
- id: relay-tx
  tx: "0xb3114fa97f5d0c94f273afeb5fdc2ffbcd49e175e38595814bbdcbd042eef3b5"
  to: "0xd7259ac28bfbc26555a5cbafac117af20fe0233b"
  ok: true
  says: a prover's attestation submitted through the messenger that calls this gate succeeded
  for: [evidence-2]
- id: messenger-verifier
  call: "0xd7259ac28bfbc26555a5cbafac117af20fe0233b"
  fn: verifier()(address)
  is: "0x1b3228b15f34d1e08181c5740a9475226e5c465b"
  says: the messenger routes every attestation through this gate
  for: [what, evidence-2]
- id: tpm-ak-from-chain
  source: "0x8efe171739157aed847415714d1069764f8bb4f7"
  file: src/TpmAttestation.sol
  line: 81
  has: CertPubkey memory akPub = verifyCertChain(akCertchain);
  says: the key that signs the quote must come from a verified certificate chain
  for: [what, evidence-1]
- id: quote-sig
  source: "0x8efe171739157aed847415714d1069764f8bb4f7"
  file: src/TpmAttestation.sol
  lines: [306, 307]
  has: "address verifier = sigAlgo.scheme == TPMConstants.TPM_ALG_ECDSA ? p256 : address(0); bool result = akPub.verifySignature(sigAlgo, tpmQuote, sig, verifier);"
  says: the attestation key signs the quote, RSA or P-256 according to its key
  for: [what]
- id: sig-event
  source: "0x8efe171739157aed847415714d1069764f8bb4f7"
  file: src/TpmAttestation.sol
  line: 267
  has: emit TpmSignatureVerified(keccak256(tpmQuote));
  says: one event is emitted per verified quote, the 18 counted on chain
  for: [evidence-2]
- id: addca
  source: "0x8efe171739157aed847415714d1069764f8bb4f7"
  file: src/bases/CertChainRegistry.sol
  lines: [92, 101]
  has: function addCA(bytes calldata ca) public override onlyOwner { bytes32 key = keccak256(ca); _verifyCertificateConstraints(ca, false, 0); _requireCertificateNotRevoked(ca, _computeRevocationScope(ca)); CertPubkey memory issuer = LibX509.getPubkey(ca); bool result = verifyCertSignature(ca, issuer); require(result, InvalidSignature()); verifiedCA[key] = true; emit AddCA(ca);
  says: only the owner can pin a root certificate, by the keccak256 of its DER bytes
  for: [evidence-1, evidence-3]
- id: chain-root-check
  source: "0x8efe171739157aed847415714d1069764f8bb4f7"
  file: src/bases/CertChainRegistry.sol
  lines: [385, 391]
  has: function verifyCertChain(bytes[] calldata certs) public returns (CertPubkey memory) { uint256 certLen = certs.length; require(certLen > 0 && certLen < 5, InvalidCertChainLength()); bytes32[] memory bindingHashes = LibX509.getCertChainHashes(certs); if (!verifiedCA[bindingHashes[bindingHashes.length - 1]]) { revert RootCaNotAtEndOfChain();
  says: a chain is accepted only when its last certificate's hash is a pinned root
  for: [evidence-1]
- id: rsa-branch
  source: "0x8efe171739157aed847415714d1069764f8bb4f7"
  file: src/lib/LibX509Verify.sol
  lines: [69, 78]
  has: if (key.algo == TPMConstants.TPM_ALG_RSA) { if (sigAlgo.scheme == TPMConstants.TPM_ALG_RSASSA) { // Extract RSA public key parameters (bytes memory n, bytes memory e) = key.rsa(); // Validate signature length matches modulus size require(signature.length == n.length, RsaSignatureSizeMismatchModulusSize()); // RSASSA (PKCS#1 v1.5) verification return RSA.pkcs1Sha256(digest, signature, e, n);
  says: a certificate signed by an RSA key is checked with PKCS#1 v1.5 over SHA-256, modular exponentiation
  for: [evidence-1]
- id: p256-branch
  source: "0x8efe171739157aed847415714d1069764f8bb4f7"
  file: src/lib/LibX509Verify.sol
  lines: [80, 90]
  has: "} else if (key.algo == TPMConstants.TPM_ALG_ECC) { // Validate signature scheme is ECDSA if (sigAlgo.scheme == TPMConstants.TPM_ALG_ECDSA && key.params == TPMConstants.TPM_ECC_NIST_P256) { // Decode DER-encoded ECDSA signature into r and s components (bytes32 r, bytes32 s) = LibX509.decodeEcdsaSignature(signature); // Extract P-256 public key coordinates (bytes32 x, bytes32 y) = key.ecP256(); // Verify ECDSA signature using P256 verifier return ecdsaVerify(ecdsaP256Verifier, digest, r, s, x, y);"
  says: a P-256 key's signature is checked through the p256 verifier, as the attestation key's own signature is
  for: [what, notes]
- id: messenger-impl
  storage: "0xd7259ac28bfbc26555a5cbafac117af20fe0233b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x6a40efe72c9d51188604b4d83724fd3baf7d3589"
  says: the messenger is a proxy too, to an implementation that is not verified
  for: [notes]
- id: messenger-owner
  call: "0xd7259ac28bfbc26555a5cbafac117af20fe0233b"
  fn: owner()(address)
  is: "0xb083baa19681eefad1ce0a0d90b887f00948fbc3"
  says: the same owner key controls the messenger
  for: [notes]
- id: factory-version
  call: "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a"
  fn: version()(string)
  is: "1.4.0-unifi.4"
  says: the caller that verifies each attestation is a versioned dispute game factory
  for: [what, notes]
- id: factory-games
  call: "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a"
  fn: gameCount()(uint256)
  is: 4630
  says: the factory has created 4,630 dispute games
  for: [what]
- id: factory-game-impl
  call: "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a"
  fn: gameImpls(uint32)(address)
  args: [1]
  is: "0xb705b56b218a4f9d72f521f00d01e0efbb38e8d6"
  says: game type 1 runs an implementation whose selectors are Optimism's fault dispute game's, plus a TEE resolution entry point
  for: [what, notes]
- id: game-resolved
  call: "0x18f474494748a9204d83eed2e00f9e5b9836e706"
  fn: status()(uint8)
  is: 2
  says: the latest game is resolved for its proposer in the block it was created (resolvedAt equals createdAt)
  for: [what, evidence-2]
- id: registry-bound
  call: "0xc2f54e8afd73ff506e86e57402331c479b556843"
  fn: disputeGameFactory()(address)
  is: "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a"
  says: the anchor-state registry that decides which game roots are final is bound to this factory
  for: [what, whose]
- id: game-final
  call: "0xc2f54e8afd73ff506e86e57402331c479b556843"
  fn: isGameFinalized(address)(bool)
  args: ["0x18f474494748a9204d83eed2e00f9e5b9836e706"]
  is: true
  says: the registry reports that game's root claim final
  for: [what, evidence-2]
sources:
- who: "parithosh:01a25aa1-74eb"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25d61-1e56-72e4-bef2-9c8d7d98af13, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TpmAttestation takes an AK only from a chain ending at the pinned root (CertChainRegistry 385-391) and checks RSA links (LibX509Verify 69-78); one AddCA log; 18 quotes"
  claims: "8b53e1ce0fd6377f71539ece2d340bf3b832db6b12b8997bf886b5d8f6858685"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node at block 26,588,000 pass, the header facts match the tool, and every claim in What happens, Evidence and the notes is backed: the RSA-4096 chain pinning (source lines 385-391, 92-101), the gate's decompile, and the downstream games (factory version, 4,630 games, game type 1, its latest game resolved in the block it was created, the anchor-state registry bound to the factory and reporting it final). The entry stays a candidate only on the RSA-4096 category question, which is an owners' call and is correctly left under Questions with no rating attached to it."
  claims: "e1d9e3a0630e1a7e82299aa8487ecd00faa6a8f5ce22dfd228f15fdec85ec766"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fix is the gate's one owner key (0xb083baa1, 9 txs): updateDependencies swaps the verifiers, upgradeTo changes the code, once Google and Intel have post-quantum chains. MEDIUM fits."
  claims: "39e249fe2f99bf4bf1a7eaee2a3d3859334f4babe45ff2f5e105db191ce35778"
related: []
---

## What happens

This gate returns the measurement hash that admits a TEE prover, after checking an Intel TDX quote and a TPM attestation whose Google root certificate the verifier pins. Whoever forges that root vouches for any prover, and the prover's dispute game settles the rollup's state root.

## Evidence

- [TpmAttestation](https://etherscan.io/address/0x8efe171739157aed847415714d1069764f8bb4f7#code) accepts a chain only when its last certificate is the pinned root, Google's RSA-4096 EK/AK CA, pinned by its owner with `addCA` ([onlyOwner](https://etherscan.io/tx/0x66c9d5a314f914a944606f8a1b4401ad18ad936c6ef9d977d77ea321949c9c61)).
- The [decompiled gate](code/b1238e41ec64f5573a264804c54808261a688eac4d25e87304e7601a4eb24c68.sol) sends the TPM quote, signature and chain to that verifier and the TDX report to Intel's DCAP one, returning a measurement hash; [a prover's attestation](https://etherscan.io/tx/0xb3114fa97f5d0c94f273afeb5fdc2ffbcd49e175e38595814bbdcbd042eef3b5) produced the 18th on chain.
- The hash admits a prover's game on [the factory](https://etherscan.io/address/0x4890dcAA8C59e102390eD6196aCAF9968f6bd20a#readProxyContract): its latest game resolved to the root its proposer posted in the same second, and [its registry](https://etherscan.io/address/0xc2F54e8afd73fF506e86E57402331c479B556843#readProxyContract) calls that root final.

## Reviewer notes

### Mechanism

EIP-1967 proxy over the unverified 0xe0e862f2… (heimdall decompile, linked): verifyTpmQuote, checkPcrMeasurements, toFinalMeasurement, owner-gated updateDependencies and UUPS upgradeTo; the DCAP call is verifyAndAttestOnChain(bytes).

An AK key is accepted only from verifyCertChain (TpmAttestation.sol:81): the chain's last certificate's keccak256(DER) must be pinned in verifiedCA (CertChainRegistry.sol:385-391), owner addCA only (92-101). One root was pinned: Google LLC's "EK/AK CA Root", RSA-4096, self-signed, CA:TRUE. RSA links check by pkcs1Sha256 modular exponentiation (LibX509Verify.sol:69-78), P-256 by the p256 verifier (80-90). The sample chain is sha256WithRSAEncryption at every link: a P-256 AK leaf with OU "puffer-unifi-mainnet-p", an RSA-4096 intermediate, that root.

Holding the root's key, sign a chain for your own AK key over any quote and measurements; the gate returns the hash its caller expects. The messenger is the verifier of the dispute games on 0x4890dcaa (version 1.4.0-unifi.4, 4,630 games; game type 1 is Optimism's fault game 0xb705b56b… with a TEE resolution entry point). Its latest game 0x18f47449… resolved in the second it was created to the root its proposer 0x37c728c1… posted, and the anchor-state registry 0xc2f54e8a…, whose disputeGameFactory is this factory, reports that root final. A root claim is the L2 root a withdrawal is proven against, so an admitted prover settles the rollup's state. One key 0xb083baa1… owns the messenger, the gate and the factory's admin.

### Checks

- Category: the card shows its pattern's category, as AGENTS.md sets it for every card, so the RSA key's size doesn't change it.
- heimdall decompile (runtime keccak 0xb1238e41…); state and the sample trace at block 26,588,000; openssl read the root and the chain, byte-identical to the pinned DER (a verifyCertChain replay stayed in session notes).
- Ruled out: the SNP path (0x…dEaD), other callers (the 18 events are the 18 messenger transactions), a second pinned root (one AddCA log).
- Downstream (2026-12-11, for #1019): the factory's version, game count, game type 1's implementation, its latest game's status and resolvedAt, and the registry's binding and isGameFinalized.

### History

- 2026-12-09: scaffolded at block 26588000 as the #427 lead; two earlier readers stopped without a verdict; judged from the decompile and the TPM verifier's source.
- 2026-12-10: for #960 by casparschwa: an RSA vendor chain is PQ-10; team stays empty; downstream open.
- 2026-12-11: for #1019 a non-Claude reader answered the downstream question: the games the messenger admits resolve at once and the registry finalises them, which is the rollup state withdrawals are proven against, so whose became users. MEDIUM keeps: repin plus upgrade is one operator's act, not the CRITICAL case of a verification nobody can change.
- 2026-12-29: the category question is closed: a card's category is its pattern's (AGENTS.md) (#6034).
