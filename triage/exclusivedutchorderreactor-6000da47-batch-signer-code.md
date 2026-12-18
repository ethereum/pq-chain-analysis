---
id: exclusivedutchorderreactor-6000da47-batch-signer-code
format: 2
title: "UniswapX fillers lose a whole batch when one swapper gets real code"
status: candidate
severity: HIGH
justification: "One swapper taking code reverts the whole batch; the filler pays; the fix is new reactor software."
category: voided-by-migration
pattern: PQ-23
study:
as_of: 2026-12-18
block: 26654100
contract:
  address: "0x6000da47483062a0d734ba3dc7576ce6a0b645c4"
  name: "ExclusiveDutchOrderReactor"
  project: uniswap
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6000da47483062a0d734ba3dc7576ce6a0b645c4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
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
  source: "0x6000da47483062a0d734ba3dc7576ce6a0b645c4"
  file: src/reactors/BaseReactor.sol
  lines: [59, 71]
  has: "function executeBatch(SignedOrder[] calldata orders) external payable override nonReentrant { uint256 ordersLength = orders.length; ResolvedOrder[] memory resolvedOrders = new ResolvedOrder[](ordersLength); unchecked { for (uint256 i = 0; i < ordersLength; i++) { resolvedOrders[i] = resolve(orders[i]); } } _prepare(resolvedOrders); _fill(resolvedOrders); }"
  says: "executeBatch resolves every order in one loop and prepares and fills them all, with no catch"
  for: [what, evidence-1]
- id: prepare-loop
  source: "0x6000da47483062a0d734ba3dc7576ce6a0b645c4"
  file: src/reactors/BaseReactor.sol
  lines: [96, 105]
  has: "function _prepare(ResolvedOrder[] memory orders) internal { uint256 ordersLength = orders.length; unchecked { for (uint256 i = 0; i < ordersLength; i++) { ResolvedOrder memory order = orders[i]; _injectFees(order); order.validate(msg.sender); transferInputTokens(order, msg.sender); } }"
  says: "the preparation loop checks each order's signature by transferring its input tokens"
  for: [what, evidence-1]
- id: permit2-call
  source: "0x6000da47483062a0d734ba3dc7576ce6a0b645c4"
  file: src/reactors/ExclusiveDutchOrderReactor.sol
  lines: [53, 61]
  has: "function transferInputTokens(ResolvedOrder memory order, address to) internal override { permit2.permitWitnessTransferFrom( order.toPermit(), order.transferDetails(to), order.info.swapper, order.hash, ExclusiveDutchOrderLib.PERMIT2_ORDER_TYPE, order.sig );"
  says: "each order's signature is checked by Permit2 on the swapper and its order hash"
  for: [what, evidence-1]
- id: permit2-getter
  call: "0x6000da47483062a0d734ba3dc7576ce6a0b645c4"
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
- id: in-use
  tx: "0xbe8b669c34ff70ddfcffe279d3c3249e6bcf161549fd37f17272b0d2775a6aed"
  to: "0x6000da47483062a0d734ba3dc7576ce6a0b645c4"
  ok: true
  says: "the reactor is in use: a filler's execute transaction succeeded on 2026-12-16"
  for: [notes, evidence-3]
- id: batch-reverted
  tx: "0x020a81ca72eb4399d84dd4fca2379255f5ad465e6fa24ba564404dfd815b80d7"
  to: "0x6000da47483062a0d734ba3dc7576ce6a0b645c4"
  ok: false
  says: "an executeBatch transaction reverted in February 2026"
  for: [notes]
- id: team
  ref: "https://github.com/Uniswap/uniswapx/blob/4003bedfe781d125d9eadfb92ef98b06aae14321/src/reactors/ExclusiveDutchOrderReactor.sol"
  says: "Uniswap's uniswapx repository holds this reactor's source"
  for: [project]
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

Fillers submit batches of swappers' signed orders to executeBatch. Permit2 checks each signature; under EIP-8151 a swapper with real code is asked through ERC-1271, and code that cannot validate the hash (e.g. recovering its own address with ecrecover) reverts the whole batch at the filler's cost.

## Evidence

- executeBatch() loops over the orders and transferInputTokens() sends each swapper's signature to Permit2 ([source](https://etherscan.io/address/0x6000da47483062a0d734ba3dc7576ce6a0b645c4#code)).
- Permit2 asks a signer with code through ERC-1271 and reverts when its answer is not the magic value; an EOA signer is recovered with ecrecover ([Permit2 source](https://etherscan.io/address/0x000000000022d473030f116ddee9f6b43ac78ba3#code)).
- The reactor is in use: a filler's execute() transaction succeeded on 2026-12-16 ([tx](https://etherscan.io/tx/0xbe8b669c34ff70ddfcffe279d3c3249e6bcf161549fd37f17272b0d2775a6aed)).

## Reviewer notes

### Mechanism

executeBatch (BaseReactor.sol 59-71) resolves every order in a loop (64-66), then _prepare (96-105) loops again and calls transferInputTokens (103) for each, which calls Permit2.permitWitnessTransferFrom with the swapper, order hash and signature (ExclusiveDutchOrderReactor.sol 53-61). Permit2's SignatureVerification.verify (26-45) branches on claimedSigner.code.length: with no code it recovers with ecrecover and reverts on a zero or mismatched signer (39-41); with code it calls IERC1271(claimedSigner).isValidSignature and reverts unless the magic value is returned (42-44). Under EIP-8151 ecrecover returns empty output for an account with real code, while an EIP-7702 delegation indicator still passes. A swapper whose account has real code is therefore asked through ERC-1271; if its code cannot validate the order hash (for example an EIP-7851 delegation or other code that recovers the account's own address with ecrecover), the call reverts and the whole executeBatch transaction reverts. The filler (msg.sender) pays the gas and cannot make the swapper's account vouch. The reactor is not a proxy (EIP-1967 slots empty); its owner is 0x1a9c8182c09f50c8318d769245bea52c32be35bc, so a fix is a new reactor deployment. The reactor is in use: 41 of its last 50 transactions are single execute calls, the latest on 2026-12-16; the last executeBatch calls, in February 2026, reverted (batch-reverted).

### Checks

- Header facts: scaffolded by tools/new_finding.py at block 26,654,100; verified ExclusiveDutchOrderReactor; owner 0x1a9c8182c09f50c8318d769245bea52c32be35bc; holds no ETH or priced tokens.
- Scan: Sourcify's verified-contract names for settlement-like names, then Blockscout transaction history for use; this address has no row in review/ and no finding or triage entry.
- Ruled out: skipping a bad order; executeBatch and _prepare have no try/catch (batch-loop, prepare-loop).
- Ruled out: an upgrade path; EIP-1967 slots empty and no DELEGATECALL or upgrade selector in the runtime code (scaffold log).
- Note: the batch path is not the one most recently used (single execute); it is live and callable.

### Questions

- What code a swapper would hold after taking real code (EIP-7851, EIP-8298 or a contract) was not read; the break needs code that cannot validate the hash through ERC-1271.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26654100.
- 2026-12-18: filed as a candidate from the discovery scan of #3425.
