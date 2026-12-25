---
id: hoodfil1resolver-37215dd8-signer-key
format: 2
title: "hoodfi.eth's resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged answer misdirects names it serves; a 2-of-3 Safe can replace the signer or the resolver."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  name: "HoodfiL1Resolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x837fa2d033f1f7275452d780a5e54eda903c1330"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Move the names to a resolver that keeps records on chain or checks a post-quantum signature."
evidence_level: source
checks:
- id: "verify"
  source: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  file: "src/hoodfi/HoodfiL1Resolver.sol"
  line: 132
  has: "SignatureVerifier.verify(extraData, response);"
  says: "resolveWithProof verifies the gateway's signed response"
  for:
  - evidence-1
- id: "cmp"
  source: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  file: "src/hoodfi/HoodfiL1Resolver.sol"
  line: 133
  has: "if (_signer != signer) revert InvalidSignature();"
  says: "the recovered address must equal the stored signer, else the call reverts"
  for:
  - evidence-1
  - what
- id: "setsigner"
  source: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  file: "src/hoodfi/HoodfiL1Resolver.sol"
  lines: [198, 201]
  has: "function setSigner(address _signer) external onlyOwner"
  says: "the owner can replace the stored signer"
  for:
  - evidence-2
  - justification
  - action
- id: "owner"
  call: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  fn: "owner()(address)"
  is: "0x837fa2d033f1f7275452d780a5e54eda903c1330"
  says: "the owner that can call setSigner"
  for:
  - evidence-2
  - justification
  - action
- id: "safe"
  call: "0x837fa2d033f1f7275452d780a5e54eda903c1330"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: "the owner is a Safe that needs two signatures"
  for:
  - evidence-2
- id: "safever"
  call: "0x837fa2d033f1f7275452d780a5e54eda903c1330"
  fn: "getOwners()(address[])"
  is: ["0x0104c88ea4f55c26df89f5cd3ec62f3c8288d69b", "0x645cf432e829f9def6eb8e3974d3aee4580cbcdd", "0x2d037f66b9e0ede90c2080558a7d3ff7be36e9a1"]
  says: "the Safe has three owners"
  for:
  - evidence-2
- id: "ecdsa"
  source: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  file: "src/lib/SignatureVerifier.sol"
  line: 47
  has: "address signer = ECDSA.recover("
  says: "the signer is recovered with ECDSA"
  for:
  - what
- id: "subnames"
  source: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  file: "src/hoodfi/HoodfiL1Resolver.sol"
  line: 25
  has: "Subnames (*.hoodfi.eth) resolve via ENSIP-10 wildcard + EIP-3668 CCIP-Read"
  says: "subnames of hoodfi.eth resolve through the signed gateway"
  for:
  - what
- id: "project"
  source: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  file: "src/hoodfi/HoodfiL1Resolver.sol"
  line: 22
  has: "Mainnet resolver for hoodfi.eth"
  says: "the verified source names its project, hoodfi"
  for:
  - notes
- id: "signer"
  call: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  fn: "signer()(address)"
  is: "0xcf5441a75edaab232165d91f683e8e43add8aaa7"
  says: "the stored gateway signer at the block"
  for:
  - notes
  - justification
- id: "signercode"
  code: "0xcf5441a75edaab232165d91f683e8e43add8aaa7"
  is: "empty"
  says: "the signer's account has no code yet"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires an ECDSA-recovered signer the contract stores; a codeless signer and the key that replaces it read at the block"
  claims: "2e18e45248592e5189969254fc9693e18f9a36065739547acee60a446e0af543"
related:
- hoodfil1resolver-37215dd8-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key can make those names point to its own address. The contract holds no funds.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2#code) recovers the gateway's signature with ECDSA and rejects any signer but the stored one.
- [setSigner](https://etherscan.io/address/0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2#code) lets the owner, a [2-of-3 Safe](https://etherscan.io/address/0x837fa2d033f1f7275452d780a5e54eda903c1330), replace the key.

## Reviewer notes

### Mechanism

resolve() routes queries for the apex name (keccak256(name) == parentNameHash) to on-chain records; every other name reverts with OffchainLookup to the stored gateway url. The client then calls resolveWithProof(response, extraData), a view function: SignatureVerifier.verify decodes (result, expires, sig), recovers the signer with OpenZeppelin ECDSA.recover over 0x1900 || this || expires || keccak(request) || keccak(result), requires expires >= block.timestamp, and resolveWithProof reverts InvalidSignature unless the recovered address equals storage `signer`. setSigner (onlyOwner) replaces it. Rated LOW (exposure rubric): the check guards only name lookups, nothing can be taken from the contract, and a name's owner can set another resolver at any time. The path is live at the block: its only guards are the answer expiry and the stored signer, a key without code.

### Checks

- eth_getCode at block 26,700,000: 6,864 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x837fa2d033f1f7275452d780a5e54eda903c1330
- Sourcify for 0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2: verified, name HoodfiL1Resolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the stored signer and the owner Safe read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and the check guards only name lookups).