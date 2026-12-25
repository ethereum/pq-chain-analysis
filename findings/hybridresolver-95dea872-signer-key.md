---
id: hybridresolver-95dea872-signer-key
format: 2
title: "Hybrid resolver accepts answers on a listed key's forgeable signature"
status: confirmed
severity: LOW
justification: "A forged answer moves nothing here; the owner can replace the key by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  name: "HybridResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95dea87297bcc938e9fb37611e78304a48be9a45#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5d5a68d0a558317a3a6e4007d203c7e0c410498b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a resolver that checks a post-quantum gateway signature."
evidence_level: source
checks:
- id: "addr-lookup"
  source: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  file: "src/contracts/resolver/HybridResolver.sol"
  line: 145
  has: "revert OffchainLookup("
  says: "resolve sends addr queries to the off-chain gateway through OffchainLookup"
  for: [what, notes]
- id: "verify"
  source: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  file: "src/contracts/resolver/HybridResolver.sol"
  line: 158
  has: "SignatureVerifier.verify(extraData, response);"
  says: "resolveWithProof takes the signer from SignatureVerifier.verify"
  for: [evidence-1, what, notes]
- id: "listed"
  source: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  file: "src/contracts/resolver/HybridResolver.sol"
  line: 159
  has: "require(signers[signer], 'SignatureVerifier: Invalid sigature');"
  says: "resolveWithProof accepts only a signer on the stored list"
  for: [evidence-1, what, justification, action, notes]
- id: "recover"
  source: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  file: "src/contracts/resolver/SignatureVerifier.sol"
  line: 37
  has: "address signer = ECDSA.recover(makeSignatureHash(sender, expires, extraData, result), sig);"
  says: "the signer is recovered from the response with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "refuse-unlisted"
  call: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  data: "0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000ffffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002abcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a927b794dc8f7eafb350e90ef8b986ed285519ecbd6ce83e800c812b3371d3856459dfab56274f77b82d5736d58d83ff20a15f949ff8f50267328ed445af1cd91c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004000000000000000000000000095dea87297bcc938e9fb37611e78304a48be9a4500000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "SignatureVerifier: Invalid sigature"
  says: "a valid ECDSA response from a key not on the list is refused"
  for: [what, notes]
- id: "accept-listed"
  call: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  data: "0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000ffffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002abcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a927b794dc8f7eafb350e90ef8b986ed285519ecbd6ce83e800c812b3371d3856459dfab56274f77b82d5736d58d83ff20a15f949ff8f50267328ed445af1cd91c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004000000000000000000000000095dea87297bcc938e9fb37611e78304a48be9a4500000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000"
  override: {"0x95dea87297bcc938e9fb37611e78304a48be9a45": {"stateDiff": {"0xa3c1274aadd82e4d12c8004c33fb244ca686dad4fcc8957fc5668588c11d9502": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002abcd000000000000000000000000000000000000000000000000000000000000"
  says: "the same response passes once its key is set on the list (storage override)"
  for: [what, notes]
- id: "signer-listed"
  call: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  fn: "signers(address)(bool)"
  args: ["0x34f35ca03ba2547035c1cd4a2d591bdd38055530"]
  is: true
  says: "this key is on the signer list at the block"
  for: [what, notes]
- id: "add-src"
  source: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  file: "src/contracts/resolver/HybridResolver.sol"
  lines: [177, 180]
  has: "signers[signer] = true;"
  says: "addSigner, owner-only, puts a key on the signer list"
  for: [evidence-2, justification, notes]
- id: "remove-src"
  source: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  file: "src/contracts/resolver/HybridResolver.sol"
  lines: [186, 189]
  has: "signers[signer] = false;"
  says: "removeSigner, owner-only, takes a key off the signer list"
  for: [evidence-2, justification, notes]
- id: "owner"
  call: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  fn: "owner()(address)"
  is: "0x5d5a68d0a558317a3a6e4007d203c7e0c410498b"
  says: "the resolver's owner at the block"
  for: [what, notes]
- id: "safe-threshold"
  call: "0x5d5a68d0a558317a3a6e4007d203c7e0c410498b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that needs two signatures"
  for: [what, notes]
- id: "safe-owners"
  call: "0x5d5a68d0a558317a3a6e4007d203c7e0c410498b"
  fn: "getOwners()(address[])"
  is: ["0xd2af8ccd9cfa829b4ed184531377f51cd3e84237", "0x05cb1f7c781aca7a232cbe0cd78ba96a140d42ed", "0x980abf154694fe3fea424ed095b04c6365e92f9b"]
  says: "the owner Safe has three owners"
  for: [what, notes]
- id: "add-owner"
  call: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  data: "0xeb12d61e000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  from: "0x5d5a68d0a558317a3a6e4007d203c7e0c410498b"
  is: "0x"
  says: "addSigner called from the owner Safe succeeds at the block"
  for: [evidence-2, what, justification, notes]
- id: "remove-owner"
  call: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  data: "0x0e316ab700000000000000000000000034f35ca03ba2547035c1cd4a2d591bdd38055530"
  from: "0x5d5a68d0a558317a3a6e4007d203c7e0c410498b"
  is: "0x"
  says: "removeSigner called from the owner Safe succeeds at the block"
  for: [evidence-2, what, justification, notes]
- id: "add-other"
  call: "0x95dea87297bcc938e9fb37611e78304a48be9a45"
  data: "0xeb12d61e000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  from: "0x34f35ca03ba2547035c1cd4a2d591bdd38055530"
  reverts_with: "0x82b42900"
  says: "addSigner called by the listed key itself reverts as unauthorized"
  for: [evidence-2, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: hybrid resolver accepts answers on a listed key's forgeable signature."
  claims: "d1717efa01f4a1a53f420f7dc4189dbbbd729f4f73b6d8fb7fbd3a81ef62f675"
related:
- hybridresolver-95dea872-rotate-signer-before-migrating
---

## What happens

This ENS resolver for offchain names accepts a gateway's answer that a listed key signed with ECDSA. A quantum attacker who derives that key can sign false answers, but must also get a wallet to fetch them instead of the gateway's. The contract holds nothing.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x95dea87297bcc938e9fb37611e78304a48be9a45#code) recovers the gateway's signature with ECDSA and accepts it only from a key on the signer list.
- [addSigner and removeSigner](https://etherscan.io/address/0x95dea87297bcc938e9fb37611e78304a48be9a45#code) change the list; a call from the owner Safe succeeds, one from another account reverts.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup; the client fetches from the gateway and calls resolveWithProof (HybridResolver.sol 154-160), which recovers the signer with ECDSA, checks the expiry and requires a listed key. The owner adds and removes keys. The signed path is live: a key is listed and resolveWithProof is open to any account. Rated LOW (exposure rubric): an auxiliary check through which nothing the contract holds can be taken.

### Checks

- eth_getCode at block 26,700,000: 11,112 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x5d5a68d0a558317a3a6e4007d203c7e0c410498b
- Sourcify for 0x95dea87297bcc938e9fb37611e78304a48be9a45: verified, name HybridResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stored answer being changed: signed answers aren't stored.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
