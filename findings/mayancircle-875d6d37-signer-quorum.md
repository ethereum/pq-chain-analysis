---
id: mayancircle-875d6d37-signer-quorum
format: 2
title: "Mayan Circle pays bridged USDC on forgeable Wormhole guardian signatures"
status: confirmed
severity: CRITICAL
justification: "A forged message sends USDC on its way here to anyone; nothing in the contract can change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  name: "MayanCircle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x875d6d37ec55c8cf220b9e5080717549d8aa8eca#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 68
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop transfers through this contract, finish the open ones, and move to one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "wormhole"
  call: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "Mayan Circle verifies messages with Wormhole core"
  for:
  - what
  - evidence-1
- id: "immutable"
  source: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  file: "src/MayanCircle.sol"
  line: 18
  has: "IWormhole public immutable wormhole;"
  says: "the Wormhole verifier is immutable"
  for:
  - evidence-3
  - justification
- id: "verify"
  source: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  file: "src/MayanCircle.sol"
  line: 392
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);"
  says: "redeemWithFee requires a valid Wormhole message"
  for:
  - what
  - evidence-1
  - justification
- id: "rescue"
  source: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  file: "src/MayanCircle.sol"
  lines: [1051, 1055]
  has: "function rescueToken(address token, uint256 amount, address to) public { if (msg.sender != guardian) { revert Unauthorized(); } IERC20(token).safeTransfer(to, amount);"
  says: "only the guardian can move tokens the contract holds"
  for: [evidence-3, notes]
- id: "guardian"
  call: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  fn: "guardian()(address)"
  is: "0x933e3922e04d47a466e60a20e486b372b64f1ea8"
  says: "the guardian that can pause and rescue"
  for: [evidence-3, notes]
- id: "paused"
  call: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused at the block"
  for: [notes]
- id: "emitter"
  call: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  fn: "chainIdToEmitter(uint16)(bytes32)"
  args: ["1"]
  is: "0x15f7332bde6e694ea12a9b4fff9e610e36f24be8611f0066e661a8ccd74b0206"
  says: "Solana is a configured source emitter"
  for:
  - notes
- id: "caller"
  call: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  fn: "domainToCaller(uint32)(bytes32)"
  args: ["1"]
  is: "0x000000000000000000000000875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  says: "CCTP messages from that domain name Mayan Circle as their caller"
  for:
  - notes
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"]
  is: "22558161"
  says: "Mayan Circle holds about 22.56 USDC at the block"
  for: [notes, whose]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the Wormhole core recovers each guardian signature with ecrecover"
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
- id: "pause-fn"
  source: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  file: "src/MayanCircle.sol"
  lines: [1044, 1048]
  has: "function setPause(bool _pause) public { if (msg.sender != guardian) { revert Unauthorized(); } paused = _pause;"
  says: "only the guardian can pause new transfers"
  for: [action, notes]
- id: "refund-verify"
  source: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  file: "src/MayanCircle.sol"
  line: 657
  has: "wormhole.parseAndVerifyVM(encodedVm);"
  says: "a refund needs a verified message too"
  for: [notes]
- id: "usdt-dust"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"]
  is: 8478
  says: "the contract holds 0.008478 USDT, dust"
  for: [notes]
- id: "dai-dust"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"]
  is: 517259966762289
  says: "the contract holds 0.000517 DAI, dust"
  for: [notes]
- id: "steth-dust"
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"]
  is: 11
  says: "the contract holds a trace of stETH, dust"
  for: [notes]
- id: "fulfill-leftover"
  tx: "0x215d1ba163b259d2741766e225f39113303f6e2e855c073ad8db71af9a82276b"
  to: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  ok: true
  says: "a fulfillOrder left 22.22 USDC unspent in the contract"
  for: [whose]
- id: "eth-direct-1"
  tx: "0x85a7f704ff28d10806650bddb0425709ef74b90b2e5f7bb63e68e48d5e4be4ba"
  to: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  ok: true
  says: "a user sent the contract 0.0293 ETH directly"
  for: [whose]
- id: "eth-direct-2"
  tx: "0x0f4fad0f55875f759835efbcc0814ab0f88b43f1d5c8bdf6dd121c249f7230ff"
  to: "0x875d6d37ec55c8cf220b9e5080717549d8aa8eca"
  ok: true
  says: "a user sent the contract 0.00005 ETH directly"
  for: [whose]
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
  note: "tools/verify_card.py, another model, from --prepare: redeemWithFee and fulfillOrder verify through the immutable Wormhole core; no setter or upgrade exists, the guardian only pauses or rescues, and the 22.56 USDC is unspent swap input."
  claims: "eb9fd2fa7b9fb415f6b8400e0d72d90ddf57786e4d8661cd96434d8712dcd4e6"
related:
- mayancircle-875d6d37-rotate-signer-before-migrating
---

## What happens

This contract handles USDC that Circle's bridge delivers. It redeems bridged USDC and forwards it to the recipient a Wormhole message names, and Wormhole needs ECDSA signatures of 13 of 19 guardians. A quantum attacker who derives 13 keys can send itself users' USDC in transit.

## Evidence

- [The contract](https://etherscan.io/address/0x875d6d37ec55c8cf220b9e5080717549d8aa8eca#code) acts on a message only after the Wormhole core verifies it.
- [The core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 are enough.
- The core's address is [fixed](https://etherscan.io/address/0x875d6d37ec55c8cf220b9e5080717549d8aa8eca#code) in the code; the guardian can pause transfers and move tokens out, but cannot change it.

## Reviewer notes

### Mechanism

The message path calls parseAndVerifyVM on the immutable core, checks the emitter and pays by the message's fields. USDC passes through in one transaction; what stays at the block is unspent swap input and dust. The core is a proxy its guardians can upgrade; this contract isn't.

### Checks

- eth_getCode at block 26,700,000: 24,542 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x875d6d37ec55c8cf220b9e5080717549d8aa8eca: verified, name MayanCircle
- value at block 26,700,000: 0.03 ETH + 4 priced tokens = $68
- whose: the 22.56 USDC is mostly unspent swap input left by a fulfillOrder in block 25,850,026, and the 0.029 ETH came in two direct transfers; no fee lock holds it, so the holdings are users' (the rest is dust under 1% of the value).
- Ruled out: a setter for the Wormhole address: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards at the block: the Wormhole quorum and a registered emitter; the paused flag gates only new bridges and orders, not redeems or fee unlocks. A redirect also needs a real Circle message for this contract, so what is at stake is USDC in transit and the funds held here. The path is live.
- Who can fix it: nobody on the contract's own side. Mayan's guardian account can pause new transfers and move tokens the contract holds, not USDC on its way. A guardian-signed message sets the payout or the refund of a transfer on its way, so users can't leave without the forgeable keys. A new deployment protects only those who move to it. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards read; MEDIUM proposal kept (step 3: a new deployment, or Wormhole's guardians upgrading the core); whose is open.
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25), as the other Mayan Circle entries: nothing on this contract's own side can change the check.
- 2026-12-25: confirmed for #5399 at CRITICAL by a reader other than its finder: the guardian cannot change the verifier; whose read from the fulfillOrder and direct transfers; the rating holds under R1/R2.
