---
id: nativebridge-cebfc5df-signer-key
format: 2
title: "Swap bridge refunds locked orders on two forgeable signer keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys refund orders already filled; the owner can first move the tokens to a bridge with another check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  name: "NativeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
value:
  usd: 21938
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the locked tokens to a bridge that checks post-quantum signatures on refunds, and unpause nothing before that."
evidence_level: source
checks:
- id: "rec-backend"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [681, 683]
  has: "require(signers[recoveredSigner], ErrorsLib.InvalidSignature());"
  says: "the backend signature is recovered with ECDSA and must be in the stored signers list"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "rec-mm"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [672, 674]
  has: "require(marketMakerSigners[recoveredSigner], ErrorsLib.InvalidSignature());"
  says: "the market maker signature is recovered with ECDSA and must be in the stored list"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "refund-mm"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [593, 594]
  has: "_verifyMMSignature(mmStructHash, mmSignature);"
  says: "a refund first checks a market maker signature"
  for:
  - what
  - evidence-1
- id: "refund-backend"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [597, 602]
  has: "IERC20(order.token).safeTransfer(order.refundTo, order.amount);"
  says: "then a backend signature, and only then pays the order back"
  for:
  - what
  - evidence-1
- id: "set-signer"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [443, 448]
  has: "function setSigner(address signer, bool isSigner) public onlyOwner {"
  says: "the owner adds or removes a backend signer"
  for:
  - evidence-2
- id: "set-mm"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [453, 458]
  has: "function setMarketMakerSigner(address signer, bool isSigner) external onlyOwner {"
  says: "the owner adds or removes a market maker signer"
  for:
  - evidence-2
- id: "unpause"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [524, 526]
  has: "function unpause() external onlyOwner {"
  says: "the owner can unpause"
  for:
  - evidence-3
  - notes
- id: "refund-paused"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [375, 381]
  has: ") external nonReentrant whenNotPaused {"
  says: "refund runs only when not paused"
  for:
  - what
- id: "owner"
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "owner()(address)"
  is: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  says: "the owner is this multisig"
  for:
  - evidence-3
  - admin
  - justification
- id: "safe-threshold"
  call: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  fn: "getThreshold()(uint256)"
  is: "3"
  says: "three of its owners must approve"
  for:
  - evidence-3
  - justification
- id: "paused"
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "paused()(bool)"
  is: "true"
  says: "the bridge is paused at the block"
  for:
  - what
  - evidence-3
- id: "signer-set"
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "signers(address)(bool)"
  args: ["0x03f00297c1cba2d732cd8f40a1ea5b7c5d8aa865"]
  is: "true"
  says: "a backend signer is set"
  for:
  - what
- id: "mm-set"
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "marketMakerSigners(address)(bool)"
  args: ["0x6e082210bdf8faf46f166386a1fc992f2ca26e00"]
  is: "true"
  says: "a market maker signer is set"
  for:
  - what
- id: "no-upgrade-to"
  selector: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "upgradeTo(address)"
  absent: true
  says: "the bridge has no upgradeTo function"
  for:
  - justification
- id: "no-upgrade-to-and-call"
  selector: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "nor an upgradeToAndCall function"
  for:
  - justification
- id: "allow-router"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [485, 487]
  has: "externalBridgeRouters[bridgeRouter] = allowed;"
  says: "the owner may allow any contract as an external router, a token included"
  for: [evidence-2, justification, action, notes]
- id: "free-call"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [341, 342]
  has: "params.bridgerRouter.call{value: msg.value}(params.callData);"
  says: "externalBridge then calls that contract with any calldata"
  for: [evidence-2, justification, action, notes]
- id: "eb-signer"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  line: 328
  has: "_verifySignature(structHash, params.signature);"
  says: "that call needs a listed backend signer, which the owner can add first"
  for: [evidence-2, notes]
- id: order-1
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "sourceOrder(address,bytes16)(address,address,uint256,uint256,address,address,uint8)"
  args: ["0xb300000b72deaeb607a12d5f54773d1c19c7028d", "0x799e43a04da640b382f016d8470709fc"]
  is: ["0xbbce021885c51839474282c730f8b61e87b3cc8a", "0xdac17f958d2ee523a2206206994597c13d831ec7", 4029959800, 1778768471, "0x129b3d9a0a6e4beab88f5cb1e57995d72a6e24f1", "0xbbce021885c51839474282c730f8b61e87b3cc8a", 1]
  says: "the largest open order: 4,029.96 USDT, owed to market maker 0x129b3d9a once it has filled it"
  for: [whose, notes]
- id: order-2
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "sourceOrder(address,bytes16)(address,address,uint256,uint256,address,address,uint8)"
  args: ["0xb300000b72deaeb607a12d5f54773d1c19c7028d", "0x836dbb0dbad747e7ba0402507ce0e817"]
  is: ["0x80ff26edd3305841afa4b9059b22a29ccff53078", "0xdac17f958d2ee523a2206206994597c13d831ec7", 1916860000, 1778758535, "0x26a5652812905cc994009902c4b4dff950f96775", "0x80ff26edd3305841afa4b9059b22a29ccff53078", 1]
  says: "the largest open order of the other market maker, 0x26a56528: 1,916.86 USDT"
  for: [whose, notes]
- id: claim-maker
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  line: 546
  has: "require(orderInfo.settler == signer, ErrorsLib.InvalidSigner());"
  says: "only the market maker named in an order can claim its tokens"
  for: [whose, notes]
- id: runs-safe
  tx: "0xcb3cb3492618de4a08bb6ca3394e3de2b453ad4534db46d9b8f2bc0028181f57"
  to: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  ok: true
  says: "account 0xbf381e1c runs a transaction of the bridge's owner Safe, one of seven"
  for: [whose, notes]
