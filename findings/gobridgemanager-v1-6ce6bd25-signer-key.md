---
id: gobridgemanager-v1-6ce6bd25-signer-key
format: 2
title: "GoBridge accepts fee quotes signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged quote only changes the fee on the caller's own transfer; the admin Safe can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6ce6bd25510cc27a131f80e626e8c2ea19f80028"
  name: "GoBridgeManager_V1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ce6bd25510cc27a131f80e626e8c2ea19f80028#code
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
impact: liveness
action: "Check a post-quantum signature on fee quotes in the next version of this contract."
evidence_level: source
checks:
- id: "quote"
  source: "0x6ce6bd25510cc27a131f80e626e8c2ea19f80028"
  file: "src/GoBridgeManager_V1.sol"
  line: 265
  has: "_verifyFeeQuote(feeQuote, uint64(block.chainid), request.destChainId);"
  says: "initiateBridge checks the signed fee quote"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x6ce6bd25510cc27a131f80e626e8c2ea19f80028"
  file: "src/GoBridgeManager_V1.sol"
  line: 459
  has: "address signer = ECDSA.recover(digest, q.signature);"
  says: "the quote signer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "role"
  source: "0x6ce6bd25510cc27a131f80e626e8c2ea19f80028"
  file: "src/GoBridgeManager_V1.sol"
  line: 460
  has: "if (!hasRole(OPS_ADMIN_ROLE, signer)) revert ErrBadSignature();"
  says: "the recovered signer must hold the ops admin role"
  for:
  - evidence-1
  - what
- id: "ops"
  call: "0x6ce6bd25510cc27a131f80e626e8c2ea19f80028"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x7281a06530430c928fbd948f9c020be986527f437101783d53aeb9ba7cc0d064", "0x4fcf369f63ad85e95994ebfe1f5e4287f005d550"]
  is: true
  says: "0x4fcf...d550 holds the ops admin role"
  for:
  - what
- id: "paused"
  call: "0x6ce6bd25510cc27a131f80e626e8c2ea19f80028"
  fn: "paused()(bool)"
  is: true
  says: "the bridge is paused at the block"
  for:
  - what
- id: "unpause"
  source: "0x6ce6bd25510cc27a131f80e626e8c2ea19f80028"
  file: "src/GoBridgeManager_V1.sol"
  line: 233
  has: "function unpause() external onlyRole(GUARDIAN_ROLE) { _unpause(); }"
  says: "the guardian can unpause"
  for:
  - what
- id: "admin"
  call: "0x6ce6bd25510cc27a131f80e626e8c2ea19f80028"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"]
  is: true
  says: "the Safe 0xa251...6977 holds the default admin role"
  for:
  - justification
  - action
- id: "rotate"
  call: "0x6ce6bd25510cc27a131f80e626e8c2ea19f80028"
  fn: "setOPSAdmin(address,bool)()"
  args: ["0x000000000000000000000000000000000000dEaD", true]
  from: "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"
  is: ""
  says: "a call of setOPSAdmin from the admin Safe succeeds at the block"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: initiateBridge checks a fee quote recovered with ECDSA against OPS_ADMIN_ROLE (265, 459-460); paused; the admin Safe can rotate the ops admin"
  claims: "4160e4856c2866b800c4b5b3bc9b0adbfee23b8d0cc90d599a44012d4af8556c"
related:
- gobridgemanager-v1-6ce6bd25-rotate-signer-before-migrating
---

## What happens

This bridge starts a transfer only with a fee quote signed by its fee service, checked with ECDSA. A quantum attacker who derives that key can quote itself a lower fee. The signature releases nothing, so users' funds are not exposed through it.

## Evidence

- The [verified source](https://etherscan.io/address/0x6ce6bd25510cc27a131f80e626e8c2ea19f80028#code) recovers the quote signer with ECDSA and requires the ops admin role.

## Reviewer notes

### Mechanism

finalizeBridge, the destination leg, takes no signature: it is gated by the Reactive callback sender and rvm id. Rated LOW (exposure rubric): the check guards only a fee quote on the sender's own transfer.

### Checks

- eth_getCode at block 26,700,000: 20,024 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x6ce6bd25510cc27a131f80e626e8c2ea19f80028: verified, name GoBridgeManager_V1
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
