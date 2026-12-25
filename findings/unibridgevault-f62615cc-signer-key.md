---
id: unibridgevault-f62615cc-signer-key
format: 2
title: "USDC vault pays withdrawals on one approver's forgeable signature"
status: confirmed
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
  for: [what, evidence-1, justification, action, notes]
- id: "set-approver"
  call: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  data: "0x3156560e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9af0232d757ee335a692a5348a9570582bd14426"
  is: "0x"
  says: "the owner can store another approver"
  for: [evidence-2, justification, action, notes]
- id: "set-approver-other"
  call: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  data: "0x3156560e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
- id: "paused"
  call: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  fn: "paused()(bool)"
  is: false
  says: "the vault is not paused at the block"
  for: [what, notes]
- id: "min"
  call: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  fn: "minAmount()(uint256)"
  is: 1000000
  says: "the minimum withdrawal is 1 USDC"
  for: [what, notes]
- id: "max"
  call: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  fn: "maxAmount()(uint256)"
  is: 80000000000
  says: "the maximum withdrawal is 80,000 USDC"
  for: [what, notes]
- id: "approver"
  call: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  fn: "approver()(address)"
  is: "0x9af0232d757ee335a692a5348a9570582bd14426"
  says: "the stored approver is set"
  for: [what, notes]
- id: "guards"
  source: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  file: "project/contracts/Unibridgevault.sol"
  lines: [55, 61]
  has: "require(!refUsed[ref], \"already withdrawn\");"
  says: "withdraw checks the pause, deadline, amount range and used reference"
  for: [what, notes]
- id: "owner-move"
  source: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  file: "project/contracts/Unibridgevault.sol"
  lines: [87, 99]
  has: "usdc.safeTransfer(to, amount);"
  says: "the owner can move the vault's USDC out with withdrawFor or recoverUnclaimed"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: pause, limits, approver and the owner's USDC moves read."
  claims: "51ba4b87b4cf193aeb4d43ee398c054e272a731fe140e71e6ff14d3c8ba1d9c2"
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

withdraw (53-71) checks the pause flag, builds an EIP-712 digest over the recipient, amount, reference and deadline and requires ECDSA.recover to return approver (66); then it pays. setApprover (73) is the owner's; the owner can also move the USDC out with withdrawFor (87) or recoverUnclaimed (96). Not a proxy. The signed path is live: the vault is not paused, the approver is set, and the limits are 1 to 80,000 USDC per withdrawal. Rated MEDIUM (exposure rubric, step 3): a new vault; the owner can replace the approver meanwhile.

### Checks

- eth_getCode at block 26,700,000: 4,690 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x9af0232d757ee335a692a5348a9570582bd14426
- Sourcify for 0xf62615ccf1069bf31d9790b9a90432c9378b5b68: verified, name UniBridgeVault
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the vault holds no ETH and no priced token at the block; the owner can also transfer its USDC out with withdrawFor or recoverUnclaimed
- Ruled out: a caller check on withdrawals protecting the funds: the signature decides.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause, limits, approver and owner move functions read.
