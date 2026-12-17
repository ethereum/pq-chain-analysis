---
id: limitordermanager-112873b3-limit-order-signature
format: 2
title: f(x) limit orders still take makers' old ECDSA keys after they move to code
status: candidate
severity: MEDIUM
justification: "Medium: an old ECDSA key still moves a maker's approved fxUSD and position; a timelocked upgrade can fix it"
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x112873b395b98287f3a4db266a58e2d01779ad96"
  name: "LimitOrderManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x112873b395b98287f3a4db266a58e2d01779ad96#code
  proxy_of: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9b54b7703551d9d0ced177a78367560a8b2edda4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the implementation to ask ERC-1271 first when the maker has code, and use ECDSA only for makers without code
evidence_level: source
checks:
- id: ecdsa-first
  source: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  file: contracts/limit-order/LimitOrderManager.sol
  line: 291
  has: "if ((signature.length != 65 && signature.length != 64) || ECDSA.recover(orderHash, signature) != order.maker) {"
  says: a 64- or 65-byte signature that ECDSA recovers to the maker passes before anything else is asked
  for: [what, evidence-1, justification, action, notes]
- id: erc1271-after
  source: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  file: contracts/limit-order/LimitOrderManager.sol
  line: 293
  has: "bytes4 result = IERC1271(order.maker).isValidSignature(orderHash, signature);"
  says: the maker's ERC-1271 is asked only inside the branch where the ECDSA test failed
  for: [what, evidence-1, action, notes]
- id: fill-checks-sig
  source: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  file: contracts/limit-order/LimitOrderManager.sol
  line: 159
  has: "_checkSignature(order, orderHash, signature);"
  says: fillOrder checks the order's signature this way
  for: [what, evidence-1, notes]
- id: pull-fxusd
  source: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  file: contracts/limit-order/LimitOrderManager.sol
  line: 328
  has: "IERC20(fxUSD).safeTransferFrom(order.maker, address(this), uint256(fxUSDDelta));"
  says: a fill pulls the signed amount of fxUSD from the maker
  for: [what, evidence-2, justification, notes]
- id: pull-position
  source: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  file: contracts/limit-order/LimitOrderManager.sol
  line: 333
  has: "IERC721(order.pool).transferFrom(order.maker, address(this), order.positionId);"
  says: a fill takes the maker's position NFT named in the order
  for: [what, evidence-2, justification, notes]
- id: operate
  source: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  file: contracts/limit-order/LimitOrderManager.sol
  line: 366
  has: "IPoolManager(manager).operate(order.pool, execution.positionId, collDelta, debtDelta)"
  says: the signed collateral and debt changes run on that position through the pool manager
  for: [what, evidence-2, notes]
- id: pay-taker
  source: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  file: contracts/limit-order/LimitOrderManager.sol
  line: 370
  has: "_transferToken(makingToken, _msgSender(), takingAmount);"
  says: the filler receives the order's making token
  for: [what, evidence-2, notes]
- id: name
  source: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  file: contracts/limit-order/LimitOrderManager.sol
  line: 106
  has: "__EIP712_init(\"f(x) Limit Order Manager\", \"1\");"
  says: the contract signs orders under the name f(x) Limit Order Manager
  for: [what]
- id: old-key-passes
  call: "0x112873b395b98287f3a4db266a58e2d01779ad96"
  data: "0x4879c2f30000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418947ef03d7fb064bc06a7990af508f7c0b90ceefad75fb0e2cb9734ef74dd8793fc78e6bfdca54dd382e0fd190516bab7b50d19cfa09580004f07ce773c16a111c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x036955ca"
  override:
    "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf":
      code: "0x60206000f3"
  says: with code at the maker that refuses every ERC-1271 signature, its own ECDSA signature passes and the fill stops later at the nonce check
  for: [what, evidence-1, justification, action, notes]
- id: other-key-fails
  call: "0x112873b395b98287f3a4db266a58e2d01779ad96"
  data: "0x4879c2f30000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004108d5adec8739b37b19c2d785e47c0af58f4f743078f959374fdd00082e7d204f57ecc7b7dc28d57a940a26bb7b075c84219f3a75a9b6f0964e0dafb92edd50161c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x886ad358"
  override:
    "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf":
      code: "0x60206000f3"
  says: the same order signed by another key reverts with ErrBadSignature, so the check above passed on the maker's key
  for: [what, evidence-1, notes]
