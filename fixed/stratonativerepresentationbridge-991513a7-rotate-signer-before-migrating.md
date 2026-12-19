---
id: stratonativerepresentationbridge-991513a7-rotate-signer-before-migrating
format: 2
title: "Strato bridge: replace the signer before its account moves to real code"
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and an admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  name: "StratoNativeRepresentationBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x991513a7fb8793fc75955821bbef488f0aa0712f#code
  proxy_of: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x95b47c329286128d9ee628770b13dd4d795cbf55"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before a signer's account moves to real code, use setAttestationSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  line: 260
  has: "address signer = digest.recover(signatures[i]);"
  says: each attestation signature is recovered with ECDSA and must come from an enabled signer
  for: [what, evidence-1, justification]
- id: mint-guard
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  line: 170
  has: ") external onlyRole(MINT_EXECUTOR_ROLE) whenNotPaused whenMintsNotPaused {"
  says: the mint path is callable only by a mint executor
  for: [what, evidence-1]
- id: mint
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  line: 177
  has: "StratoNativeRepresentationToken(attestation.representationToken).mint("
  says: the path mints representation tokens to the attestation's recipient
  for: [what]
- id: no-1271
  bytecode: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what, justification]
- id: no-1271-legacy
  bytecode: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what]
- id: rotate
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  lines: [374, 378]
  has: "function setAttestationSigner("
  says: setAttestationSigner enables or disables a signer key
  for: [evidence-2, justification, action]
- id: rotate-role
  call: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x4110599d2acaa482abb1463b9950b5376506e9043f0ab8ec962aec422695559f", "0x95b47c329286128d9ee628770b13dd4d795cbf55"]
  is: true
  says: Safe 0x95b4…bf55 holds the attestation admin role that setAttestationSigner needs
  for: [evidence-2, action, admin]
- id: upgrade
  source: "0x92008b210e3d5e03370e5d372843a6439196d37f"
  file: contracts/bridge/StratoNativeRepresentationBridge.sol
  line: 446
  has: "function _authorizeUpgrade(address) internal override onlyRole(UPGRADER_ROLE) {}"
  says: upgrades need the upgrader role, so the implementation is upgradeable
  for: [upgradeable, notes]
- id: threshold
  call: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  fn: attestationThreshold()(uint8)
  is: 1
  says: one attestation signature is enough
  for: [what, evidence-3]
- id: signer-set
  call: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  fn: attestationSigners(address)(bool)
  args: ["0x0a4d939b37502cfbef11dca592c005b9753515a1"]
  is: true
  says: the signer list holds one enabled key, 0x0a4d…15a1
  for: [what, evidence-3, justification]
- id: signer-key
  code: "0x0a4d939b37502cfbef11dca592c005b9753515a1"
  is: empty
  says: the signer key's account has no code today
  for: [evidence-3, action, justification]
- id: signer-fresh
  nonce: "0x0a4d939b37502cfbef11dca592c005b9753515a1"
  is: 0
  says: the signer key has never sent a transaction
  for: [evidence-3]
- id: mint-role
  call: "0x991513a7fb8793fc75955821bbef488f0aa0712f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0e2c8d3d0c799879e89202bcf76344a42c099a15051a57a3db48ed0284ab6517", "0x8c458f866e603335ef179a63a2528f357732f5d5"]
  is: true
  says: Safe 0x8c45…f5d5 holds the mint executor role, so the path is live
  for: [what]
sources:
- who: "skylenet:T-01a26094-4d8b-74e3-ae7d-ebc385cc893d"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks re-ran ok at block 26,438,999: the proxy recovers ECDSA attestations from one enabled keyless signer, and setAttestationSigner under the attestation admin role replaces it."
  claims: "fe2d10631218795b430df7f36ed96db64ee4b97816fe6715a5e232bf8b17d689"
related: []
---

## What happens

The proxy runs a bridge that mints representation tokens when a mint executor submits an attestation the enabled
signer keys signed. If a signer's account takes real code its signatures are refused; a delegated account still
recovers. An attestation admin can enable another signer first.

## Evidence

- The [verified source](https://etherscan.io/address/0x92008b210e3d5e03370e5d372843a6439196d37f#code) recovers each
  attestation signature with ECDSA and requires an enabled signer key.
- [setAttestationSigner](https://etherscan.io/address/0x92008b210e3d5e03370e5d372843a6439196d37f#code) enables
  another signer; only an attestation admin can call it.
- At block 26,438,999 the [bridge](https://etherscan.io/address/0x991513a7fb8793fc75955821bbef488f0aa0712f) takes one
  signature from one enabled signer key with no code.

## Reviewer notes

### Mechanism

`mintRepresentationWithAttestation` (proxy) is `onlyRole(MINT_EXECUTOR_ROLE)`, `whenNotPaused whenMintsNotPaused`,
then `_validateMintAttestation` (route active for the strato token, `stratoToRepresentation` set, deadline within
`maxAttestationValiditySeconds`, 7 days) and `_verifyAttestationSignatures`: each signature is recovered with ECDSA
(line 260), the signer must be in `attestationSigners` and strictly increasing, and the count must reach
`attestationThreshold`; then the representation token mints to the recipient (line 177). Under EIP-8151 the recovery
returns no address for an account with real code, so the call reverts; an EIP-7702 delegation still recovers.
`setAttestationSigner` (line 374, `onlyRole(ATTESTATION_ADMIN_ROLE)`) writes the list; `setAttestationThreshold`
sets the count. At block 26,438,999: threshold 1, one enabled signer 0x0a4d939b…15a1 (no code, nonce 0, it signed
the study's replayed transactions), `MINT_EXECUTOR_ROLE` held by Safe 0x8c458f86…f5d5, `ATTESTATION_ADMIN_ROLE` and
`UPGRADER_ROLE` held by Safe 0x95b47c32…bf55, which upgrades UUPS-style through the proxy.

### Checks

- Header facts read at block 26,438,999 through an EIP-1967 proxy: the implementation slot names 0x92008b21…d37f,
  the Initializable slot is 1, admin and beacon slots are empty; the proxy is a ~170-byte ERC1967Proxy, verified on
  Sourcify.
- The implementation's own Initializable slot is 0xffffffffffffffff (constructor `_disableInitializers`) and its
  EIP-1967 slot is empty, so the removed implementation card's not-affected reading holds at that address.
- Ruled out: an ERC-1271 or code-testing path for a signer with code — neither `isValidSignature` selector is in the
  code and every recovery goes through `digest.recover`.
- Role hashes recomputed from the source's `keccak256` constants.
- This entry carries the finding of the removed card
  findings/stratonativerepresentationbridge-92008b21-rotate-signer-before-migrating.md at the address users call
  (#1262 second reading, #1317). One address runs this implementation (the study's data); no other proxy.
- The proxy holds nothing; its transaction count not established here.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-10: reported by the second reading on #1262, which found the implementation card describes an address not
  in use; moved to the proxy here.
