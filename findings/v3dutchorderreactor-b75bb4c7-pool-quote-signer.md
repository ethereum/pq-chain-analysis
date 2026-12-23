---
id: v3dutchorderreactor-b75bb4c7-pool-quote-signer
format: 2
title: "PancakeSwap X V3 reactor lets a forged ECDSA cosigner set swappers' fill terms"
status: confirmed
severity: MEDIUM
justification: "The immutable reactor trusts one ECDSA cosigner per order; only a new reactor swappers move to fixes it: MEDIUM."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  name: "V3DutchOrderReactor"
  project: pancakeswap
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x21835332cbdf1b3530fae9f6cd66feb9477dfc02"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a reactor that checks the cosigner with ERC-1271 or a post-quantum scheme, and route new orders to it."
evidence_level: source
checks:
- id: verify
  source: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  file: "src/lib/CosignerLib.sol"
  line: 19
  has: "address signer = ECDSA.recover(data, cosignature);"
  says: the cosignature is recovered with ECDSA
  for: [what, evidence-1, justification, action]
- id: compare
  source: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  file: "src/lib/CosignerLib.sol"
  line: 20
  has: "if (cosigner != signer) revert InvalidCosignature();"
  says: it must recover to the order's cosigner
  for: [what, evidence-1, justification, action]
- id: call
  source: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  file: "src/reactors/V3DutchOrderReactor.sol"
  line: 159
  has: "CosignerLib.verify(order.cosigner, order.cosignerDigest(orderHash), order.cosignature);"
  says: every order is cosigned
  for: [what, justification]
- id: decay
  source: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  file: "src/reactors/V3DutchOrderReactor.sol"
  line: 70
  has: "outputs: order.baseOutputs.decay(order.cosignerData.decayStartBlock, blockNumberish),"
  says: the cosigned start block sets how far outputs have decayed
  for: [what, evidence-2]
- id: exclusive
  source: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  file: "src/reactors/V3DutchOrderReactor.sol"
  line: 75
  has: "order.cosignerData.exclusiveFiller,"
  says: the cosigner picks the exclusive filler
  for: [what, evidence-2]
- id: floor
  source: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  file: "src/reactors/V3DutchOrderReactor.sol"
  line: 111
  has: "revert InvalidCosignerOutput();"
  says: cosigned outputs cannot go below the swapper's signed start amounts
  for: [evidence-2, notes]
- id: project
  ref: "https://github.com/pancakeswap/pancake-developer/blob/e4778927f6e69ae6c1d90de08265c1d405f93703/docs/pages/contracts/unified-swap-api/pcsx-addresses.mdx"
  says: PancakeSwap's docs list this address as the V3DutchOrderReactor of PancakeSwap X and 0x88815caf as its Ethereum MultiReactorRouter
  for: [project]
- id: owner
  call: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  fn: owner()(address)
  is: "0x21835332cbdf1b3530fae9f6cd66feb9477dfc02"
  says: the reactor's owner Safe at the block
  for: [project, notes]
- id: router-owner
  call: "0x88815caf0b12208585832b693841c9da19c91687"
  fn: owner()(address)
  is: "0x21835332cbdf1b3530fae9f6cd66feb9477dfc02"
  says: PancakeSwap's Ethereum MultiReactorRouter has the same owner Safe
  for: [project, notes]
- id: witness
  source: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  file: "src/reactors/V3DutchOrderReactor.sol"
  lines: [84, 91]
  has: "permit2.permitWitnessTransferFrom( order.toPermit(), order.transferDetails(to), order.info.swapper, order.hash, V3DutchOrderLib.PERMIT2_ORDER_TYPE, order.sig )"
  says: the swapper's own Permit2 witness signature moves the swapper's input tokens
  for: [what, notes, whose]
- id: orderhash
  source: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  file: "src/lib/V3DutchOrderLib.sol"
  lines: [199, 209]
  has: "ORDER_TYPE_HASH, order.info.hash(), order.cosigner,"
  says: the cosigner is part of the order hash the swapper signs, so each order names its own cosigner
  for: [what, notes, justification, action]
- id: fills
  logs: "0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3"
  topic: "0x78ad7ec0e9f89e74012afa58738b6b661c024cb0fd185ee2f616c0a28924bd66"
  from: 26600000
  to: 26650000
  min: 1
  says: the reactor emitted Fill in the 50,000 blocks before the block, so its cosigner check is live
  for: [what, notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CosignerLib.verify recovers each cosignature with ECDSA against order.cosigner; the order hash names the cosigner and Fill logs show the path live; all checks re-ran ok."
  claims: "c579c719a0c4d4143d37c40ee6937256393615448e1365758f6a0e41f8c209c8"
related: [v2dutchorderreactor-00000011-uniswapx-cosigner, v3dutchorderreactor-b75bb4c7-rotate-signer-before-migrating]
---

## What happens

This reactor fills swappers' Dutch orders only with a cosignature that ECDSA recovers to the order's cosigner. The cosigner picks the exclusive filler and the decay start. A quantum attacker who forges the cosigner fills open orders at the swapper's worst signed amounts.

## Evidence

- The [reactor's code](https://etherscan.io/address/0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3#code) recovers each cosignature with ECDSA and reverts unless it equals the order's cosigner.
- The [cosigned data](https://etherscan.io/address/0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3#code) sets the decay start and the exclusive filler; cosigned outputs cannot go below the swapper's signed start amounts.

## Reviewer notes

### Mechanism

resolve (V3DutchOrderReactor.sol from line 56) hashes the order and calls _validateOrder, which runs CosignerLib.verify (line 159): ECDSA.recover over the order hash and cosigner data must equal order.cosigner (CosignerLib.sol lines 19-20). Cosigned amounts may only improve on the swapper's start amounts (lines 94-115), then outputs decay from cosignerData.decayStartBlock (lines 69-70) and handleExclusiveOverrideBlock applies the cosigned exclusive filler (lines 74-78). A forged cosignature with an early start block and the attacker as exclusive filler takes the swapper's slippage. The swapper's tokens move only on the swapper's own Permit2 signature (lines 83-92); the cosigner is named in the order hash the swapper signs (V3DutchOrderLib lines 199-209), so there is no setter. State at the block: live, with Fill emitted in the 50,000 blocks before the block. The reactor holds no funds, so the fix is a new reactor: MEDIUM.

### Checks

- eth_getCode at block 26,650,000: 18,619 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,650,000: 0x21835332cbdf1b3530fae9f6cd66feb9477dfc02
- Sourcify/Blockscout/Routescan for 0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3: verified, name V3DutchOrderReactor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Fill logs in blocks 26,600,000 to 26,650,000: 7, the last at block 26,633,290.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: judgment written for discover task #3338 by casparschwa's agent.
