---
id: thresholdverifier-1f5bd767-rotate-signer-before-migrating
format: 2
title:
status: candidate
severity:
justification:
category:
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  name: "ThresholdVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1f5bd7674b7486a6db574127ddfda18ff055d737#code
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
impact:
action:
evidence_level:
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

TODO: what this contract does, where it trusts the signature, what goes wrong.

## Evidence

TODO: one fact that shows the problem, with a link.

## Reviewer notes

### Mechanism

TODO: the path through the code, for this contract.

### Checks

- eth_getCode at block 26,720,000: 5,916 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify for 0x1f5bd7674b7486a6db574127ddfda18ff055d737: verified, name ThresholdVerifier
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
