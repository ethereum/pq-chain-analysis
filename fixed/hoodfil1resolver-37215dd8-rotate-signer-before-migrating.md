---
id: hoodfil1resolver-37215dd8-rotate-signer-before-migrating
format: 2
title: hoodfi.eth subnames stop resolving if the gateway signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  name: HoodfiL1Resolver
  project: hoodfi
  code: verified
  code_url: https://etherscan.io/address/0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x837fa2d033f1f7275452d780a5e54eda903c1330'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Install a new gateway key with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: subnames
  source: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  file: src/hoodfi/HoodfiL1Resolver.sol
  line: 25
  has: Subnames (*.hoodfi.eth) resolve via ENSIP-10 wildcard + EIP-3668 CCIP-Read
  says: subnames of hoodfi.eth resolve through the signed gateway
  for:
  - what
- id: apex
  source: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  file: src/hoodfi/HoodfiL1Resolver.sol
  lines:
  - 107
  - 112
  has: address(this).staticcall(data)
  says: queries for the apex name are answered from on-chain storage, without the gateway
  for:
  - what
- id: verify
  source: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  file: src/hoodfi/HoodfiL1Resolver.sol
  line: 132
  has: SignatureVerifier.verify(extraData, response);
  says: resolveWithProof verifies the gateway's signed response
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  file: src/hoodfi/HoodfiL1Resolver.sol
  line: 133
  has: if (_signer != signer) revert InvalidSignature();
  says: the recovered address must equal the stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  file: src/lib/SignatureVerifier.sol
  line: 47
  has: address signer = ECDSA.recover(
  says: the signer is recovered with ECDSA, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  file: src/hoodfi/HoodfiL1Resolver.sol
  lines:
  - 198
  - 201
  has: function setSigner(address _signer) external onlyOwner
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  fn: owner()(address)
  is: '0x837fa2d033f1f7275452d780a5e54eda903c1330'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x837fa2d033f1f7275452d780a5e54eda903c1330'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - evidence-2
  - justification
- id: safever
  call: '0x837fa2d033f1f7275452d780a5e54eda903c1330'
  fn: getOwners()(address[])
  is:
  - '0x0104c88ea4f55c26df89f5cd3ec62f3c8288d69b'
  - '0x645cf432e829f9def6eb8e3974d3aee4580cbcdd'
  - '0x2d037f66b9e0ede90c2080558a7d3ff7be36e9a1'
  says: the Safe has three owners
  for:
  - evidence-2
- id: signer
  call: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  fn: signer()(address)
  is: '0xcf5441a75edaab232165d91f683e8e43add8aaa7'
  says: the stored gateway signer at the block
  for:
  - notes
- id: signercode
  code: '0xcf5441a75edaab232165d91f683e8e43add8aaa7'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
- id: signernonce
  nonce: '0xcf5441a75edaab232165d91f683e8e43add8aaa7'
  is: 0
  says: the signer key has sent no transaction
  for:
  - notes
- id: project
  source: '0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2'
  file: src/hoodfi/HoodfiL1Resolver.sol
  line: 22
  has: Mainnet resolver for hoodfi.eth
  says: the verified source names its project, hoodfi
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37215dd8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: hoodfi.eth resolver (the ENS registry points hoodfi.eth here): resolveWithProof checks gateway
    replies with OpenZeppelin ECDSA.recover against one stored signer (no ERC-1271 path); the owner, a 2-of-3 Safe,
    replaces it with setSigner. PQ-17 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; one stored key a live party replaces, a PQ-17 INFORMATIONAL notice"
  claims: "9a84951caa01d0b0433e3b71f1f6d0da415101b377b3418bb1813fd3b885bfa5"
related: []
---

## What happens

This resolver answers hoodfi.eth subname lookups with gateway replies signed by one stored ECDSA key; the apex name's records sit on chain. If that key's account takes real code, subname lookups fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2#code) recovers the gateway's signature with ECDSA and rejects any signer but the stored one.
- [setSigner](https://etherscan.io/address/0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2#code) lets the owner, a [2-of-3 Safe](https://etherscan.io/address/0x837fa2d033f1f7275452d780a5e54eda903c1330), replace the key.

## Reviewer notes

### Mechanism

resolve() routes queries for the apex name (keccak256(name) == parentNameHash) to on-chain records; every other name reverts with OffchainLookup to the stored gateway url. The client then calls resolveWithProof(response, extraData), a view function: SignatureVerifier.verify decodes (result, expires, sig), recovers the signer with OpenZeppelin ECDSA.recover over 0x1900 || this || expires || keccak(request) || keccak(result), requires expires >= block.timestamp, and resolveWithProof reverts InvalidSignature unless the recovered address equals storage `signer`. setSigner (onlyOwner) replaces it. At block 26,438,999 signer is 0xcf5441a75edaab232165d91f683e8e43add8aaa7 (no code, nonce 0, presumed live as a key that has never sent a transaction); owner is 0x837fa2d0...1330, a Safe 1.4.1 with threshold 2 and three owners.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify and resolveWithProof have none (SignatureVerifier lines 47-56, resolver lines 132-133).
- Ruled out: a rated issue: resolveWithProof is a view function called off chain, no fixed gas is given to the precompile, and no signature is held and re-checked later; nothing breaks under EIP-8151 unless the signer key takes real code.
- Ruled out: key unset or already a contract: signer() returns a nonzero address with empty code at the block.
- Ruled out: owner unable to act: the owner is a live 2-of-3 Safe 1.4.1, not zero or renounced.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
