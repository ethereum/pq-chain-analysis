---
id: hub2-1c03d454-signer-quorum
format: 2
title: "Hub bridge pays batches on validators' forgeable ECDSA keys"
status: candidate
severity: CRITICAL
justification: "Forged validator keys release what it holds; nobody can change the code, no sign the validators still sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  name: "Hub2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1c03d454272382aaff97b46fe0f6cd66a65857c1#code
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
action: "Have the validators sign out any tokens left, and retire this bridge."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  file: "Hub2.sol"
  line: 599
  has: "return _signer == ecrecover(messageDigest, _v, _r, _s);"
  says: "a signature counts only if ECDSA recovers the listed validator"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  file: "Hub2.sol"
  lines: [672, 743]
  has: "state_lastValsetCheckpoint = newCheckpoint;"
  says: "updateValset installs a new validator set signed by the current one"
  for:
  - evidence-2
  - justification
  - action
- id: "events-now"
  call: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  fn: "state_lastEventNonce()(uint256)"
  is: "2"
  says: "one event since deployment at the block"
  for:
  - evidence-2
- id: "quorum"
  source: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  file: "Hub2.sol"
  lines: [660, 663]
  has: "cumulativePower > _powerThreshold"
  says: "signing validators must hold more than the threshold power"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- hub2-1c03d454-rotate-signer-before-migrating
---

## What happens

This bridge pays out batches of tokens when validators with enough power have signed them with ECDSA. A quantum attacker who derives those keys can release what the bridge holds and choose the next validators.

## Evidence

- [verifySig](https://etherscan.io/address/0x1c03d454272382aaff97b46fe0f6cd66a65857c1#code) compares each validator's address with the address ECDSA recovers from its signature.
- Only the validators' own signatures [install a new set](https://etherscan.io/address/0x1c03d454272382aaff97b46fe0f6cd66a65857c1#code); the last change was in December 2021.

## Reviewer notes

### Mechanism

checkValidatorSignatures (Hub2.sol, lines 625-667) calls verifySig (lines 590-600), which requires ecrecover to return the listed validator, and sums the powers until above state_powerThreshold. updateValset (lines 672-743) and submitBatch use it; updateValset stores a new validator checkpoint signed by the current set, so a key can be replaced without a code change. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and the validators last signed in December 2021.

### Checks

- eth_getCode at block 26,700,000: 9,388 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x1c03d454272382aaff97b46fe0f6cd66a65857c1: verified, name Hub2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
