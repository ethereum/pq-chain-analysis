---
id: tokenbridge-884edd76-signer-key
format: 2
title: "TokenBridge pays withdrawals on any one listed signer's ECDSA key"
status: candidate
severity: MEDIUM
justification: "Any listed key, once forged, withdraws the tokens held; the owner can add signers but not change the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x884edd7637165c24149aeb91aabb71e25d2a1edf"
  name: "TokenBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x884edd7637165c24149aeb91aabb71e25d2a1edf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7e82595806fb2af307452dad0dcb9df4b94f6439"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature, and empty this one first."
evidence_level: source
checks:
- id: "recover"
  source: "0x884edd7637165c24149aeb91aabb71e25d2a1edf"
  file: "contracts/TokenBridge.sol"
  line: 46
  has: "require(isSigner(ecrecover(message, signature.v, signature.r, signature.s)), \"sign error\");"
  says: "withdraw recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x884edd7637165c24149aeb91aabb71e25d2a1edf"
  file: "contracts/SignerRole.sol"
  line: 61
  has: "function addSigner"
  says: "addSigner changes who may sign"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x884edd7637165c24149aeb91aabb71e25d2a1edf"
  fn: "owner()(address)"
  is: "0x7e82595806fb2af307452dad0dcb9df4b94f6439"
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
- tokenbridge-884edd76-rotate-signer-before-migrating
---

## What happens

This bridge pays a withdrawal when any account on its signer list has signed it with ECDSA. A quantum attacker who derives one of those keys can withdraw the tokens the bridge holds.

## Evidence

- [withdraw](https://etherscan.io/address/0x884edd7637165c24149aeb91aabb71e25d2a1edf#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps.
- [addSigner](https://etherscan.io/address/0x884edd7637165c24149aeb91aabb71e25d2a1edf#code) changes who may sign (through _addSigner).

## Reviewer notes

### Mechanism

withdraw (contracts/TokenBridge.sol, line 43) recovers a signer on line 46 and tests it on line 46 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _addSigner (contracts/SignerRole.sol, line 69) writes it, called by addSigner. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 7,495 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x7e82595806fb2af307452dad0dcb9df4b94f6439
- Sourcify for 0x884edd7637165c24149aeb91aabb71e25d2a1edf: verified, name TokenBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
