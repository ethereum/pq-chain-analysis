---
id: limitorderreactor-26a1aeda-batch-signer-code
format: 2
title: "Textile fillers lose a whole batch when one swapper gets real code"
status: candidate
severity: HIGH
justification: "One swapper taking code reverts the whole batch; the filler pays; the fix is new reactor software."
category: voided-by-migration
pattern: PQ-23
study:
as_of: 2026-12-18
block: 26654100
contract:
  address: "0x26a1aedaa26affc4fd9f910acfca754a31bc43c6"
  name: "LimitOrderReactor"
  project: textile
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26a1aedaa26affc4fd9f910acfca754a31bc43c6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x51727a09b55d56bf8f3cbe61f460327330aecba4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a reactor that skips or catches an order whose signer check fails, and route fillers to it."
evidence_level: source
checks:
- id: batch-loop
  source: "0x26a1aedaa26affc4fd9f910acfca754a31bc43c6"
  file: contracts/v3/filler/vendor/uniswapx/reactors/BaseReactor.sol
  lines: [55, 67]
  has: "function executeBatch(SignedOrder[] calldata orders) external payable override nonReentrant { uint256 ordersLength = orders.length; ResolvedOrder[] memory resolvedOrders = new ResolvedOrder[](ordersLength); unchecked { for (uint256 i = 0; i < ordersLength; i++) { resolvedOrders[i] = _resolve(orders[i]); } } _prepare(resolvedOrders); _fill(resolvedOrders); }"
  says: "executeBatch resolves every order in one loop and prepares and fills them all, with no catch"
  for: [what, evidence-1]
- id: prepare-loop
  source: "0x26a1aedaa26affc4fd9f910acfca754a31bc43c6"
  file: contracts/v3/filler/vendor/uniswapx/reactors/BaseReactor.sol
  lines: [92, 102]
  has: "function _prepare(ResolvedOrder[] memory orders) internal { uint256 ordersLength = orders.length; unchecked { for (uint256 i = 0; i < ordersLength; i++) { ResolvedOrder memory order = orders[i]; _injectFees(order); order.validate(msg.sender); _transferInputTokens(order, msg.sender); } } }"
  says: "the preparation loop checks each order's signature by transferring its input tokens"
  for: [what, evidence-1]
- id: permit2-call
  source: "0x26a1aedaa26affc4fd9f910acfca754a31bc43c6"
  file: contracts/v3/filler/vendor/uniswapx/reactors/LimitOrderReactor.sol
  lines: [35, 44]
  has: "function _transferInputTokens(ResolvedOrder memory order, address to) internal override { permit2.permitWitnessTransferFrom( order.toPermit(), order.transferDetails(to), order.info.swapper, order.hash, LimitOrderLib.PERMIT2_ORDER_TYPE, order.sig );"
  says: "each order's signature is checked by Permit2 on the swapper and its order hash"
  for: [what, evidence-1]
- id: permit2-getter
  call: "0x26a1aedaa26affc4fd9f910acfca754a31bc43c6"
  fn: "permit2()(address)"
  is: "0x000000000022d473030f116ddee9f6b43ac78ba3"
  says: "the reactor checks order signatures through this Permit2 contract"
  for: [what, evidence-2]
- id: verify-branch
  source: "0x000000000022d473030f116ddee9f6b43ac78ba3"
  file: src/pkgs/permit2/src/libraries/SignatureVerification.sol
  line: 26
  has: "if (claimedSigner.code.length == 0) {"
  says: "Permit2 branches on whether the claimed signer has code"
  for: [what, evidence-2]
- id: verify-eoa
  source: "0x000000000022d473030f116ddee9f6b43ac78ba3"
  file: src/pkgs/permit2/src/libraries/SignatureVerification.sol
  lines: [39, 41]
  has: "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) revert InvalidSignature(); if (signer != claimedSigner) revert InvalidSigner();"
  says: "an EOA signer is recovered with ecrecover; a zero or mismatched signer reverts"
  for: [what, evidence-2, justification]
- id: verify-1271
  source: "0x000000000022d473030f116ddee9f6b43ac78ba3"
  file: src/pkgs/permit2/src/libraries/SignatureVerification.sol
  lines: [42, 44]
  has: "} else { bytes4 magicValue = IERC1271(claimedSigner).isValidSignature(hash, signature); if (magicValue != IERC1271.isValidSignature.selector) revert InvalidContractSignature();"
  says: "a signer with code is asked through ERC-1271; a failed answer reverts the call"
  for: [what, evidence-2, justification]
- id: fee-controller
  call: "0x26a1aedaa26affc4fd9f910acfca754a31bc43c6"
  fn: "feeController()(address)"
  is: "0xd0df82a3d11d0a9333417e5ce4a690584796f595"
  says: "the reactor's fee controller is Textile's SellFirstFeeController"
  for: [project, what]
