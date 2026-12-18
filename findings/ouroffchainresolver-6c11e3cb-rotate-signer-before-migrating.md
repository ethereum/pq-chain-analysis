---
id: ouroffchainresolver-6c11e3cb-rotate-signer-before-migrating
format: 2
title: 'ENS resolver: rotate the gateway signer before that account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the gateway signer moves its account to real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  name: OurOffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x6c11e3cb958c84cfd339123a2b9c4196c755f777#code
  copies: 1
  upgradeable: 'no'
  admin: '0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new gateway signer with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: ens
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xf84f7430dd93b6e0f17b948c5d022fe48a33be365d0fca0a8ede3a7b893da1b6'
  is: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  says: the ENS registry names this address as gabhru.eth's resolver
  for:
  - what
- id: ens-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xf84f7430dd93b6e0f17b948c5d022fe48a33be365d0fca0a8ede3a7b893da1b6'
  is: '0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e'
  says: gabhru.eth is registered to the owner of this resolver
  for:
  - notes
- id: lookup
  source: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  file: src/OurOffchainResolver.sol
  lines:
  - 67
  - 81
  has: revert OffchainLookup(
  says: resolve always reverts with OffchainLookup, sending the client to the gateway
  for:
  - what
- id: sim-lookup
  call: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  data: '0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000a047465737403657468000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x556f1830'
  says: resolve for test.eth reverts with OffchainLookup, sending the client to the gateway
  for:
  - what
- id: supports
  call: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x9061b923'
  is: true
  says: the code advertises the ENSIP-10 wildcard resolver interface
  for:
  - what
- id: url
  call: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  fn: urls(uint256)(string)
  args:
  - 0
  is: https://open-agents-gateway-happys1nghs-projects.vercel.app/resolve/{sender}/{data}.json
  says: resolve sends clients to the stored gateway URL
  for:
  - notes
- id: ecdsa
  source: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  file: src/SignatureVerifier.sol
  line: 41
  has: signer = ECDSA.recover(hash, sig);
  says: the gateway's answer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  file: src/SignatureVerifier.sol
  lines:
  - 38
  - 40
  has: bytes32 hash = makeSignatureHash(address(this), expires, request, result);
  says: the hash binds this resolver, the expiry, the request and the result
  for:
  - notes
- id: cmp
  source: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  file: src/OurOffchainResolver.sol
  lines:
  - 92
  - 94
  has: if (!signers[signer]) revert UnauthorisedSigner(signer);
  says: resolveWithProof reverts unless the recovered address is marked in the signers mapping
  for:
  - evidence-1
  - justification
  - what
- id: zero-lib
  source: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: a zero recovery is turned into the InvalidSignature error
  for:
  - justification
  - what
- id: zero-throw
  source: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover raises that error as ECDSAInvalidSignature
  for:
  - what
- id: sim-zero
  call: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000ffffffffffffffff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000212340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: an answer whose signature recovers zero reverts with ECDSAInvalidSignature
  for:
  - what
- id: rotate
  source: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  file: src/OurOffchainResolver.sol
  lines:
  - 50
  - 54
  has: function setSigner(address signer, bool authorized) external onlyOwner {
  says: setSigner marks or unmarks a signer; only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  fn: owner()(address)
  is: '0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e'
  says: the owner is 0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e'
  is: delegation
  says: the owner account holds an EIP-7702 delegation
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e'
  is: 157
  says: the owner has sent 157 transactions
  for:
  - action
  - evidence-2
  - what
- id: set-by-owner
  call: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  data: '0x31cb610500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e'
  is: 0x
  says: a setSigner call from the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-by-other
  call: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  data: '0x31cb610500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7bdb0e98f7a9a51665cd6e180a33ed797aa1b9ce'
  reverts_with: '0x118cdaa7'
  says: the same setSigner call from another account reverts with OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer-set
  logs: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  topic: '0x93e85f6800ef1faa351bf8d8e91e00fe8d0823d23e9f363b1c01a63c2d138b95'
  from: 25009980
  to: 25009980
  count: 1
  has: 9b9b2c0f4a157ae83eaf3f0e901ff6f8ae510017
  says: the deployment added 0x9b9b2c0f4a157ae83eaf3f0e901ff6f8ae510017 as a signer
  for:
  - evidence-3
- id: signer
  call: '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  fn: signers(address)(bool)
  args:
  - '0x9b9b2c0f4a157ae83eaf3f0e901ff6f8ae510017'
  is: true
  says: 0x9b9b2c0f4a157ae83eaf3f0e901ff6f8ae510017 is a signer at the block
  for:
  - evidence-3
  - justification
- id: signer-code
  code: '0x9b9b2c0f4a157ae83eaf3f0e901ff6f8ae510017'
  is: empty
  says: the signer account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x9b9b2c0f4a157ae83eaf3f0e901ff6f8ae510017'
  is: 0
  says: 'the signer key has sent no transaction: it signs answers off chain'
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c11e3cb958c84cfd339123a2b9c4196c755f777'
  is: 0
  says: this resolver holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6c11e3cb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OurOffchainResolver for gabhru.eth: accepts gateway answers only from a signer in a stored mapping
    that the owner can replace with setSigner; a signer account with real code is refused until the owner sets a
    new signer; INFORMATIONAL migration notice, PQ-17, nothing breaks until a holder moves its account to code.
    Fix: call setSigner before the signer takes real code. Correction: action wording shortened; refuter agreed
    with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 notice holds: resolveWithProof reverts unless signers[ECDSA.recover] (OurOffchainResolver.sol:92-94); setSigner is onlyOwner (:50) and an owner call succeeds at the block."
  claims: "c8177c775e0fbc8e2805eabd80003b56fe9a6634d16d5dd77ff2b3356a3f8f2d"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 notice holds: resolveWithProof reverts unless signers[ECDSA.recover] (OurOffchainResolver.sol:92-94); setSigner is onlyOwner (:50) and an owner call succeeds at the block."
  claims: "c8177c775e0fbc8e2805eabd80003b56fe9a6634d16d5dd77ff2b3356a3f8f2d"
related: []
---

## What happens

This ENS resolver serves gabhru.eth through CCIP-Read and accepts the gateway's answer only if a stored signer signed it with ECDSA. If that signer's account takes real code, answers are refused until the owner adds another signer; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x6c11e3cb958c84cfd339123a2b9c4196c755f777#code) recovers the gateway's signature with ECDSA and reverts unless the address is a stored signer.
- [setSigner](https://etherscan.io/address/0x6c11e3cb958c84cfd339123a2b9c4196c755f777#code) lets the [owner](https://etherscan.io/address/0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e) replace a signer; the owner is live and can call it.
- The signer added at deployment, [0x9b9b…0017](https://etherscan.io/address/0x9b9b2c0f4a157ae83eaf3f0e901ff6f8ae510017), is still a signer and has no code.

## Reviewer notes

### Mechanism

resolve (OurOffchainResolver.sol, lines 67-81) always reverts with OffchainLookup, sending the client to the stored gateway URL. The client then calls resolveWithProof (lines 87-95): SignatureVerifier.verify (SignatureVerifier.sol, lines 32-42) decodes (result, expires, sig), requires expires not to have passed, hashes 0x1900, address(this), expires, the request and the result, and recovers the signer with OpenZeppelin ECDSA.recover, which calls ecrecover with all remaining gas. resolveWithProof then reverts unless the signers mapping marks the recovered address (line 93). Under EIP-8151 ecrecover returns zero for a signer whose account has real code; ECDSA.recover then reverts with ECDSAInvalidSignature (0xf645eedf), as an answer recovering zero does at the block. An EIP-7702 delegation still recovers. setSigner (lines 50-54, onlyOwner) sets or clears signers[signer]; the owner is 0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e, an account with an EIP-7702 delegation that has sent 157 transactions, and a setSigner call from it succeeds at the block. The deployment at block 25,009,980 added 0x9b9b2c0f4a157ae83eaf3f0e901ff6f8ae510017, still a signer at the block with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a second way to accept an answer: neither isValidSignature selector is in the code, and resolveWithProof only checks the ECDSA recovery against the signer mapping (lines 92-94).
- Ruled out: a failure with nobody migrating: OpenZeppelin ECDSA calls ecrecover with all remaining gas, resolveWithProof is a view call with no transaction to replay in the dossier, and the study's scan is empty.
- Ruled out: unused implementation code: this is not a proxy or clone (the implementation slots are empty and there is no DELEGATECALL), its constructor set the owner, gateway URL and signer, and the ENS registry names it as gabhru.eth's resolver at the block.
- Ruled out: a dead owner: the owner account holds an EIP-7702 delegation, has sent 157 transactions, and a simulated setSigner call from it succeeds at the block; the same call from another account reverts with OwnableUnauthorizedAccount.
- Ruled out: funds at stake: this resolver holds no ETH.
- Ruled out: the full signer set: the deployment added 0x9b9b…0017 (one NewSigners event at block 25,009,980); later changes would need logs over a wide range, and do not change the verdict.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
