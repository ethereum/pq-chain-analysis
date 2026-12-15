---
id: offchainresolver-45f7ed7d-rotate-signer-before-migrating
format: 2
title: ENS offchain resolver refuses answers once its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a listed key's account takes real code, and the owner can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45f7ed7d05c563d408898a80d9c705cc3328d2ef'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x45f7ed7d05c563d408898a80d9c705cc3328d2ef#code
  copies: 2
  family: 30f5009c4183a000a1e89f78db77ca9d
  upgradeable: 'no'
  admin: '0xbcd6de065fd7e889e3ec86aa2d2780d7553ab3cc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add the gateway's new signing key with addSigners before a listed signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x45f7ed7d05c563d408898a80d9c705cc3328d2ef'
  file: contracts/SignatureVerifier.sol
  line: 49
  has: address signer = ECDSA.recover(
  says: the gateway's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x45f7ed7d05c563d408898a80d9c705cc3328d2ef'
  file: contracts/OffchainResolver.sol
  line: 158
  has: 'require(signers[signer], ''SignatureVerifier: Invalid sigature'');'
  says: resolveWithProof returns the answer only if the recovered key is a listed signer
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x45f7ed7d05c563d408898a80d9c705cc3328d2ef'
  file: contracts/OffchainResolver.sol
  lines:
  - 85
  - 90
  has: function addSigners(address[] memory _signers) external onlyOwner {
  says: the owner adds signer keys with addSigners
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x45f7ed7d05c563d408898a80d9c705cc3328d2ef'
  file: contracts/OffchainResolver.sol
  lines:
  - 92
  - 100
  has: function removeSigners(address[] memory _signers) external onlyOwner {
  says: the owner removes signer keys with removeSigners
  for:
  - evidence-2
- id: owner
  call: '0x45f7ed7d05c563d408898a80d9c705cc3328d2ef'
  fn: owner()(address)
  is: '0xbcd6de065fd7e889e3ec86aa2d2780d7553ab3cc'
  says: the owner that can add and remove signer keys
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0xbcd6de065fd7e889e3ec86aa2d2780d7553ab3cc'
  is: empty
  says: the owner is an account without code, a live key
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x45f7ed7d05c563d408898a80d9c705cc3328d2ef'
  fn: signers(address)(bool)
  args:
  - '0x300ade3df46e3531004f9c0e19edea62be3f67f2'
  is: true
  says: the key listed at deployment is still a listed signer
  for:
  - evidence-2
- id: deploy-log
  logs: '0x45f7ed7d05c563d408898a80d9c705cc3328d2ef'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 16641082
  to: 16641082
  count: 1
  has: 300ade3df46e3531004f9c0e19edea62be3f67f2
  says: the constructor's NewSigners event listed 0x300ade3d...67f2
  for:
  - evidence-2
- id: res
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x4bcec6379f68b007d2ff8eeedd040525dbeb2f9eb2869e521f7d380e80b56d29'
  is: '0x45f7ed7d05c563d408898a80d9c705cc3328d2ef'
  says: the ENS registry names this address as resolver of beta-addr.dm3.eth
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-45f7ed7d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ENS OffchainResolver (dm3 gateway): resolveWithProof accepts only an ECDSA signature from a listed
    signer (deployment key still listed, code-less); owner (live) can rotate with addSigners/removeSigners; a name
    still points to it. Migration notice, INFORMATIONAL (was LOW); candidate, later signers and other names unknown.
    Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Source and checks hold: resolveWithProof (OffchainResolver.sol:158) needs ECDSA.recover (SignatureVerifier.sol:49) to give a signer listed in signers; the owner, a live EOA, can addSigners. No 1271 path or other twin. Resolver live in ENS."
  claims: "d988885c9020bffa55824994351387c3431f03ea4b8ca375ed759b43ac2c062e"
related: []
---

## What happens

This ENS resolver accepts an offchain answer only if ECDSA recovers a key its owner listed. If a listed key's account takes real code, answers it signs are refused; an EIP-7702 delegation keeps working. beta-addr.dm3.eth names this resolver.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x45f7ed7d05c563d408898a80d9c705cc3328d2ef#code) recovers the gateway's signature with ECDSA and requires a listed signer.
- The [owner](https://etherscan.io/address/0xbcd6de065fd7e889e3ec86aa2d2780d7553ab3cc) adds and removes keys; one key was [listed at deployment](https://etherscan.io/tx/0x840d5ff7284711a4432fdf8a275c7eb137932d16dd49b4a2b4b79304a9b1fa2a).

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup pointing clients to the stored gateway URL (a dm3 beta Heroku URL at the block). resolveWithProof (OffchainResolver.sol lines 149-160) calls SignatureVerifier.verify, which decodes (result, expires, sig), hashes this address, expires, the request and the result, and recovers the signer with OpenZeppelin ECDSA.recover (SignatureVerifier.sol line 49; the ecrecover built-in with all gas). It then requires signers[signer] (line 158). Under EIP-8151 a listed key whose account has real code recovers nothing and its answers fail. addSigners and removeSigners (lines 85-100) are onlyOwner; the owner 0xbcd6...b3cc is an account without code with nonce 100. The constructor listed 0x300ade3d...67f2 (NewSigners log in the deployment transaction at block 16,641,082), still listed at the block, an account without code and nonce 0. The ENS registry names this address the resolver of beta-addr.dm3.eth, whose registry owner is the same owner; dm3.eth is registered (not available) at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path or code-size branch for signers: resolveWithProof has none (OffchainResolver.sol lines 149-160).
- Ruled out: a direct path without a signature: resolveWithProof is the only way to return an answer, and it requires a listed signer.
- Ruled out: a break under EIP-8151 with nobody migrating: the recovery is the ecrecover built-in with all gas, no fixed amount; the dossier lists no replays.
- Ruled out: a path closed for good: the owner is a live account without code that can add signers and change the URL, and beta-addr.dm3.eth still names this resolver.
- Ruled out: an unused address: not a proxy implementation; it was configured with its own owner, URL and signer, and an ENS name points at it.
- Ruled out: value: the resolver is view-only and holds no funds; whose is left empty.

### Questions

- Did the owner list any signer other than 0x300ade3df46e3531004f9c0e19edea62be3f67f2 after deployment? Only this address's NewSigners and SignerRemoved logs from block 16,641,082 show it.
- Does any ENS name other than beta-addr.dm3.eth name this resolver at block 26,438,999? Only the registry's NewResolver logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
