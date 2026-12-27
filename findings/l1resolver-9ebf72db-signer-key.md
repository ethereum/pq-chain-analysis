---
id: l1resolver-9ebf72db-signer-key
format: 2
title: "facet.eth resolver accepts answers on a listed key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9ebf72db09cb24c50e9268acfcfdba5169c5c600"
  name: "L1Resolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9ebf72db09cb24c50e9268acfcfdba5169c5c600#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x75deb70b12689e9caef4b316edd04f213af06127"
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
- id: "ecdsa"
  source: "0x9ebf72db09cb24c50e9268acfcfdba5169c5c600"
  file: "contracts/lib/SignatureVerifier.sol"
  line: 32
  has: "address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);"
  says: "the gateway's answer is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "compare"
  source: "0x9ebf72db09cb24c50e9268acfcfdba5169c5c600"
  file: "contracts/L1Resolver.sol"
  lines: [192, 193]
  has: "if (!signers[signer]) revert InvalidSigner();"
  says: "resolveWithProof reverts unless the recovered address is an approved signer"
  for: [evidence-1, what, justification, action, notes]
- id: "add"
  source: "0x9ebf72db09cb24c50e9268acfcfdba5169c5c600"
  file: "contracts/L1Resolver.sol"
  lines: [107, 109]
  has: "function addSigners(address[] calldata signers_) external onlyOwner {"
  says: "the owner can approve new signers"
  for: [justification, evidence-3, notes]
- id: "remove"
  source: "0x9ebf72db09cb24c50e9268acfcfdba5169c5c600"
  file: "contracts/L1Resolver.sol"
  lines: [119, 121]
  has: "delete signers[signer];"
  says: "the owner can remove a signer"
  for: [justification, notes]
- id: "owner"
  call: "0x9ebf72db09cb24c50e9268acfcfdba5169c5c600"
  fn: "owner()(address)"
  is: "0x75deb70b12689e9caef4b316edd04f213af06127"
  says: "the owner at the block"
  for: [justification, evidence-3, notes]
- id: "ensres"
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: "resolver(bytes32)(address)"
  args: ["0x989e4539d443b3938e18a18fedbb006a952f3b42bb47004fe1bfd15da58728e1"]
  is: "0x9ebf72db09cb24c50e9268acfcfdba5169c5c600"
  says: "the ENS registry names this address the resolver of facet.eth (its namehash)"
  for: [evidence-2, what, notes]
- id: "url"
  call: "0x9ebf72db09cb24c50e9268acfcfdba5169c5c600"
  fn: "url()(string)"
  is: "https://domain-resolver.facet.org/{sender}/{data}.json"
  says: "the gateway clients are sent to is Facet's"
  for: [what, notes]
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x989e4539d443b3938e18a18fedbb006a952f3b42bb47004fe1bfd15da58728e1"]
  is: "0x9ebf72db09cb24c50e9268acfcfdba5169c5c600"
  says: "the ENS registry names this contract the resolver of facet.eth"
  for: [evidence-2, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x989e4539d443b3938e18a18fedbb006a952f3b42bb47004fe1bfd15da58728e1"]
  is: "0x2052051a0474fb0b98283b3f38c13b0b0b6a3677"
  says: "the owner of facet.eth in the ENS registry is 0x2052051a"
  for: [evidence-2, action, justification, notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-2, action, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: facet.eth resolver accepts answers on a listed key's forgeable signature."
  claims: "149e5b529f0911b7591b8d050b07b44939d4835a3b4c4ebc6f1b029d3cd3caa5"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; One name uses it, with one owner in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "d167986982503920e455d500bc67b2ab67ce4870aa4610e7a07613cf35d446af"
related:
- l1resolver-9ebf72db-rotate-signer-before-migrating
---

## What happens

This ENS resolver for facet.eth accepts a gateway's answer that a listed key signed with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x9ebf72db09cb24c50e9268acfcfdba5169c5c600#code) recovers the gateway's signature with ECDSA and reverts unless the address is an approved signer.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of facet.eth. Its [owner](https://etherscan.io/address/0x2052051a0474fb0b98283b3f38c13b0b0b6a3677), a key-held account, can pick another.
- The [owner](https://etherscan.io/address/0x75deb70b12689e9caef4b316edd04f213af06127) can list another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup; the client fetches from the gateway and calls resolveWithProof (L1Resolver.sol 191-195), which recovers the signer with ECDSA, checks the expiry and requires a listed key. The owner adds and removes keys. The signed path is live: resolveWithProof is open to any account and requires a listed signer; the owner can add signers. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. One name uses it at the block, with one owner in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of facet.eth, a key-held account, 0x2052051a, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks.

### Checks

- eth_getCode at block 26,700,000: 8,516 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x75deb70b12689e9caef4b316edd04f213af06127
- Sourcify for 0x9ebf72db09cb24c50e9268acfcfdba5169c5c600: verified, name L1Resolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stored answer being changed: signed answers aren't stored.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
