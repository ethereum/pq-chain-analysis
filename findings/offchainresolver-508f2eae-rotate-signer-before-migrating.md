---
id: offchainresolver-508f2eae-rotate-signer-before-migrating
format: 2
title: ENS gateway resolver refuses answers once its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x508f2eae915b6f0a798af88b65f91163393d908f'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x508f2eae915b6f0a798af88b65f91163393d908f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x86c63771b0e68048c672722abc4f28f153ed5e5e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the gateway signer with setSigners before moving that signer's account to real code.
evidence_level: source
checks:
- id: gateway
  source: '0x508f2eae915b6f0a798af88b65f91163393d908f'
  file: src/ens/OffchainResolver.sol
  lines:
  - 9
  - 10
  has: Lets us serve subdomains of btme.eth from an off-chain gateway
  says: the resolver serves btme.eth names from an off-chain gateway
  for:
  - what
- id: recover
  source: '0x508f2eae915b6f0a798af88b65f91163393d908f'
  file: src/ens/OffchainResolver.sol
  line: 45
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway's answer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x508f2eae915b6f0a798af88b65f91163393d908f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty ecrecover result is an invalid signature, so recover reverts
  for:
  - justification
  - what
- id: match
  source: '0x508f2eae915b6f0a798af88b65f91163393d908f'
  file: src/ens/OffchainResolver.sol
  line: 123
  has: 'require(signers[signer], "OffchainResolver: unknown signer");'
  says: the recovered address must be an allowed signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x508f2eae915b6f0a798af88b65f91163393d908f'
  file: src/ens/OffchainResolver.sol
  lines:
  - 76
  - 81
  has: function setSigners(address[] calldata addrs, bool active) external onlyOwner {
  says: the owner adds or removes signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x508f2eae915b6f0a798af88b65f91163393d908f'
  fn: owner()(address)
  is: '0x86c63771b0e68048c672722abc4f28f153ed5e5e'
  says: the owner that can call setSigners
  for:
  - action
  - justification
  - what
- id: ownercode
  nonce: '0x86c63771b0e68048c672722abc4f28f153ed5e5e'
  is: 65
  says: the owner is a live account that has sent 65 transactions
  for:
  - action
  - justification
- id: signer
  call: '0x508f2eae915b6f0a798af88b65f91163393d908f'
  fn: signers(address)(bool)
  args:
  - '0x4d393e9db669e5fdcc5cf501d47a4d03b1bb7735'
  is: true
  says: the signer set at deployment is still allowed
  for:
  - action
- id: signerlog
  logs: '0x508f2eae915b6f0a798af88b65f91163393d908f'
  topic: '0x3e78100f1c128d517ed38a82585141ac1e232b3f23a193ca8e0b8bc3a3cc88f7'
  from: 25122981
  to: 25122981
  count: 1
  has: 4d393e9db669e5fdcc5cf501d47a4d03b1bb7735
  says: the constructor allowed signer 0x4d39...7735
  for:
  - notes
- id: signercode
  code: '0x4d393e9db669e5fdcc5cf501d47a4d03b1bb7735'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: setres
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0xb2f58fe746a86c40a2dd7877d3f07a7106b0bc2c5832a417553eda4bdd777350'
  from: 25123037
  to: 25123037
  count: 1
  has: 508f2eae915b6f0a798af88b65f91163393d908f
  says: the ENS registry set this resolver for btme.eth in block 25,123,037
  for:
  - evidence-2
  - what
- id: moved
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0xb2f58fe746a86c40a2dd7877d3f07a7106b0bc2c5832a417553eda4bdd777350'
  from: 25123097
  to: 25123097
  count: 1
  has: f29100983e058b709f3d539b0c765937b804ac15
  says: in block 25,123,097 btme.eth's resolver became 0xf291...ac15
  for:
  - evidence-2
  - what
- id: movetx
  tx: '0x624066478c5593660c270fd6aa2c51632214610a999f58efd7ea25df085f5844'
  to: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  ok: true
  says: the transaction that replaced the resolver
  for:
  - evidence-2
- id: resnow
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xb2f58fe746a86c40a2dd7877d3f07a7106b0bc2c5832a417553eda4bdd777350'
  is: '0xf29100983e058b709f3d539b0c765937b804ac15'
  says: at the block btme.eth resolves through another resolver
  for:
  - evidence-2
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
- who: r-508f2eae, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: answers need a listed signer, and the owner can replace it by a direct call;
    the card says the resolver is dormant'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof needs an allowed signer; the live owner edits the list; btme.eth uses another resolver at the block: PQ-17, INFORMATIONAL."
  claims: "38c02a293a314d1583f9ab54f8a4714267705a0a36364d2c588db8656c7f4bae"
related: []
---

## What happens

This resolver checks the ECDSA signature on each answer its off-chain gateway returns for btme.eth names against a list of allowed signers. A signer whose account takes real code is refused until the owner replaces it. It is dormant: btme.eth uses another resolver at this block.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x508f2eae915b6f0a798af88b65f91163393d908f#code) recovers the signer with ECDSA and requires it to be allowed; the owner edits the list with setSigners.
- btme.eth [moved to another resolver](https://etherscan.io/tx/0x624066478c5593660c270fd6aa2c51632214610a999f58efd7ea25df085f5844) 60 blocks after naming this one.

## Reviewer notes

### Mechanism

resolve (lines 101-115) reverts with OffchainLookup so a client fetches the answer from the gateway URL; resolveWithProof (lines 117-125) decodes result, expiry and signature, recovers the signer with OpenZeppelin ECDSA.recover over a hash bound to this address (lines 35-48), and requires signers[signer]. ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol lines 190-193), so under EIP-8151 an answer signed by a key whose account has real code reverts. setSigners (lines 76-81, onlyOwner) sets or clears signers. At block 26,438,999 the owner is 0x86c6...5e5e, an account with no code and nonce 65, which also owns the btme.eth node in the ENS registry; the one signer set at deployment (NewSigners log, block 25,122,981), 0x4d39...7735, is still allowed and has no code. The ENS registry set this resolver for node 0xb2f5...7350 (namehash of btme.eth) in block 25,123,037 and replaced it with 0xf291...ac15 in block 25,123,097; resolver(node) returns 0xf291...ac15 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: resolveWithProof has none (lines 117-125).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin with all gas (ECDSA.sol line 190).
- Ruled out: removal as not in use: btme.eth no longer points here, but its owner, the same live account that owns this resolver, can point it back, so the card states the dormancy instead.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
