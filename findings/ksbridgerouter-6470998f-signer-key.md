---
id: ksbridgerouter-6470998f-signer-key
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
  address: "0x6470998fc57f74682ebde0739119608c37a6cdc0"
  name: "KSBridgeRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6470998fc57f74682ebde0739119608c37a6cdc0#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x69694c738fe96c41ecce3588fa5759d717cf9cc6"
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
  source: "0x6470998fc57f74682ebde0739119608c37a6cdc0"
  file: "src/KSBridgeRouter.sol"
  line: 169
  has: "_checkRole(SIGNER_ROLE, ECDSA.recover(hash, signature));"
  says: "_verifySignature recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  selector: "0x6470998fc57f74682ebde0739119608c37a6cdc0"
  fn: "grantRole(bytes32,address)"
  says: "the code has grantRole"
  for:
  - evidence-2
  - justification
  - action
- id: "adapter"
  source: "0x6470998fc57f74682ebde0739119608c37a6cdc0"
  file: "src/KSBridgeRouter.sol"
  lines: [127, 129]
  has: "functionDelegateCall("
  says: "the router runs the adapter named in the signed order in its own context"
  for:
  - evidence-3
  - what
  - notes
- id: "hub"
  source: "0x6470998fc57f74682ebde0739119608c37a6cdc0"
  file: "src/KSBridgeRouter.sol"
  line: 63
  has: "Called by the allowance hub"
  says: "the allowance hub, not the router, holds users' approvals and calls it"
  for:
  - what
  - notes
- id: "owner-now"
  call: "0x6470998fc57f74682ebde0739119608c37a6cdc0"
  fn: "owner()(address)"
  is: "0x69694c738fe96c41ecce3588fa5759d717cf9cc6"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "not-paused"
  call: "0x6470998fc57f74682ebde0739119608c37a6cdc0"
  fn: "paused()(bool)"
  is: false
  says: "the router is not paused"
  for:
  - what
  - notes
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6470998fc57f74682ebde0739119608c37a6cdc0"]
  is: 1
  says: "the router holds at most dust USDC between calls"
  for:
  - what
  - justification
- id: "admin-live"
  nonce: "0x69694c738fe96c41ecce3588fa5759d717cf9cc6"
  min: 29
  says: "the admin key is live"
  for:
  - justification
  - action
  - notes
- id: "hub-call"
  tx: "0x0bd7a45be4cbf1e447729211360dcf603cd7ed51e3a9c7f58e1de1e748ab5ebf"
  to: "0x455c51505e90819abdc691b98aee6a11ed41d618"
  ok: true
  says: "a user's call to the allowance hub at block 26,701,814 moved that user's own USDC to the router"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ksExecute runs a SIGNER_ROLE-signed order as the router's own code, but only on tokens the caller brings in that call; the router holds dust and the live admin can revoke the signer: LOW fits."
  claims: "21585f6d05145bc5ad3087ff865558c7d96920a3bd84b75bc638a9baa7eee68b"
related:
- ksbridgerouter-6470998f-rotate-signer-before-migrating
---

## What happens

This router swaps and bridges tokens sent to it, and runs only orders that a key with the signer role has signed with ECDSA. A quantum attacker who derives that key can make it run its own code and stop the router. It keeps no user funds between calls.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x6470998fc57f74682ebde0739119608c37a6cdc0#code) recovers the signature with ECDSA and accepts only a holder of its signing role.
- [grantRole](https://etherscan.io/address/0x6470998fc57f74682ebde0739119608c37a6cdc0#code) changes who may sign.
- It runs the adapter that the signed order names [as its own code](https://etherscan.io/address/0x6470998fc57f74682ebde0739119608c37a6cdc0#code).

## Reviewer notes

### Mechanism

ksExecute (src/KSBridgeRouter.sol line 66, whenNotPaused) is called by the allowance hub. _verifySignature (lines 164-169) hashes the chain id, this router, the calling hub and the order, and requires ECDSA.recover to hold SIGNER_ROLE. The order then swaps through a router it names and delegatecalls the bridge adapter it names (line 127), so both run as this router, and refunds what is left. The hub moves tokens from the transaction's sender: in the transaction checked, the sender's own USDC reached the router. A forged signer can make the router run code of its choice, but only on what the caller brings in that call. The admin, a key with 29 transactions, can grant and revoke SIGNER_ROLE; guardians can pause. Rated LOW (exposure rubric): nothing held can be taken through the check, and one known operator can replace the signer.

### Checks

- eth_getCode at block 26,700,000: 17,250 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x69694c738fe96c41ecce3588fa5759d717cf9cc6
- Sourcify for 0x6470998fc57f74682ebde0739119608c37a6cdc0: verified, name KSBridgeRouter
- value at block 26,700,000: 0.00 ETH + 3 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: not paused; the router holds 1 unit of USDC and of USDT and no WETH; its tokens moved over a thousand times up to block 26,703,455, each in and out within one call. The admin key has sent 29 transactions.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at LOW; rewrote the mechanism and added the pause, holding and admin checks.
