---
id: gobridgemanager-v1-3cf8f4ab-signer-key
format: 2
title: "GoBridge accepts fee quotes signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged quote only changes the fee on the caller's own transfer; an admin can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3cf8f4aba78848012d9ba3d4f3b543669287107b"
  name: "GoBridgeManager_V1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3cf8f4aba78848012d9ba3d4f3b543669287107b#code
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
- id: "recover"
  source: "0x3cf8f4aba78848012d9ba3d4f3b543669287107b"
  file: "src/GoBridgeManager_V1.sol"
  line: 518
  has: "address signer = ECDSA.recover(digest, q.signature);"
  says: "_verifyFeeQuote recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x3cf8f4aba78848012d9ba3d4f3b543669287107b"
  file: "src/GoBridgeManager_V1.sol"
  line: 519
  has: "if (!hasRole(OPS_ADMIN_ROLE, signer)) revert ErrBadSignature();"
  says: "the recovered address must be a holder of its signing role"
  for:
  - evidence-1
  - what
- id: "setter"
  selector: "0x3cf8f4aba78848012d9ba3d4f3b543669287107b"
  fn: "grantRole(bytes32,address)"
  says: "the code has grantRole"
  for:
  - evidence-2
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: _verifyFeeQuote recovers with ECDSA (518) and requires OPS_ADMIN_ROLE (519); it gates only a fee quote on the sender's own transfer"
  claims: "ece67ac4e7a3c8aa09574a1f98bdc8f215313cd98607f40599be080d485ce3f1"
related:
- gobridgemanager-v1-3cf8f4ab-rotate-signer-before-migrating
---

## What happens

This bridge starts a transfer only with a fee quote signed by its fee service, checked with ECDSA. A quantum attacker who derives that key can quote itself a lower fee. The signature releases nothing, so users' funds are not exposed through it.

## Evidence

- [_verifyFeeQuote](https://etherscan.io/address/0x3cf8f4aba78848012d9ba3d4f3b543669287107b#code) recovers the signature with ECDSA and accepts only a holder of its signing role.
- [grantRole](https://etherscan.io/address/0x3cf8f4aba78848012d9ba3d4f3b543669287107b#code) changes who may sign.

## Reviewer notes

### Mechanism

_verifyFeeQuote (src/GoBridgeManager_V1.sol, line 504) recovers a signer on line 518 and tests it on line 519 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Rated LOW (exposure rubric): the check guards only a fee quote on the sender's own transfer.

### Checks

- eth_getCode at block 26,700,000: 21,701 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x3cf8f4aba78848012d9ba3d4f3b543669287107b: verified, name GoBridgeManager_V1
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
