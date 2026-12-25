---
id: nativebridge-5d476638-signer-key
format: 2
title: "Swap bridge refunds locked orders on one forgeable backend key"
status: confirmed
severity: MEDIUM
justification: "One forged key refunds orders already filled; the owner can replace it by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  name: "NativeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d4766387056a448abf45c1a8c536487a53b716a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum signatures on refunds."
evidence_level: source
checks:
- id: "recover"
  source: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  file: "src/periphery/NativeBridge.sol"
  line: 545
  has: "address recoveredSigner = ECDSA.recover(_hashTypedDataV4(structHash), signature);"
  says: "_verifySignature recovers a signer with ECDSA"
  for: [what, evidence-1, justification, action]
- id: "match"
  source: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  file: "src/periphery/NativeBridge.sol"
  line: 547
  has: "require(signers[recoveredSigner], ErrorsLib.InvalidSignature());"
  says: "the recovered address must be an address on the signer list it keeps"
  for: [evidence-1, what]
- id: "setter"
  source: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  file: "src/periphery/NativeBridge.sol"
  line: 432
  has: "function setSigner"
  says: "setSigner changes who may sign"
  for: [evidence-2]
- id: "refund"
  source: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  file: "src/periphery/NativeBridge.sol"
  lines: [355, 365]
  has: "_verifySignature(keccak256(abi.encode(REFUND_ORDER_TYPEHASH, msg.sender, quoteId)), refundSignature);"
  says: "a refund needs one signature, then returns the order"
  for: [what, evidence-1, justification]
- id: "owner"
  call: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  fn: "owner()(address)"
  is: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  says: "the owner"
  for: [evidence-2]
- id: "signer-set"
  call: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  fn: "signers(address)(bool)"
  args: ["0x03f00297c1cba2d732cd8f40a1ea5b7c5d8aa865"]
  is: true
  says: "a backend signer is stored"
  for: [what]
- id: "set-signer"
  call: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  data: "0x31cb610500000000000000000000000003f00297c1cba2d732cd8f40a1ea5b7c5d8aa8650000000000000000000000000000000000000000000000000000000000000000"
  from: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  is: "0x"
  says: "the owner can remove a signer"
  for: [evidence-2, justification]
- id: "set-signer-other"
  call: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  data: "0x31cb610500000000000000000000000003f00297c1cba2d732cd8f40a1ea5b7c5d8aa8650000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification]
- id: "signed-refund"
  call: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  data: "0xf9b068d7424242424242424242424242424242420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041899afe4db4f31b26be37a0e10a8c4b21848bda08fe206aa0151151bb4a21d8661f1c5e4b3247d2d0f4b2d091448c1188e07a9b1c208ee7df129469644c8233df1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x612b7be154a64292aae070aaa86fcd66ba218071"
  override: {"0x5d4766387056a448abf45c1a8c536487a53b716a": {"stateDiff": {"0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a3303c": "0x000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071", "0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a3303d": "0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7", "0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a3303e": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a3303f": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a33040": "0x0000000000000000000000010000000000000000000000000000000000000000", "0x234817382b1acd83c799052707c3533fb309ad477da673acc453899f2c3acee8": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "a refund of a test order of 1 USDT, signed by a test key set as signer, pays the sender out of the bridge's USDT"
  for: [what, evidence-1, justification, notes]
- id: "signed-refund-refused"
  call: "0x5d4766387056a448abf45c1a8c536487a53b716a"
  data: "0xf9b068d7424242424242424242424242424242420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041899afe4db4f31b26be37a0e10a8c4b21848bda08fe206aa0151151bb4a21d8661f1c5e4b3247d2d0f4b2d091448c1188e07a9b1c208ee7df129469644c8233df1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x612b7be154a64292aae070aaa86fcd66ba218071"
  override: {"0x5d4766387056a448abf45c1a8c536487a53b716a": {"stateDiff": {"0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a3303c": "0x000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071", "0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a3303d": "0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7", "0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a3303e": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a3303f": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x80a77782626a125a9c6f8012bde6b67b316566a97b8bf4f016123c09c7a33040": "0x0000000000000000000000010000000000000000000000000000000000000000"}}}
  reverts_with: "0x8baa579f"
  says: "the same refund of the same order reverts with InvalidSignature while the test key is not a signer"
  for: [what, evidence-1]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-refund pays a test order back on a test signer and signed-refund-refused reverts otherwise; setter and set-signer show the owner swaps signers"
  claims: "8b273beae663f7870ed6edbc8966ff8fa46e7d4a0cda1ef5731e20248f4e3382"
related:
- nativebridge-5d476638-rotate-signer-before-migrating
---

## What happens

This bridge locks users' tokens for a market maker's swap. It refunds an order when one backend key signs with ECDSA. A quantum attacker who derives that key can take a refund of an order the market maker already filled, out of the tokens held here.

## Evidence

- [refund](https://etherscan.io/address/0x5d4766387056a448abf45c1a8c536487a53b716a#code) recovers the signature with ECDSA, requires a stored signer and sends the order's tokens back.
- The [owner](https://etherscan.io/address/0x83fc28e6962e41e38f7854308eff827e3f6b906b) can add and remove signers, who still sign with ECDSA.

## Reviewer notes

### Mechanism

refund (NativeBridge.sol 355-368) and refundExternalBridge (375-422) wait for the refund buffer, then _verifySignature (544-547) recovers an EIP-712 signature with ECDSA and requires signers[recovered]; the order's tokens go back to its sender: a refund of a test order, signed by a test key set as signer, pays out. An attacker who opens an order can take the market maker's fill on the other chain and the refund here. setSigner is the owner's. Not a proxy. Rated MEDIUM (exposure rubric, step 3): a new deployment.

### Checks

- eth_getCode at block 26,700,000: 20,823 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x83fc28e6962e41e38f7854308eff827e3f6b906b
- Sourcify for 0x5d4766387056a448abf45c1a8c536487a53b716a: verified, name NativeBridge
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $3
- Ruled out: refunding someone else's order: the refund goes to the order's own sender.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked by a second reader with a refund signed by a test key; MEDIUM kept.
