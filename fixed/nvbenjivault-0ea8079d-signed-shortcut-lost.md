---
id: nvbenjivault-0ea8079d-signed-shortcut-lost
format: 2
title: NvBenjiVault holders lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The permit path stops for a holder whose account takes real code; approve stays direct.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0ea8079d2ef2ccac43efa70fee4654b549600bef"
  name: "NvBenjiVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0ea8079d2ef2ccac43efa70fee4654b549600bef#code
  proxy_of: "0xe10bd0ac3d55ecdb36c259cae02567fe5f906f79"
  copies: 1
  family: "0xd18fe29cb7730928a970fa8cb64be460d2bb3e5e46476fdc84abb56197c9e653"
  upgradeable: "yes"
  admin: "0xdea75a312b2f99b5a7558c4636897b39c195e241"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders the permit path stops when their account takes code; approve stays direct.
evidence_level: source
checks:
- id: permit-src
  source: "0xe10bd0ac3d55ecdb36c259cae02567fe5f906f79"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 64
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: the vault's permit recovers the owner with ecrecover and stores the signed allowance
  for: [what, evidence-1, justification]
- id: permit-head
  source: "0xe10bd0ac3d55ecdb36c259cae02567fe5f906f79"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 47
  has: "function permit("
  says: permit is the EIP-2612 path beside the inherited approve
  for: [what, action]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the vault's EIP-2612 permit recovers the owner with ecrecover (permit-src, permit-head); approve stays a direct call"
  claims: "e9195ecbbd45fd45a5c1dcd37e532d2f12df9b63b9f6a7e0b0bbdfd37fa1392e"
related: []
---

## What happens

This NvBenjiVault instance (an EIP-1967 proxy of a Benqi-style vault) lets a holder set a share allowance with an EIP-2612 permit. A holder whose account takes real code stops recovering in permit; approve stays direct.

## Evidence

- [permit](https://etherscan.io/address/0xe10bd0ac3d55ecdb36c259cae02567fe5f906f79#code) recovers the owner by ecrecover and writes the signed allowance.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of NvBenjiVault 0xe10bd0ac3d55ecdb36c259cae02567fe5f906f79 (with an admin slot). The vault inherits OpenZeppelin's ERC20PermitUpgradeable: permit (ERC20PermitUpgradeable.sol lines 43-72) recovers the owner with ECDSA.recover (line 64) and writes the allowance; approve is the direct path. A holder whose account takes real code loses the signed path and keeps the direct one; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