- id: funds-maker
  tx: "0x21d6c583b679a73d32806ef3f2b8ec7d6cfac98c4ab1c88e91e183b22d308b26"
  to: "0x129b3d9a0a6e4beab88f5cb1e57995d72a6e24f1"
  ok: true
  says: "the same account sends market maker 0x129b3d9a its first ETH"
  for: [whose, notes]
- id: funds-refunder
  tx: "0xc2b75d52817e46da8dab67fdd7e70625e20a2c024d47e911356505c89bf21c9a"
  to: "0xfccbaff3e28a24675271182f4af86e54809125e2"
  ok: true
  says: "and the bridge's refund account its first ETH"
  for: [whose, notes]
- id: refunder
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "refundExecutor()(address)"
  is: "0xfccbaff3e28a24675271182f4af86e54809125e2"
  says: "the bridge's owner lets this account make refunds"
  for: [whose, notes]
- id: safe-owners
  call: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  fn: "getOwners()(address[])"
  is: ["0x3f1dc467a002504030c0402e1b544a447be9d1e1", "0x6044eef7179034319e2c8636ea885b37cbfa9aba", "0xb3e1859e64a0001f7812017652f7ca0087398621", "0x861c373ea4e04b1736e2aeadf68cd42fc0af28ee", "0x011c99220db1b61d535e4615710cacf158f9911f"]
  says: "neither market maker is the owner Safe or one of its owners"
  for: [whose, notes]
- id: orders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/375c3ad855350886a2800f3b6b9fb9f9f7d6fe3c/money-owners/native-bridge.md"
  says: "the 18 open orders add up to what the bridge holds; each was filled on the other chain; 84% is owed to 0x129b3d9a, 16% to 0x26a56528"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both refund signatures are recovered with ECDSA against owner-set lists before an order is paid back; the bridge is paused under a Safe needing three signatures and has no upgrade selector; MEDIUM: a new bridge is the fix."
  claims: "cf514b17a3e7edbf6cef131bca5287e7f17d82e0c65dd00f2465046bd67eace5"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refund needs MM and backend ECDSA sigs (NativeBridge.sol 672-683, 597-602); only owner Safe (threshold 3) can pause; owner setSigner/router/externalBridge moves tokens; no $ in claims"
  claims: "41dd4497262895ac9938912747310853221cc5c46f2fd1bc81732b1e0a752573"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 18 open orders equal the bridge's holdings and split 84.3% and 15.7%; executor 0xbf381e1c gave market maker 0x129b3d9a all its ETH, so mixed stands under the limb-2 analogy."
  claims: "4c3d35c0286b9f4817d71c95ff64697122d09a2958b910f3123383ef05d07544"
related:
- nativebridge-cebfc5df-rotate-signer-before-migrating
---

## What happens

This bridge locks users' tokens for a market maker's swap. It refunds an order when a market maker key and a backend key both sign with ECDSA. A quantum attacker who derives both can refund orders the market maker already filled. It is paused, and its owner can still move the tokens to a new bridge.

## Evidence

- [A refund](https://etherscan.io/address/0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2#code) recovers both signatures with ECDSA, checks each against a stored list and sends the tokens back.
- The owner can add a [signer](https://etherscan.io/address/0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2#code) and allow any contract as a router; externalBridge then calls it with any data. That moves the tokens to a new bridge.
- The [owner](https://etherscan.io/address/0x83fc28e6962e41e38f7854308eff827e3f6b906b), a 3-signature Safe, paused the bridge and can unpause it.

## Reviewer notes

### Mechanism

refund, refundFor and the external refunds run _verifyMMSignature (marketMakerSigners) and _verifySignature (signers), then safeTransfer the order's tokens to its refund address. An attacker who opens an order can take the market maker's fill and the refund. All need whenNotPaused; paused() is true, and the owner can lift it. The contract isn't a proxy, so its check stays ECDSA.

Rated MEDIUM (exposure rubric, step 3): the owner's own functions can move the whole pool to a new contract. It adds a signer (setSigner), allows a token as router (setExternalBridgeRouter) and calls the token's transfer through externalBridge. That is more than replacing a key: the owner chooses the contract and the call, and no user, market maker or existing signer has to sign. The key it adds needs to last for one call only. Users alone can't leave: every refund needs both signatures.

### Checks

- Whose money: mixed. All 18 open orders were filled on the other chains, so the swappers have been paid and the tokens are owed to the two market makers. 84% is for `0x129b3d9a`, the operator's own: an account that runs the owner Safe's transactions funded it. 16% is for `0x26a56528`, which nothing ties to the operator.
- eth_getCode at block 26,700,000: 23,010 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x83fc28e6962e41e38f7854308eff827e3f6b906b
- Etherscan for 0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2: verified, name NativeBridge
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $21,938
- Ruled out: one signature being enough: both lists are checked on every refund.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Run on a fork at block 26,700,000: the owner unpaused, allowed USDC and USDT as routers, added a test signer and moved all 8,787.85 USDC and 13,167.98 USDT to a new address. The call was refused while paused, for a router the owner had not allowed, and for a key it had not added. The owner's other functions moved nothing.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5268) on the archive node and Etherscan. value.whose corrected from operator to mixed: the tokens are committed orders' deposits, the users' until a market maker fills and claims them (initiate, _claim), refunded to them otherwise (_refund). Two selector checks back the fixed code. MEDIUM holds under R1/R2 (the owner, 2026-12-25): pausing strands the orders, so the fix is a new bridge.
- 2026-12-26: checked against R1 for #5330: the owner can move the pool, run on a fork, so MEDIUM is kept; the card named a new deployment only.
- 2027-01-01: whose tokens these are, read order by order, by the census's test (#6921): still mixed, but the swappers' part is paid out.
