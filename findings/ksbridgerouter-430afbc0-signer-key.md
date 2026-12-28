---
id: ksbridgerouter-430afbc0-signer-key
format: 2
title: "KyberSwap bridge router runs orders one ECDSA key signs"
status: confirmed
severity: LOW
justification: "A forged key could take over the router and stop it, but it holds no user funds between calls."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x430afbc085bca263385b3864fac2454f4fd4af33"
  name: "KSBridgeRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x430afbc085bca263385b3864fac2454f4fd4af33#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xbe2f0354d970265bfc36d383af77f72736b81b54"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature on orders in the next router, and point the allowance hub to it."
evidence_level: source
checks:
- id: "recover"
  source: "0x430afbc085bca263385b3864fac2454f4fd4af33"
  file: "src/KSBridgeRouter.sol"
  line: 154
  has: "_checkRole(SIGNER_ROLE, ECDSA.recover(hash, signature));"
  says: "_verifySignature recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  selector: "0x430afbc085bca263385b3864fac2454f4fd4af33"
  fn: "grantRole(bytes32,address)"
  says: "the code has grantRole"
  for:
  - evidence-2
  - justification
  - action
- id: "adapter"
  source: "0x430afbc085bca263385b3864fac2454f4fd4af33"
  file: "src/KSBridgeRouter.sol"
  lines: [114, 115]
  has: "functionDelegateCall("
  says: "the router runs the adapter named in the signed order in its own context"
  for:
  - evidence-3
  - what
  - notes
- id: "hub"
  source: "0x430afbc085bca263385b3864fac2454f4fd4af33"
  file: "src/KSBridgeRouter.sol"
  line: 54
  has: "Called by the allowance hub"
  says: "the allowance hub, not the router, holds users' approvals and calls it"
  for:
  - what
  - notes
- id: "owner-now"
  call: "0x430afbc085bca263385b3864fac2454f4fd4af33"
  fn: "owner()(address)"
  is: "0xbe2f0354d970265bfc36d383af77f72736b81b54"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The router recovers the order signer with ECDSA against its signing role (line 154), runs the named adapter, and keeps no user funds between calls (the hub holds approvals); LOW holds."
  claims: "be79ae0e302e55592d7977e2f55c7662c5b313f6ec33939f15307f35ba9608b1"
related:
- ksbridgerouter-430afbc0-rotate-signer-before-migrating
---

## What happens

This router swaps and bridges tokens sent to it, and runs only orders that a key with the signer role has signed with ECDSA. A quantum attacker who derives that key can make it run its own code and stop the router. It keeps no user funds between calls.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x430afbc085bca263385b3864fac2454f4fd4af33#code) recovers the signature with ECDSA and accepts only a holder of its signing role.
- [grantRole](https://etherscan.io/address/0x430afbc085bca263385b3864fac2454f4fd4af33#code) changes who may sign.
- It runs the adapter that the signed order names [as its own code](https://etherscan.io/address/0x430afbc085bca263385b3864fac2454f4fd4af33#code).

## Reviewer notes

### Mechanism

_verifySignature (src/KSBridgeRouter.sol, line 149) recovers a signer on line 154 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Rated LOW (exposure rubric): tokens only pass through within one call, and the admin can replace the signer or the allowance hub another router.

### Checks

- eth_getCode at block 26,700,000: 16,455 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xbe2f0354d970265bfc36d383af77f72736b81b54
- Etherscan for 0x430afbc085bca263385b3864fac2454f4fd4af33: verified, name KSBridgeRouter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5264), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); LOW holds under R1/R2 (the owner, 2026-12-25).
