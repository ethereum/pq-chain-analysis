---
id: mayancircle-f18f9234-signer-quorum
format: 2
title: "Mayan Circle settles swaps on forgeable Wormhole guardian signatures"
status: confirmed
severity: CRITICAL
justification: "A forged message sends USDC on its way here to anyone; nothing in the contract can change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  name: "MayanCircle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf18f923480dc144326e6c65d4f3d47aa459bb41c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 53
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop transfers through this contract, finish the open ones, and move to one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "core"
  call: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract reads Wormhole core as its verifier"
  for:
  - what
  - evidence-1
- id: "verify"
  source: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  file: "src/MayanCircle.sol"
  line: 304
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);"
  says: "the contract accepts a message only after Wormhole verifies its guardian signatures"
  for:
  - what
  - evidence-1
  - justification
- id: "immutable"
  source: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  file: "src/MayanCircle.sol"
  line: 19
  has: "IWormhole public immutable wormhole;"
  says: "the Wormhole verifier is fixed at construction"
  for:
  - evidence-3
  - justification
- id: "no-setter"
  selector: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  fn: "setWormhole(address)"
  absent: true
  says: "there is no external Wormhole setter"
  for:
  - evidence-3
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core recovers each guardian signature with ecrecover"
  for:
  - what
  - evidence-2
  - justification
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "19 guardians need 13 signatures"
  for:
  - what
  - evidence-2
- id: "idx"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: "8"
  says: "the current guardian set is set 8"
  for:
  - notes
- id: "balance-0"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf18f923480dc144326e6c65d4f3d47aa459bb41c"]
  is: "327"
  says: "the contract holds this USDC balance"
  for: [notes, whose]
- id: "guardian"
  call: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  fn: "guardian()(address)"
  is: "0x933e3922e04d47a466e60a20e486b372b64f1ea8"
  says: "the guardian that can pause and rescue"
  for: [evidence-3, notes]
- id: "paused"
  call: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused at the block"
  for: [notes]
- id: "eth-direct"
  tx: "0x718862acbbd53a9c9efd40634c91166e64c08685670bdf48f8a152098f3d8713"
  to: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  ok: true
  says: "a user sent the contract 0.0343 ETH directly"
  for: [whose]
- id: "rescue-token"
  source: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  file: "src/MayanCircle.sol"
  lines: [887, 891]
  has: "function rescueToken(address token, uint256 amount, address to) public { if (msg.sender != guardian) { revert Unauthorized(); } IERC20(token).safeTransfer(to, amount);"
  says: "only the guardian can move tokens the contract holds"
  for: [evidence-3, notes]
- id: "pause-fn"
  source: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  file: "src/MayanCircle.sol"
  lines: [876, 880]
  has: "function setPause(bool _pause) public { if (msg.sender != guardian) { revert Unauthorized(); } paused = _pause;"
  says: "only the guardian can pause new transfers"
  for: [action, notes]
- id: "refund-verify"
  source: "0xf18f923480dc144326e6c65d4f3d47aa459bb41c"
  file: "src/MayanCircle.sol"
  line: 546
  has: "wormhole.parseAndVerifyVM(encodedVm);"
  says: "a refund needs a verified message too"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae21-638c-76a3-a0b8-560b4ccab351, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemWithFee, fulfillOrder, refund and unlockFee verify through the immutable Wormhole core; no setter or upgrade exists, and the 0.0343 ETH is a direct user transfer."
  claims: "42b97ddde48ac8ce4b8245c8bdb18acf8ffae464e9baf40d5b5357fb73a169f6"
related:
- mayancircle-f18f9234-rotate-signer-before-migrating
---

## What happens

This contract handles USDC that Circle's bridge delivers. It fills and settles cross-chain swaps of USDC as a Wormhole message says, and Wormhole needs ECDSA signatures of 13 of 19 guardians. A quantum attacker who derives 13 keys can send itself users' USDC in transit.

## Evidence

- [The contract](https://etherscan.io/address/0xf18f923480dc144326e6c65d4f3d47aa459bb41c#code) acts on a message only after the Wormhole core verifies it.
- [The core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 are enough.
- The core's address is [fixed](https://etherscan.io/address/0xf18f923480dc144326e6c65d4f3d47aa459bb41c#code) in the code; the guardian can pause transfers and move tokens out, but cannot change it.

## Reviewer notes

### Mechanism

The message path calls parseAndVerifyVM on the immutable core, checks the emitter and pays by the message's fields. USDC passes through in one transaction, so the balance at the block is small. The core is a proxy its guardians can upgrade; this contract isn't.

### Checks

- eth_getCode at block 26,700,000: 24,559 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xf18f923480dc144326e6c65d4f3d47aa459bb41c: verified, name MayanCircle
- value at block 26,700,000: 0.03 ETH + 1 priced token = $53
- whose: the 0.0343 ETH came in a direct transfer from an account, and the 0.000327 USDC is dust; the holdings are users'.
- Ruled out: a setter for the Wormhole address: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards at the block: the Wormhole quorum and a registered emitter; the paused flag gates only new bridges and orders, not redeems or fee unlocks. A redirect also needs a real Circle message for this contract, so what is at stake is USDC in transit and the funds held here. The path is live.
- Who can fix it: nobody on the contract's own side. Mayan's guardian account can pause new transfers and move tokens the contract holds, not USDC on its way. A guardian-signed message sets the payout or the refund of a transfer on its way, so users can't leave without the forgeable keys. A new deployment protects only those who move to it. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards read; MEDIUM proposal kept (step 3: a new deployment, or Wormhole's guardians upgrading the core); whose is open.
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25), as the other Mayan Circle entries: nothing on this contract's own side can change the check.
- 2026-12-25: confirmed for #5399 at CRITICAL by a reader other than its finder: the guardian cannot change the verifier; whose read from the direct ETH transfer and USDC dust; the rating holds under R1/R2.
