---
id: contract-7d84fee1-rotate-signer-before-migrating
format: 2
title: Module accounts' ERC-1271 signatures stop when a stored signer takes code
status: confirmed
severity: INFORMATIONAL
justification: The signature check trusts a stored policy contract; its setter can re-point it before a holder migrates.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7d84fee1ff55e7b8c5e3e9e26f3d947b02556999"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x303a66801177d08b3cf70b9fee51c7c8d01e408a3ef16fee3cffd2bd6a883c29.sol
  proxy_of: "0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7"
  copies: 3
  family: "0x303a66801177d08b3cf70b9fee51c7c8d01e408a3ef16fee3cffd2bd6a883c29"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Re-point the stored policy with setPolicy before the current signer key's account takes code.
evidence_level: bytecode
checks:
- id: eip712
  bytecode: "0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7"
  has: "60015afa"
  says: the implementation staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: sig-selector
  bytecode: "0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7"
  has: "1626ba7e"
  says: the implementation dispatches the ERC-1271 isValidSignature selector
  for: [what]
- id: policy-getter
  call: "0x7d84fee1ff55e7b8c5e3e9e26f3d947b02556999"
  data: "0xce1e4626"
  is: "0x000000000000000000000000c48a9306ab089c22b78908747d99e55d47db890c"
  says: getPolicy names the stored policy contract the signature check asks, read at the block
  for: [what, evidence-2, justification]
- id: policy-code
  code: "0xc48a9306ab089c22b78908747d99e55d47db890c"
  is: contract
  says: the stored policy address holds code (130 bytes) at the block
  for: [what]
- id: policy-setter
  bytecode: "0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7"
  has: "7d4163d3"
  says: the implementation carries the setPolicy(address) selector that re-points the stored policy
  for: [action, justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the implementation ecrecovers (eip712) and asks the stored policy contract getPolicy returns at the block (policy-getter, policy-code); setPolicy re-points it (policy-setter)"
  claims: "f8c1753f6ab0794abf9aecb1eda3b9e9bcc2d3554a8fe431acb566685d6bdf0e"
related: []
---

## What happens

This ERC-1967 module account checks ERC-1271 signatures by recovering the signer with ecrecover and asking a stored policy contract. A signer key whose holder's account takes real code stops recovering until the policy is re-pointed or its keys replaced.

## Evidence

- The implementation's [bytecode](https://etherscan.io/address/0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7#code) carries the ERC-1271 selector and calls the ecrecover precompile.
- [getPolicy](https://etherscan.io/address/0x7d84fee1ff55e7b8c5e3e9e26f3d947b02556999#code) names the stored policy contract the signature check asks.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of an unverified module implementation 0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7, decompiled under code/ (heimdall 0.9.2). The implementation dispatches isValidSignature (0x1626ba7e), whose decompiled body parses a signature with a packed expiry word, staticcalls the ecrecover precompile (60015afa), then staticcalls the stored policy contract's 0x4f6fea29 method (the decompilation's store_a); getPolicy() on the proxy returns that policy, 0xc48a9306ab089c22b78908747d99e55d47db890c, which holds 130 bytes of code at the block. The implementation carries setPolicy(address) (and initializePolicy), which re-point the policy; it also exposes a UUPS-shaped upgrade (0x4f1ef286) and a native-balance transfer to msg.sender. Under EIP-8151 a signer whose account takes real code stops recovering in the ecrecover step, so the account's ERC-1271 signatures from that key stop until the policy or the key is replaced.

### Checks

- Header facts: the family counts 3 addresses running this implementation at block 26,590,000; this one is the first row in file order and holds nothing.
- The policy contract the check asks was read with getPolicy at the block and holds code; who may call setPolicy was not established from the decompilation, and the card does not claim it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-28: re-read for issue #6132: confirmed directly against the node that setPolicy reverts for a stranger (a parameterized custom error naming the caller), so the setter is gated; the decompiled source is too garbled (demonstrably nonsensical conditions throughout) to trust for naming the exact holder, which this card already declines to claim. Holds.