- id: managers-in-code
  bytecode: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  has: "7f000000000000000000000000250893ca4ba5d05626c785e8da758026928fcd24"
  says: the implementation code pushes this pool manager address as an immutable
  for: [notes]
- id: managers-in-code-2
  bytecode: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  has: "7f000000000000000000000000acdc0ab51178d0ae8f70c1ead7d3cf5421fdd66d"
  says: the implementation code pushes this second pool manager address as an immutable
  for: [notes]
- id: long-unpaused
  call: "0x250893ca4ba5d05626c785e8da758026928fcd24"
  fn: paused()(bool)
  is: "false"
  says: one of the two pool manager addresses built into the implementation is not paused
  for: [what, notes]
- id: short-unpaused
  call: "0xacdc0ab51178d0ae8f70c1ead7d3cf5421fdd66d"
  fn: paused()(bool)
  is: "false"
  says: the other pool manager address built into the implementation is not paused
  for: [what, notes]
- id: impl
  storage: "0x112873b395b98287f3a4db266a58e2d01779ad96"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42"
  says: the proxy runs the LimitOrderManager implementation
  for: [evidence-1, evidence-3, action, notes]
- id: admin-owner
  call: "0x9b54b7703551d9d0ced177a78367560a8b2edda4"
  fn: owner()(address)
  is: "0x68863fb8855b04509a835082478d6e3d0be4e61a"
  says: the proxy's admin contract is owned by a timelock
  for: [evidence-3, justification, action, notes]
- id: delay
  call: "0x68863fb8855b04509a835082478d6e3d0be4e61a"
  fn: getMinDelay()(uint256)
  is: "259200"
  says: the timelock waits at least three days before an upgrade runs
  for: [evidence-3, justification, notes]
- id: role
  call: "0x112873b395b98287f3a4db266a58e2d01779ad96"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x68863fb8855b04509a835082478d6e3d0be4e61a"]
  is: "true"
  says: the same timelock holds the contract's default admin role
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The f(x) Limit Order Manager fills a maker's signed order by pulling the maker's approved fxUSD or position and changing that position. It tries ECDSA before ERC-1271, so a maker who moved to a smart account stays exposed: a quantum attacker with the old key signs an order that sells it cheaply.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42#code) accepts a signature that ECDSA recovers to the maker, and asks the maker's ERC-1271 only if that fails.
- [fillOrder](https://etherscan.io/address/0xf01ccea9704ca0aca3d2982dbb6b40bad7075c42#code) pulls the maker's fxUSD and position NFT, runs the signed collateral and debt changes, and pays the filler.
- The [proxy admin](https://etherscan.io/address/0x9b54b7703551d9d0ced177a78367560a8b2edda4#readContract) that can upgrade it is owned by a timelock with a three-day delay.

## Reviewer notes

### Mechanism

fillOrder (line 148) validates the order's sign rules, deadline and, when triggerPrice is not zero, the pool's oracle price; then _checkSignature (lines 290-301). A 64- or 65-byte signature that ECDSA.recover maps to order.maker passes at once; the maker's ERC-1271 is asked only when that fails and the maker has code. Then the maker's nonce and the order's fill status are checked, and _fillOrder pulls the maker's fxUSD (line 328) and position NFT (line 333), runs operate on the long or short pool manager with the signed deltas (line 366), pays the filler the making token (line 370) and returns the position. The signer sets the deltas and so the price, and a zero triggerPrice skips the oracle test. What can be taken is what each maker approved to this contract. The address is a transparent proxy; its admin contract is owned by a timelock (three-day delay) that also holds the default admin role, so an upgrade can change the check.

### Checks

- Header facts: this address alone, at block 26,640,000.
- The path is live at the block: an eth_call of fillOrder for a maker given code that refuses every ERC-1271 signature passes the maker's own ECDSA signature and reverts later with ErrOrderNonceExpired; the same order signed by another key reverts with ErrBadSignature. Both pool manager addresses built into the implementation report paused() false.
- The contract itself holds nothing priced; makers' approvals were not measured.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.

### Questions

- How much fxUSD and how many positions have makers approved to this contract at the block? Not measured, so value.whose is left empty.
