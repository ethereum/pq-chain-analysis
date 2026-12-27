---
id: stealthnameresolver-c143f537-signer-key
format: 2
title: "Name resolver accepts answers on a listed key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; no function here can bring a post-quantum check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98"
  name: "StealthNameResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and point no name at this one."
evidence_level: source
checks:
- id: "recover"
  source: "0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98"
  file: "contracts/names/StealthNameResolver.sol"
  lines: [35, 46]
  has: "address signer = ECDSA.recover(digest, sig);"
  says: "the callback recovers the signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "guard"
  source: "0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98"
  file: "contracts/names/StealthNameResolver.sol"
  line: 43
  has: "if (!registry.isGatewaySigner(signer)) revert UntrustedSigner(signer);"
  says: "the recovered signer must be marked in the registry"
  for: [evidence-1, what, notes]
- id: "reg"
  call: "0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98"
  fn: "registry()(address)"
  is: "0x13aaC1C7B3D7070458B03590fE2Ec00657124e37"
  says: "the registry the resolver asks"
  for: [what, notes]
- id: "setter"
  source: "0x13aac1c7b3d7070458b03590fe2ec00657124e37"
  file: "contracts/names/StealthNameRegistry.sol"
  line: 86
  has: "function setGatewaySigner(address signer, bool allowed) external onlyOwner {"
  says: "the registry's setter for gateway signers is owner-only"
  for: [what, justification, action, evidence-2, notes]
- id: "owner"
  call: "0x13aac1c7b3d7070458b03590fe2ec00657124e37"
  fn: "owner()(address)"
  is: "0xCdC66e01d3C08855D921EF3fe79030FDdffedd9c"
  says: "the registry's owner"
  for: [what, justification, action, evidence-2, notes]
- id: "issigner"
  call: "0x13aac1c7b3d7070458b03590fe2ec00657124e37"
  fn: "isGatewaySigner(address)(bool)"
  args: ["0xCdC66e01d3C08855D921EF3fe79030FDdffedd9c"]
  is: "true"
  says: "that account reads true as a gateway signer"
  for: [what, notes]
- id: "snonce"
  nonce: "0xcdc66e01d3c08855d921ef3fe79030fddffedd9c"
  is: 46
  says: "the signer's account nonce"
  for: [what, notes]
- id: "name"
  source: "0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98"
  file: "contracts/names/StealthNameResolver.sol"
  line: 14
  has: "contract StealthNameResolver is"
  says: "the contract's name"
  for: [name, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: name resolver accepts answers on a listed key's forgeable signature."
  claims: "3a613b9c4597d7b3035766af695a8a45e029f9728be36f9bb40b9de8678382a3"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; no known name uses it, so MEDIUM by design (the census session's #2876 ruling, 2026-12-27)."
  claims: "4a0211d24fa11452b01a2b28102919a97c424321d3b7bb9c9dbfd4f96289de07"
related:
- stealthnameresolver-c143f537-rotate-signer-before-migrating
---

## What happens

This ENS resolver accepts a gateway's answer that a listed key signed with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98#code) recovers the signer with ECDSA and reverts unless the registry marks it as a gateway signer.
- The registry's [owner](https://etherscan.io/address/0xcdc66e01d3c08855d921ef3fe79030fddffedd9c) can list another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

The callback resolveWithProof (35-46) recovers the signer of the answer with ECDSA and requires the registry's isGatewaySigner. setGatewaySigner is the registry owner's. The signed path is live: a gateway signer is registered and resolveWithProof is open to any account. Rated MEDIUM (exposure rubric): the registry's owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. No name we know of uses it at the block (the registry's NewResolver logs in blocks 9,380,000 to 26,700,000, Xatu), so it is rated by design: the fix belongs to whoever points a name at it. Not shown on chain: the attacker must deliver the false answer to the wallet that asks.

### Checks

- eth_getCode at block 26,700,000: 2,931 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98: verified, name StealthNameResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stored answer being changed: the resolver stores none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
