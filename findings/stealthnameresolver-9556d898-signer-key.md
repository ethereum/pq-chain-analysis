---
id: stealthnameresolver-9556d898-signer-key
format: 2
title: "Stealth name resolver accepts answers on a listed key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; no function here can bring a post-quantum check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9556d898d410c0c8c162aee69ed49ff53d20693e"
  name: "StealthNameResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9556d898d410c0c8c162aee69ed49ff53d20693e#code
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
  source: "0x9556d898d410c0c8c162aee69ed49ff53d20693e"
  file: "contracts/names/StealthNameResolver.sol"
  line: 50
  has: "address signer = ECDSA.recover(digest, sig);"
  says: "resolveWithProof recovers the signer of the gateway's answer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "match"
  source: "0x9556d898d410c0c8c162aee69ed49ff53d20693e"
  file: "contracts/names/StealthNameResolver.sol"
  line: 51
  has: "if (!registry.isGatewaySigner(signer)) revert UntrustedSigner(signer);"
  says: "resolveWithProof reverts unless the registry lists the recovered address"
  for: [evidence-1, what, justification, action, notes]
- id: "serves"
  source: "0x9556d898d410c0c8c162aee69ed49ff53d20693e"
  file: "contracts/names/StealthNameResolver.sol"
  line: 15
  has: "`*.ephmrl.eth`"
  says: "the resolver is written for names under ephmrl.eth"
  for: [what]
- id: "oz-ecrecover"
  source: "0x9556d898d410c0c8c162aee69ed49ff53d20693e"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 190
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the library calls ecrecover with no fixed gas amount"
  for: [what]
- id: "oz-zero"
  source: "0x9556d898d410c0c8c162aee69ed49ff53d20693e"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [191, 193]
  has: "if (signer == address(0)) {"
  says: "a zero recovery is an invalid signature, on which recover reverts"
  for: [what]
- id: "registry"
  call: "0x9556d898d410c0c8c162aee69ed49ff53d20693e"
  fn: "registry()(address)"
  is: "0x1b65d46f5c4fdbd7c0f7b97e76ea655199942e1d"
  says: "the resolver asks registry 0x1b65…e1d"
  for: [evidence-1, what, notes]
- id: "setter"
  source: "0x9556d898d410c0c8c162aee69ed49ff53d20693e"
  file: "contracts/names/StealthNameRegistry.sol"
  lines: [94, 98]
  has: "function setGatewaySigner(address signer, bool allowed) external onlyOwner {"
  says: "setGatewaySigner, owner only, marks or unmarks a gateway signer"
  for: [evidence-2, justification, notes]
- id: "owner"
  call: "0x1b65d46f5c4fdbd7c0f7b97e76ea655199942e1d"
  fn: "owner()(address)"
  is: "0x6df6af852b01a346704a502e799c2b909c40e7e0"
  says: "the registry's owner is 0x6df6…e7e0"
  for: [evidence-2, justification, notes]
- id: "is-signer"
  call: "0x1b65d46f5c4fdbd7c0f7b97e76ea655199942e1d"
  fn: "isGatewaySigner(address)(bool)"
  args: ["0x6df6af852b01a346704a502e799c2b909c40e7e0"]
  is: "true"
  says: "the registry lists 0x6df6…e7e0 as a gateway signer"
  for: [justification]
- id: "ens-resolver"
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: "resolver(bytes32)(address)"
  args: ["0x659b3ffe612ccc582cf159b5faaec9d7a1d23aa42b43a4a62a9408fbe9e8d536"]
  is: "0xf29100983e058b709f3d539b0c765937b804ac15"
  says: "the ENS registry gives ephmrl.eth another resolver, 0xf291…ac15"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof (43-54) recovers with ECDSA, needs a registry-listed signer and an unexpired answer, and only returns data; the registry's owner sets signers"
  claims: "b390fbf9c0bd624cb7ad4213affc79edd4bcbc9578a62fbd7cc9e6a0e5c8c7e2"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; no known name uses it, so MEDIUM by design (the census session's #2876 ruling, 2026-12-27)."
  claims: "b01d39c4d38493686a5ec44f78711262c27506b35b8733faf55bd797e270dcfc"
related:
- stealthnameresolver-9556d898-rotate-signer-before-migrating
---

## What happens

This ENS resolver for private payment names accepts a gateway's answer that a listed key signed with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x9556d898d410c0c8c162aee69ed49ff53d20693e#code) recovers the signer with ECDSA and reverts unless the registry lists it; it never asks that account.
- [setGatewaySigner](https://etherscan.io/address/0x9556d898d410c0c8c162aee69ed49ff53d20693e#code) adds or removes a signer; only the registry's owner can call it.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup; the client fetches from the gateway and calls resolveWithProof (StealthNameResolver.sol 43-54), which recovers the signer with ECDSA, checks the expiry and requires a key its registry lists. The registry owner adds and removes keys. Rated MEDIUM (exposure rubric): the registry's owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. No name we know of uses it at the block (the registry's NewResolver logs in blocks 9,380,000 to 26,700,000, Xatu), so it is rated by design: the fix belongs to whoever points a name at it. Not shown on chain: the attacker must deliver the false answer to the wallet that asks.

### Checks

- eth_getCode at block 26,700,000: 3,088 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x9556d898d410c0c8c162aee69ed49ff53d20693e: verified, name StealthNameResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stored answer being changed: signed answers aren't stored.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): LOW stands. Dropped a holdings sentence no balance check backed.
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
