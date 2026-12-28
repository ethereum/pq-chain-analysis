---
id: nativebridge-cd016c75-signer-key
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
  address: "0xcd016c75d09057830e365d6dabb951fc4e3b60f3"
  name: "NativeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcd016c75d09057830e365d6dabb951fc4e3b60f3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7"
value:
  usd: 0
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
  source: "0xcd016c75d09057830e365d6dabb951fc4e3b60f3"
  file: "src/periphery/NativeBridge.sol"
  line: 543
  has: "address recoveredSigner = ECDSA.recover(_hashTypedDataV4(structHash), signature);"
  says: "_verifySignature recovers a signer with ECDSA"
  for: [what, evidence-1, justification, action]
- id: "match"
  source: "0xcd016c75d09057830e365d6dabb951fc4e3b60f3"
  file: "src/periphery/NativeBridge.sol"
  line: 545
  has: "require(signers[recoveredSigner], ErrorsLib.InvalidSignature());"
  says: "the recovered address must be an address on the signer list it keeps"
  for: [evidence-1, what]
- id: "setter"
  source: "0xcd016c75d09057830e365d6dabb951fc4e3b60f3"
  file: "src/periphery/NativeBridge.sol"
  line: 430
  has: "function setSigner"
  says: "setSigner changes who may sign"
  for: [evidence-2]
- id: "refund"
  source: "0xcd016c75d09057830e365d6dabb951fc4e3b60f3"
  file: "src/periphery/NativeBridge.sol"
  lines: [353, 363]
  has: "_verifySignature(keccak256(abi.encode(REFUND_ORDER_TYPEHASH, msg.sender, quoteId)), refundSignature);"
  says: "a refund needs one signature, then returns the order"
  for: [what, evidence-1, justification]
- id: "owner"
  call: "0xcd016c75d09057830e365d6dabb951fc4e3b60f3"
  fn: "owner()(address)"
  is: "0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7"
  says: "the owner"
  for: [evidence-2]
- id: "set-signer"
  call: "0xcd016c75d09057830e365d6dabb951fc4e3b60f3"
  data: "0x31cb610500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7"
  is: "0x"
  says: "the owner can add a signer"
  for: [evidence-2, justification]
- id: "set-signer-other"
  call: "0xcd016c75d09057830e365d6dabb951fc4e3b60f3"
  data: "0x31cb610500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5284, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: refund recovers one backend EIP-712 signature with ECDSA, requires a stored signer and returns the order; setSigner is onlyOwner. The other card at this address is PQ-17, a different issue."
  claims: "950edf1b64cdf72d5914bf9b31627ffa8485fe27ab213fc79dc514f9806363fa"
related:
- nativebridge-cd016c75-rotate-signer-before-migrating
---

## What happens

This bridge locks users' tokens for a market maker's swap. It refunds an order when one backend key signs with ECDSA. A quantum attacker who derives that key can take a refund of an order the market maker already filled, out of the tokens held here.

## Evidence

- [refund](https://etherscan.io/address/0xcd016c75d09057830e365d6dabb951fc4e3b60f3#code) recovers the signature with ECDSA, requires a stored signer and sends the order's tokens back.
- The [owner](https://etherscan.io/address/0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7) can add and remove signers, who still sign with ECDSA.

## Reviewer notes

### Mechanism

refund (NativeBridge.sol 353-366) and refundExternalBridge (373-420) wait for the refund buffer, then _verifySignature (542-545) recovers an EIP-712 signature with ECDSA and requires signers[recovered]; the order's tokens go back to its sender. An attacker who opens an order can take the market maker's fill on the other chain and the refund here. setSigner is the owner's. Not a proxy. Rated MEDIUM (exposure rubric, step 3): a new deployment.

### Checks

- eth_getCode at block 26,700,000: 20,609 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7
- Etherscan for 0xcd016c75d09057830e365d6dabb951fc4e3b60f3: verified, name NativeBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: refunding someone else's order: the refund goes to the order's own sender.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed for #5284 by siriusthemaster:reader-5284 (Grok). The verified NativeBridge source supports the card as filed: refund verifies one backend EIP-712 ECDSA signature and pays the order sender; setSigner is onlyOwner; the bridge is not paused. MEDIUM kept.