- id: textile-source
  source: "0xd0df82a3d11d0a9333417e5ce4a690584796f595"
  file: contracts/v3/filler/SellFirstFeeController.sol
  lines: [2, 3]
  has: "// Copyright (c) 2026 Textile, Inc. // This smart contract is part of the Textile Protocol (Settlement v3)."
  says: "the fee controller's source names Textile, Inc. and the Textile Protocol"
  for: [project]
- id: in-use
  tx: "0x5f13d3ca4971fdc71982cf1e26fba4194680639ef5581134f51be73b02e5f8e0"
  to: "0x26a1aedaa26affc4fd9f910acfca754a31bc43c6"
  ok: true
  says: "the reactor is in use: an executeBatch transaction succeeded on 2026-12-16"
  for: [notes, evidence-3]
sources:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: refuted
  note: "refuted: not affected by EIP-8151. Permit2 calls ecrecover only when the swapper has no code (SignatureVerification.sol 26, 39-41); a swapper with code is asked through its own isValidSignature (42-44), whatever the precompile does, exactly as today for any swapper with a contract wallet or an EIP-7702 delegation. If that code rejects an old ECDSA signature, it is the account's own logic, and code that recovers its own address can vouch for itself because it is the code running. The swapper can also void an order today (Permit2 invalidateUnorderedNonces, SignatureTransfer.sol 132-136; an allowance or balance change), so a filler's reverted batch is a risk it already bears, costing its gas, not user funds. A question for the lead before removal."
related: []
---

## What happens

Textile fillers submit batches of swappers' signed orders to executeBatch. Permit2 checks each signature; under EIP-8151 a swapper with real code is asked through ERC-1271, and code that cannot validate the hash (e.g. recovering its own address with ecrecover) reverts the batch at the filler's cost.

## Evidence

- executeBatch() loops over the orders and _transferInputTokens() sends each swapper's signature to Permit2 ([source](https://etherscan.io/address/0x26a1aedaa26affc4fd9f910acfca754a31bc43c6#code)).
- Permit2 asks a signer with code through ERC-1271 and reverts when its answer is not the magic value; an EOA signer is recovered with ecrecover ([Permit2 source](https://etherscan.io/address/0x000000000022d473030f116ddee9f6b43ac78ba3#code)).
- The reactor is in use: an executeBatch transaction succeeded on 2026-12-16 ([tx](https://etherscan.io/tx/0x5f13d3ca4971fdc71982cf1e26fba4194680639ef5581134f51be73b02e5f8e0)).

## Reviewer notes

### Mechanism

executeBatch (BaseReactor.sol 55-67) resolves every order in a loop (60-62), then _prepare (92-102) loops again and calls _transferInputTokens (99) for each, which calls Permit2.permitWitnessTransferFrom with the swapper, order hash and signature (LimitOrderReactor.sol 35-44). Permit2's SignatureVerification.verify (26-45) branches on claimedSigner.code.length: with no code it recovers with ecrecover and reverts on a zero or mismatched signer (39-41); with code it calls IERC1271(claimedSigner).isValidSignature and reverts unless the magic value is returned (42-44). Under EIP-8151 ecrecover returns empty output for an account with real code, while an EIP-7702 delegation indicator still passes. A swapper whose account has real code is therefore asked through ERC-1271; if its code cannot validate the order hash (for example an EIP-7851 delegation or other code that recovers the account's own address with ecrecover), the call reverts and the whole executeBatch transaction reverts. The filler (msg.sender) pays the gas and cannot make the swapper's account vouch. The reactor is not a proxy (EIP-1967 slots empty); its owner is the Safe 0x51727a09b55d56bf8f3cbe61f460327330aecba4 and its fee controller 0xd0df82a3d11d0a9333417e5ce4a690584796f595 is Textile's SellFirstFeeController (textile-source), so a fix is a new reactor deployment. The reactor is in use: all of its last 50 transactions are executeBatch calls, the latest on 2026-12-16.

### Checks

- Header facts: scaffolded by tools/new_finding.py at block 26,654,100; verified LimitOrderReactor; owner 0x51727a09b55d56bf8f3cbe61f460327330aecba4; holds no ETH or priced tokens.
- Scan: Sourcify's verified-contract names for settlement-like names, then Blockscout transaction history for use; this address has no row in review/ and no finding or triage entry.
- Ruled out: skipping a bad order; executeBatch and _prepare have no try/catch (batch-loop, prepare-loop).
- Ruled out: an upgrade path; EIP-1967 slots empty and no DELEGATECALL or upgrade selector in the runtime code (scaffold log).
- Project: the reactor's feeController() is 0xd0df82a3... and that contract's source names Textile, Inc. and the Textile Protocol (fee-controller, textile-source).

### Questions

- What code a swapper would hold after taking real code (EIP-7851, EIP-8298 or a contract) was not read; the break needs code that cannot validate the hash through ERC-1271.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26654100.
- 2026-12-18: filed as a candidate from the discovery scan of #3425.
