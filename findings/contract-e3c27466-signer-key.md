---
id: contract-e3c27466-signer-key
format: 2
title: "Vault releases deposits on one of two validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "One forged key releases the deposits; the code is fixed, but the validators still sign and can move them."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe3c27466943903b390d06cddb265263091b2d752"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe3c27466943903b390d06cddb265263091b2d752#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a vault that checks post-quantum validator signatures and release the deposits to it."
evidence_level: bytecode
checks:
- id: "validators"
  call: "0xe3c27466943903b390d06cddb265263091b2d752"
  fn: "getValidators()(address[])"
  is: ["0x82c4e688d52f4a6a1a2fede737d29cb5ff25495d", "0x7864a654505f2e2d7e5c2fe33014df2c25c2fee4"]
  says: "the stored validator list holds two addresses"
  for: [what, justification, notes]
- id: "threshold"
  call: "0xe3c27466943903b390d06cddb265263091b2d752"
  fn: "threshold()(uint256)"
  is: "1"
  says: "one validator signature is enough"
  for: [what, notes]
- id: "sel-release"
  selector: "0xe3c27466943903b390d06cddb265263091b2d752"
  fn: "release(address,address,uint256,uint256,bytes[])"
  says: "the code has the signed release function"
  for: [what, notes]
- id: "sel-setval"
  selector: "0xe3c27466943903b390d06cddb265263091b2d752"
  fn: "setValidators(address[],uint256,uint256,bytes[])"
  says: "the code has the signed validator rotation"
  for: [what, justification, notes]
- id: "tag-setval"
  bytecode: "0xe3c27466943903b390d06cddb265263091b2d752"
  has: "5345545f56414c494441544f5253"
  says: "the rotation signs a SET_VALIDATORS tag"
  for: [justification, notes]
- id: "setval-sig"
  call: "0xe3c27466943903b390d06cddb265263091b2d752"
  data: "0xb73ad9c500000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004151ed14554c73c439b937a3442df9ed9e80b15fff50d18dea4aff0617f30818760ad7166b5dc5738b432d82068aa1cc9f79e79378ad970933565055128b706b681c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "CreditChainVault: insufficient distinct valid signatures"
  says: "a rotation signed by a key outside the validator list is refused"
  for: [evidence-1, what, justification, notes]
- id: "release-sig"
  call: "0xe3c27466943903b390d06cddb265263091b2d752"
  data: "0x9a46411c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004151ed14554c73c439b937a3442df9ed9e80b15fff50d18dea4aff0617f30818760ad7166b5dc5738b432d82068aa1cc9f79e79378ad970933565055128b706b681c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "CreditChainVault: insufficient distinct valid signatures"
  says: "a release signed by a key outside the validator list is refused"
  for: [evidence-1, what, justification, action, notes]
- id: "deposit"
  tx: "0xc783742de753d60771da5e2f981164fb862257ec23351f10073d8e4bc48fb016"
  to: "0xe3c27466943903b390d06cddb265263091b2d752"
  ok: true
  says: "an outside account deposited about 0.0164 ETH into the vault"
  for: [what, whose, notes]
- id: "recent"
  tx: "0x54435f065cd686131613aa2e0d19a69c29e64b8d2cabcd91e148a2ea433f5ce5"
  to: "0xe3c27466943903b390d06cddb265263091b2d752"
  ok: true
  says: "a signed release succeeded in block 25,883,101"
  for: [evidence-2, justification, action, what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: vault releases deposits on one of two validators' forgeable signatures."
  claims: "f9978ce9f1db0063ae087be3bc26ab23c1fcd8b5040f94241def24bae6eea849"
related:
- contract-e3c27466-rotate-signer-before-migrating
---

## What happens

This vault holds deposited ETH and tokens and releases them when one of its two validators signs with ECDSA. The same signature can replace the validators. A quantum attacker who derives either key can sign everything over to any address.

## Evidence

- [Release and setValidators](https://etherscan.io/address/0xe3c27466943903b390d06cddb265263091b2d752#code) refuse a signature from a key outside the stored validator list.
- [A signed release](https://etherscan.io/tx/0x54435f065cd686131613aa2e0d19a69c29e64b8d2cabcd91e148a2ea433f5ce5) paid out in August 2026.

## Reviewer notes

### Mechanism

Unverified code; its strings name it CreditChainVault. release (0x9a46411c) sends ETH or tokens and setValidators (0xb73ad9c5) replaces the list; each needs threshold (1) signatures, recovers each with ecrecover, and refuses a used id. No owner and no proxy. The signed path is live: two validators and threshold 1 are set, and release is open to any account. The last release was in block 25,883,101. Rated MEDIUM (exposure rubric, step 3): a new vault, which the validators can release the deposits to.

### Checks

- eth_getCode at block 26,700,000: 14,321 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xe3c27466943903b390d06cddb265263091b2d752: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the vault holds 0.000155 ETH at the block (value.basis escrow; value.usd stays 0)
- Ruled out: an owner path: none is in the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; value basis set to escrow.
