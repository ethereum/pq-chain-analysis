---
id: contract-fca9a2dc-wallets-fixed-signers
format: 2
title: "Smart wallet stops obeying its fixed key once that account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the key's account takes real code; it can send its own operation, so its wallet vouches first."
category: "migration-notice"
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-26
block: 26716000
contract:
  address: "0xfca9a2dc88dac5179cac61e08b207a68a07e907e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfca9a2dc88dac5179cac61e08b207a68a07e907e#code
  proxy_of: "0x2b893320cbcbebc660baa1ffc9c4d1b491d93302"
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose: "users"
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-locked"
action: "Move the wallet's funds out before the key's account takes code that can't vouch for its signatures."
evidence_level: "executed"
checks:
- id: owner-slot
  storage: "0xfca9a2dc88dac5179cac61e08b207a68a07e907e"
  slot: "0x0"
  is: "0x00000000000000000000000099cfddaa2deae1743a75c0f09a132fa1600ff4be"
  says: slot 0 holds the controller, the wallet's only signer
  for: [what, evidence-1]
- id: controller
  call: "0xfca9a2dc88dac5179cac61e08b207a68a07e907e"
  fn: controller()(address)
  is: "0x99cfddaa2deae1743a75c0f09a132fa1600ff4be"
  says: the wallet's controller is 0x99cfddaa
  for: [what, evidence-1]
- id: test-owner
  call: "0xfca9a2dc88dac5179cac61e08b207a68a07e907e"
  data: "0x19822f7c000000000000000000000000000000000000000000000000000000000000006033333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fca9a2dc88dac5179cac61e08b207a68a07e907e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041895b0c7edce75d36f8935fa32ca78e298deebd9c10e281a14a3e3eedfc4966794bb4ecbeebb784ec067c70f20975bca4b9d8fd54439337d9ef09a75f079e01b71c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  override:
    "0xfca9a2dc88dac5179cac61e08b207a68a07e907e":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: with a test key as controller, that key's ECDSA signature is accepted (0 is valid)
  for: [what, evidence-2, justification]
- id: wrong-key
  call: "0xfca9a2dc88dac5179cac61e08b207a68a07e907e"
  data: "0x19822f7c000000000000000000000000000000000000000000000000000000000000006033333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fca9a2dc88dac5179cac61e08b207a68a07e907e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041895b0c7edce75d36f8935fa32ca78e298deebd9c10e281a14a3e3eedfc4966794bb4ecbeebb784ec067c70f20975bca4b9d8fd54439337d9ef09a75f079e01b71c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the same signature is refused while the real controller is set
  for: [evidence-2, notes]
- id: init-once
  call: "0xfca9a2dc88dac5179cac61e08b207a68a07e907e"
  data: "0xc4d66de80000000000000000000000001563915e194d8cfba1943570603f7606a3115508"
  from: "0x0f2b4b9044b7584e5f60c74f529ca994cce73d28"
  reverts_with: "SweepAccount: initialized"
  says: even its factory cannot set another controller
  for: [action, justification, evidence-3]
- id: sweep-guard
  call: "0xfca9a2dc88dac5179cac61e08b207a68a07e907e"
  data: "0xf5a31e6d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1563915e194d8cfba1943570603f7606a3115508"
  reverts: true
  says: nobody but the EntryPoint can make it pay
  for: [what, notes]
- id: nonce
  call: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  fn: getNonce(address,uint192)(uint256)
  args:
  - "0xfca9a2dc88dac5179cac61e08b207a68a07e907e"
  - 0
  is: 1
  says: the wallet has run one operation
  for: [whose, notes]
- id: deposit
  call: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  fn: balanceOf(address)(uint256)
  args:
  - "0xfca9a2dc88dac5179cac61e08b207a68a07e907e"
  is: 503742768185704
  says: it has 0.0005 ETH left in the EntryPoint for fees
  for: [whose, notes]
- id: handleops-open
  call: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: this EntryPoint runs a bundle sent by a caller with code, so the owner can send its own operation
  for: [what, justification]
sources:
- study: ecrecover-caller-census
  who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: wallet takes only EntryPoint v0.8, whose handleOps accepts a caller with code (check passes), so the controller vouches first (covered); funds-locked if unprepared"
  claims: "5230a67b1c983175aadca27963bbcf70a4055ce2ac06c984af260ceb47eb684a"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the controller sends its own operation to EntryPoint v0.8 from its wallet, which takes handleOps from a caller with code (check handleops-open), so that wallet vouches first; a taker asking isValidSignature calls the controller's wallet first. What is at stake, the 0.0005 ETH fee deposit, is the controller's own."
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Controller in slot 0, initialize refuses a second set; EntryPoint v0.8 takes handleOps from a caller with code, so the controller vouches; covered, its own 0.0005 ETH fee deposit at stake."
  claims: "5230a67b1c983175aadca27963bbcf70a4055ce2ac06c984af260ceb47eb684a"
related: []
---

## What happens

This ERC-4337 smart wallet runs an operation only when its controller signed it with ECDSA, and no function replaces that controller. If the controller's account takes real code, it can still send its own operation, so its wallet vouches first. One that can't vouch loses the wallet.

## Evidence

- The [wallet](https://etherscan.io/address/0xfca9a2dc88dac5179cac61e08b207a68a07e907e#code) stores one address in its first slot, its controller, and checks every operation against it.
- In a simulation on [its code](https://etherscan.io/address/0x2b893320cbcbebc660baa1ffc9c4d1b491d93302#code), a test key put in its place signs an operation and the wallet accepts it; with the real controller set, it refuses.
- [initialize](https://etherscan.io/address/0x2b893320cbcbebc660baa1ffc9c4d1b491d93302#code) refuses to set another controller, even for the factory that made the wallet, and the code has no other setter.

## Reviewer notes

### Mechanism

A 45-byte EIP-1167 clone of 0x2b893320cbcbebc660baa1ffc9c4d1b491d93302. validateUserOp takes only EntryPoint v0.8, recovers a 65-byte signature over the operation's hash and compares the signer with slot 0. A second function (0xf5a31e6d, EntryPoint only) sweeps tokens and ETH to the places the operation names. isValidSignature makes the same check for outside callers. initialize takes only the factory 0x0f2b4b90, once.

### Checks

- eth_getCode at block 26,716,000: 45 bytes
- EIP-1167 clone of 0x2b893320cbcbebc660baa1ffc9c4d1b491d93302 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,716,000: no answer
- Sourcify and Etherscan for 0xfca9a2dc88dac5179cac61e08b207a68a07e907e: not verified
- Sourcify and Etherscan for 0x2b893320cbcbebc660baa1ffc9c4d1b491d93302: not verified
- value at block 26,716,000: 0.00 ETH + 0 priced tokens = $0
- Copies: 0x8aeb534f runs the same code with its own controller.
- Covered by the amended EIP-8151: the controller can send its own operation to EntryPoint v0.8, which takes handleOps from a caller with code, and the wallet's code never reads the transaction's origin.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26716000.
- 2026-12-26: read for #5655; the review could not read it at its own block, where it had no code yet.
- 2026-12-27: sorted for #5758: covered by the vouch; moved to fixed/.
