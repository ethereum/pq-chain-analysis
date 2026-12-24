---
id: unibridgevault-f62615cc-signer-key
format: 2
title: "USDC vault pays withdrawals on one approver's forgeable signature"
status: candidate
severity: MEDIUM
justification: "One forged key releases the vault; the owner can replace the approver by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  name: "UniBridgeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf62615ccf1069bf31d9790b9a90432c9378b5b68#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9af0232d757ee335a692a5348a9570582bd14426"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a vault that checks a post-quantum approval."
evidence_level: source
checks:
- id: "recover"
  source: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  file: "project/contracts/Unibridgevault.sol"
  line: 66
  has: "require(ECDSA.recover(digest, signature) == approver, \"bad approval\");"
  says: "a withdrawal needs the stored approver's signature"
  for: [what, evidence-1, justification, action]
- id: "set-approver"
  call: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  data: "0x3156560e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9af0232d757ee335a692a5348a9570582bd14426"
  is: "0x"
  says: "the owner can store another approver"
  for: [evidence-2, justification, action]
- id: "set-approver-other"
  call: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  data: "0x3156560e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- unibridgevault-f62615cc-rotate-signer-before-migrating
---

## What happens

This vault releases bridged USDC on a withdrawal approval that one stored approver signs with ECDSA. A quantum attacker who derives that key can approve withdrawals of everything the vault holds to any address.

## Evidence

- [withdraw](https://etherscan.io/address/0xf62615ccf1069bf31d9790b9a90432c9378b5b68#code) recovers the approval digest and requires the stored approver.
- The [owner](https://etherscan.io/address/0x9af0232d757ee335a692a5348a9570582bd14426) can store another approver, who still signs with ECDSA.

## Reviewer notes

### Mechanism

withdraw (53-71) checks the pause flag, builds an EIP-712 digest over the recipient, amount, reference and deadline and requires ECDSA.recover to return approver (66); then it pays. setApprover (73) is the owner's. Not a proxy. Rated MEDIUM (exposure rubric, step 3): a new vault; the owner can replace the approver meanwhile.

### Checks

- eth_getCode at block 26,700,000: 4,690 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x9af0232d757ee335a692a5348a9570582bd14426
- Sourcify for 0xf62615ccf1069bf31d9790b9a90432c9378b5b68: verified, name UniBridgeVault
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check on withdrawals protecting the funds: the signature decides.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
