---
id: hoodfil1resolver-37215dd8-signer-key
format: 2
title: "hoodfi.eth's resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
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
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and have each name's owner point its ENS record at it."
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
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0xb0980c3db890435aa3bc1c5757af64631a1f49e66f032ad39f7d328f909ea413"]
  is: "0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2"
  says: "the ENS registry names this contract the resolver of hoodfi.eth"
  for: [evidence-3, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0xb0980c3db890435aa3bc1c5757af64631a1f49e66f032ad39f7d328f909ea413"]
  is: "0x837fa2d033f1f7275452d780a5e54eda903c1330"
  says: "the owner of hoodfi.eth in the ENS registry is 0x837fa2d0"
  for: [evidence-3, action, justification, notes]
- id: name-safe
  call: "0x837fa2d033f1f7275452d780a5e54eda903c1330"
  fn: getThreshold()(uint256)
  is: "2"
  says: "that owner is a Safe that needs 2 approvals"
  for: [evidence-3, notes]
- id: name-safe-guard
  storage: "0x837fa2d033f1f7275452d780a5e54eda903c1330"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the Safe has no guard that could refuse a transaction"
  for: [notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-3, action, justification, notes]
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
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; One name uses it, with one owner in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "527cc4c09a04cb51b1214dcc0e6869e5699c28f23f3bc8c7164afd0dadd13293"
related:
- hoodfil1resolver-37215dd8-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2#code) recovers the gateway's signature with ECDSA and rejects any signer but the stored one.
- [setSigner](https://etherscan.io/address/0x37215dd89d0fd4ea0dbce690bde58490fb7f7cf2#code) lets the owner, a [2-of-3 Safe](https://etherscan.io/address/0x837fa2d033f1f7275452d780a5e54eda903c1330), replace the key.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of hoodfi.eth. Its [owner](https://etherscan.io/address/0x837fa2d033f1f7275452d780a5e54eda903c1330), a 2-of-3 Safe, can pick another.

## Reviewer notes

### Mechanism

resolve() routes queries for the apex name (keccak256(name) == parentNameHash) to on-chain records; every other name reverts with OffchainLookup to the stored gateway url. The client then calls resolveWithProof(response, extraData), a view function: SignatureVerifier.verify decodes (result, expires, sig), recovers the signer with OpenZeppelin ECDSA.recover over 0x1900 || this || expires || keccak(request) || keccak(result), requires expires >= block.timestamp, and resolveWithProof reverts InvalidSignature unless the recovered address equals storage `signer`. setSigner (onlyOwner) replaces it. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. One name uses it at the block, with one owner in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of hoodfi.eth, a 2-of-3 Safe, 0x837fa2d0, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks. The path is live at the block: its only guards are the answer expiry and the stored signer, a key without code.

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
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
