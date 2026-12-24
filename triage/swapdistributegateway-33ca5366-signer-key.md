---
id: swapdistributegateway-33ca5366-signer-key
format: 2
title: "Swap gateway pulls users' tokens on one listed ECDSA key"
status: candidate
severity: MEDIUM
justification: "A forged signer key plus the executor's spends users' approvals; a role holder can only replace signers."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  name: "SwapDistributeGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x33ca5366bbb08f4602861d84eb65376b41da134f#code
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
action: "Have users cancel approvals and move to a gateway that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  file: "src/SwapDistributeGateway.sol"
  line: 428
  has: "address recovered = ECDSA.recover(digest, signatures_[i].v, signatures_[i].r, signatures_[i].s);"
  says: "_validateSignatures recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  file: "src/SwapDistributeGateway.sol"
  line: 228
  has: "function updateSigners"
  says: "updateSigners changes who may sign"
  for:
  - evidence-2
  - justification
  - action
- id: "pull"
  source: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  file: "src/SwapDistributeGateway.sol"
  line: 347
  has: "tokenIn.safeTransferFrom(user_, address(this)"
  says: "the gateway takes the user's approved tokens"
  for:
  - evidence-3
  - what
  - notes
- id: "execonly"
  source: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  file: "src/SwapDistributeGateway.sol"
  line: 301
  has: "onlyRole(EXECUTOR_ROLE)"
  says: "only an executor can send the call"
  for:
  - evidence-3
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- swapdistributegateway-33ca5366-rotate-signer-before-migrating
---

## What happens

This gateway swaps the tokens a user approved to it and pays the result to that user's recipients. An executor sends the call with a listed signer's ECDSA signature. A quantum attacker who derives both keys can take approved tokens through a bad swap.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x33ca5366bbb08f4602861d84eb65376b41da134f#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps.
- [updateSigners](https://etherscan.io/address/0x33ca5366bbb08f4602861d84eb65376b41da134f#code) changes who may sign; only a role holder can call it.
- It [pulls the user's tokens](https://etherscan.io/address/0x33ca5366bbb08f4602861d84eb65376b41da134f#code) after the signature check.

## Reviewer notes

### Mechanism

_validateSignatures (src/SwapDistributeGateway.sol, line 417) recovers a signer on line 428 and tests it on line 428 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. updateSigners (src/SwapDistributeGateway.sol, line 228) writes it. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 17,791 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x33ca5366bbb08f4602861d84eb65376b41da134f: verified, name SwapDistributeGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
