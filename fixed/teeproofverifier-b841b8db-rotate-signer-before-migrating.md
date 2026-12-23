---
id: teeproofverifier-b841b8db-rotate-signer-before-migrating
format: 2
title: Enclave signing keys must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant now, but works again if its game is restored; the owner can register a new enclave and revoke
  the old one first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  name: TeeProofVerifier
  code: verified
  code_url: https://etherscan.io/address/0xb841b8db4b5a3b802b88809023c24e40945dc163#code
  copies: 2
  family: 12c914015adecd9ecec48062faef182e
  upgradeable: 'no'
  admin: '0x11caa37c9e9da2621bb45af77cb7debee3881d2e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register a new enclave key and revoke the old one before an enclave's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  file: src/dispute/tee/TeeProofVerifier.sol
  line: 161
  has: ECDSA.tryRecover(digest, signature)
  says: verifyBatch recovers the batch signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: regcheck
  source: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  file: src/dispute/tee/TeeProofVerifier.sol
  line: 166
  has: if (enclaveRegisteredGeneration[recovered] != enclaveGeneration) {
  says: the recovered signer must be an enclave registered in the current generation
  for:
  - evidence-1
  - justification
  - what
- id: register
  source: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  file: src/dispute/tee/TeeProofVerifier.sol
  line: 104
  has: function register(bytes calldata seal, AttestationData calldata attestationData) external onlyOwner {
  says: the owner registers enclave keys
  for:
  - action
  - justification
  - what
- id: zk
  source: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  file: src/dispute/tee/TeeProofVerifier.sol
  line: 140
  has: riscZeroVerifier.verify(seal, imageId, journalDigest)
  says: registration requires a proof of the enclave's attestation
  for:
  - notes
- id: revoke
  source: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  file: src/dispute/tee/TeeProofVerifier.sol
  line: 187
  has: function revoke(address enclaveAddress) external onlyOwner {
  says: the owner can revoke an enclave key
  for:
  - action
  - justification
- id: owner
  call: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  fn: owner()(address)
  is: '0x11caa37c9e9da2621bb45af77cb7debee3881d2e'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0x11caa37c9e9da2621bb45af77cb7debee3881d2e'
  is: empty
  says: the owner is a key without code
  for:
  - action
  - justification
- id: gen
  call: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  fn: enclaveGeneration()(uint256)
  is: '1'
  says: the enclave generation has never been bumped
  for:
  - notes
- id: reg1
  call: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  fn: isRegistered(address)(bool)
  args:
  - '0x9ca51de6ceaa8c1eccffd0da0ac2fd8576755196'
  is: 'true'
  says: the first enclave key is registered
  for:
  - evidence-3
- id: reg2
  call: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  fn: isRegistered(address)(bool)
  args:
  - '0x845df9e876347dc89184dcd8391b6a03298c6b0b'
  is: 'true'
  says: the second enclave key is registered
  for:
  - evidence-3
- id: tx1
  tx: '0xf6c8fff0580e1b477d36e3c2a74eae05cda296980680171fd946aacb13ccbe9b'
  to: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  ok: true
  says: the owner's first register call succeeded
  for:
  - evidence-3
- id: tx2
  tx: '0xb18718fd7a2113c42ff9091a0740b1ca6786aa9677b99bc063d868af3b69e722'
  to: '0xb841b8db4b5a3b802b88809023c24e40945dc163'
  ok: true
  says: the owner's second register call succeeded
  for:
  - evidence-3
- id: game
  bytecode: '0x58f1568cfef79efa29f193efc1d0b3523fbef584'
  has: b841b8db4b5a3b802b88809023c24e40945dc163
  says: a contract deployed with the verifier holds its address in its code
  for:
  - evidence-2
  - what
- id: respected
  call: '0xaa45411f6a990b6549a1effdd23c3a51de918832'
  fn: respectedGameType()(uint32)
  is: '1961'
  says: the registry respects game type 1961 at the block
  for:
  - evidence-2
  - justification
  - what
- id: impl1960
  call: '0x9d4c8faeaddddeee1ed0c92dabad815c2484f675'
  fn: gameImpls(uint32)(address)
  args:
  - '1960'
  is: '0x58f1568cfef79efa29f193efc1d0b3523fbef584'
  says: the type-1960 game, which calls this verifier, is still installed in the factory
  for:
  - evidence-2
  - justification
  - what
- id: impl1961
  call: '0x9d4c8faeaddddeee1ed0c92dabad815c2484f675'
  fn: gameImpls(uint32)(address)
  args:
  - '1961'
  is: '0x43f4cd269abc0526ec504646c7260b149b477d0b'
  says: the respected type 1961 runs another implementation
  for:
  - evidence-2
  - what
- id: impl1961nocall
  bytecode: '0x43f4cd269abc0526ec504646c7260b149b477d0b'
  has: 6375d0a7ce
  absent: true
  says: the type-1961 game has no verifyBatch call
  for:
  - evidence-2
  - what
- id: guardian
  call: '0x6a95d7aac3d41761426761af031c5034b7b347d4'
  fn: guardian()(address)
  is: '0x6ee7bda7af04f61ccf93ab4b8db2289abe76c6aa'
  says: the guardian of the rollup
  for:
  - what
- id: guardiancode
  code: '0x6ee7bda7af04f61ccf93ab4b8db2289abe76c6aa'
  is: empty
  says: the guardian is a key with no code
  for:
  - what
- id: setrt
  call: '0xaa45411f6a990b6549a1effdd23c3a51de918832'
  fn: setRespectedGameType(uint32)()
  args:
  - '1960'
  from: '0x6ee7bda7af04f61ccf93ab4b8db2289abe76c6aa'
  is: ''
  says: the guardian can make type 1960 respected again
  for:
  - what
- id: setrtdenied
  call: '0xaa45411f6a990b6549a1effdd23c3a51de918832'
  fn: setRespectedGameType(uint32)()
  args:
  - '1960'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x2e5321ac'
  says: another caller is refused
  for:
  - what
- id: prove
  selector: '0x58f1568cfef79efa29f193efc1d0b3523fbef584'
  fn: prove(bytes)
  says: the type-1960 game has prove(bytes), through which it calls verifyBatch
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b841b8db-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: verifyBatch checks a stored enclave key set by a live owner: PQ-17 notice, dormant (registry respects
    type 1961; guardian can switch back to 1960); two refuters agree'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: verifyBatch (TeeProofVerifier.sol:161,166) compares the recovered signer with a registry the owner can rotate (register:104, revoke:187). Dormancy and the guardian's switch-back were read at the block."
  claims: "6191f817b3d33f9bc06058b422d9caf90ed351060d6af5e6866559779be6dab2"
related: []
---

## What happens

This verifier accepts a rollup batch when its ECDSA signature recovers to an enclave key the owner registered. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working. It is dormant: the rollup now uses another game, but its guardian can switch back.

## Evidence

- [verifyBatch](https://etherscan.io/address/0xb841b8db4b5a3b802b88809023c24e40945dc163#code) recovers the signature with ECDSA and requires the signer to be a registered enclave of the current generation.
- The [rollup's registry](https://etherscan.io/address/0xaa45411f6a990b6549a1effdd23c3a51de918832) now respects a game that never calls this verifier; the game that does is still installed.
- The owner registered [one enclave](https://etherscan.io/tx/0xf6c8fff0580e1b477d36e3c2a74eae05cda296980680171fd946aacb13ccbe9b) and [another](https://etherscan.io/tx/0xb18718fd7a2113c42ff9091a0740b1ca6786aa9677b99bc063d868af3b69e722); both are still registered.

## Reviewer notes

### Mechanism

verifyBatch (TeeProofVerifier.sol, lines 160-171) is a view function: ECDSA.tryRecover(digest, signature), then requires enclaveRegisteredGeneration[recovered] == enclaveGeneration (generation 1 at the block). register (lines 104-150, onlyOwner) derives the enclave address from a 65-byte secp256k1 public key, checks a RISC Zero proof of the AWS Nitro attestation through the immutable riscZeroVerifier, and stores the generation. revoke (lines 187-193) clears one enclave and revokeAll (196-200) bumps the generation, both onlyOwner. The owner 0x11ca...1d2e is an EOA with no code and nonce 3; it sent the two register transactions (enclaves 0x9ca5...5196 and 0x845d...6b0b, both registered, no code, nonce 0). The deployer created the verifier at block 24,946,966 together with a 15,397-byte contract 0x58f1...f584 whose code holds this address and the verifyBatch selector (a dispute game, gameType 1960). The anchor state registry 0xaa45...8832 respects game type 1961 at the block; the factory 0x9d4c...f675 maps type 1960 to 0x58f1 and type 1961 to 0x43f4...7d0b, whose code neither holds this address nor calls verifyBatch. The guardian 0x6ee7...c6aa (superchainConfig, no code) can call setRespectedGameType(1960); another caller is refused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch for an enclave with code: verifyBatch only compares the recovered address with the registry (lines 160-171).
- Ruled out: A direct path (the old claim's signed shortcut): there is no function by which an enclave acts by a call instead of a signature, so this is not the signed-shortcut root issue.
- Ruled out: A fixed gas amount: the recovery is OpenZeppelin's ECDSA, which uses the ecrecover precompile through a plain staticcall of all gas.
- Ruled out: Closed path: two enclaves are registered in the current generation and the owner is an EOA with no code, so the path is open.
- Ruled out: Holdings: the address holds 0 ETH; it is a view verifier with no transfer function.
- Ruled out: Voided-by-migration (PQ-15): read from the game's bytecode, the only verifyBatch call (offset 0x15e0) lies in the body of prove(bytes) (selector 0x375bfa5d, entry 0x0f15, no other function entry between), over signatures decoded from that call's own calldata; the signature is checked in the same call that submits it, so no party relies on it beforehand. Type-1960 game 0x30bb...cb09 is resolved (status 2) and holds 0 ETH.
- Ruled out: In use: the factory's latest games are type 1961; nothing called this verifier in the 90 days to the block (dossier). Dormant, not closed: the guardian can make type 1960 respected again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
