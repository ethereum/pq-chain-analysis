---
id: futurecoinbridge-38a4abee-signer-key
format: 2
title: "FutureCoin bridge pays claims on one stored ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key claims the tokens held; the owner can switch the key but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x38a4abee7eb7d095df93f677805f8776709add6f"
  name: "FutureCoinBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x38a4abee7eb7d095df93f677805f8776709add6f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbb991b59df9a08008c11f8b8dbb9dc9c0c5002d6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x38a4abee7eb7d095df93f677805f8776709add6f"
  file: "futurecoinbridge.sol"
  line: 294
  has: "address src = verifySignature(messageHash, signature);"
  says: "claim recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x38a4abee7eb7d095df93f677805f8776709add6f"
  file: "futurecoinbridge.sol"
  line: 295
  has: "require(signer == src, \" claim: unauthorized\");"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x38a4abee7eb7d095df93f677805f8776709add6f"
  file: "futurecoinbridge.sol"
  line: 321
  has: "function setSigner"
  says: "setSigner changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x38a4abee7eb7d095df93f677805f8776709add6f"
  fn: "signer()(address)"
  is: "0x12b731c171c62ae93f9cfb05607d7214187d3fd4"
  says: "The signer it keeps in storage is 0x12b731c171c62ae93f9cfb05607d7214187d3fd4 at the block"
  for:
  - what
- id: "owner-now"
  call: "0x38a4abee7eb7d095df93f677805f8776709add6f"
  fn: "owner()(address)"
  is: "0xbb991b59df9a08008c11f8b8dbb9dc9c0c5002d6"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- futurecoinbridge-38a4abee-rotate-signer-before-migrating
---

## What happens

This bridge pays its token to a user who brings a claim signed by one stored key, checked with ECDSA. A quantum attacker who derives that key can claim every token the bridge holds.

## Evidence

- [claim](https://etherscan.io/address/0x38a4abee7eb7d095df93f677805f8776709add6f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setSigner](https://etherscan.io/address/0x38a4abee7eb7d095df93f677805f8776709add6f#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

claim (futurecoinbridge.sol, line 287) recovers a signer on line 294 and tests it on line 295 against the signer it keeps in storage (signer() returns 0x12b731c171c62ae93f9cfb05607d7214187d3fd4). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (futurecoinbridge.sol, line 321) writes it. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 10,319 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xbb991b59df9a08008c11f8b8dbb9dc9c0c5002d6
- Sourcify for 0x38a4abee7eb7d095df93f677805f8776709add6f: verified, name FutureCoinBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
