---
id: multireactorrouter-88815caf-rotate-signer-before-migrating
format: 2
title: Dutch orders stop filling if their cosigner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the order's cosigner moves its account to real code; new orders can name a new cosigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88815caf0b12208585832b693841c9da19c91687'
  name: MultiReactorRouter
  code: verified
  code_url: https://etherscan.io/address/0x6daca881fe954c0787c7b994a75bf75307d541be#code
  proxy_of: '0x6daca881fe954c0787c7b994a75bf75307d541be'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3da3340d47c7644408d6841f4d85897dd4637615'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Cosign new orders with a fresh key before the current cosigner's account moves to real code; orders naming
  it cannot fill after.
evidence_level: source
checks:
- id: route-v3
  source: '0x6daca881fe954c0787c7b994a75bf75307d541be'
  file: src/upgradeable/MultiReactorRouter.sol
  lines:
  - 114
  - 115
  has: function executeV3Dutch(SignedOrder calldata order) external payable { _delegate(v3DutchReactor, abi.encodeCall(IReactor.execute,
    (order)));
  says: the router sends V3 orders to the V3 reactor code
  for:
  - evidence-3
  - what
- id: route-v4
  source: '0x6daca881fe954c0787c7b994a75bf75307d541be'
  file: src/upgradeable/MultiReactorRouter.sol
  lines:
  - 137
  - 138
  has: function executeV4Dutch(SignedOrder calldata order) external payable { _delegate(v4DutchReactor, abi.encodeCall(IReactor.execute,
    (order)));
  says: the router sends V4 orders to the V4 reactor code
  for:
  - what
- id: delegate
  source: '0x6daca881fe954c0787c7b994a75bf75307d541be'
  file: src/upgradeable/MultiReactorRouter.sol
  line: 249
  has: (bool success, bytes memory returndata) = facet.delegatecall(data);
  says: the reactor code runs by delegatecall, in the router's context
  for:
  - evidence-3
  - what
- id: v3-facet
  call: '0x88815caf0b12208585832b693841c9da19c91687'
  fn: v3DutchReactor()(address)
  is: '0xbabfb4936976573a9494a396ea078e6ecd926574'
  says: the V3 reactor code the router runs
  for:
  - what
- id: v4-facet
  call: '0x88815caf0b12208585832b693841c9da19c91687'
  fn: v4DutchReactor()(address)
  is: '0x444258f6069fc9272ad5ab5fc9fd66b1fec6ced1'
  says: the V4 reactor code the router runs
  for:
  - what
- id: verify
  source: '0x444258f6069fc9272ad5ab5fc9fd66b1fec6ced1'
  file: src/lib/CosignerLib.sol
  lines:
  - 18
  - 21
  has: function verify(address cosigner, bytes32 data, bytes memory cosignature) internal pure { address signer
    = ECDSA.recover(data, cosignature); if (cosigner != signer) revert InvalidCosignature(); }
  says: the cosignature is recovered with ECDSA and must match the named cosigner; no ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-v3
  source: '0xbabfb4936976573a9494a396ea078e6ecd926574'
  file: src/lib/CosignerLib.sol
  lines:
  - 18
  - 21
  has: address signer = ECDSA.recover(data, cosignature); if (cosigner != signer) revert InvalidCosignature();
  says: the V3 reactor code checks the cosignature the same way
  for:
  - evidence-1
  - what
- id: validate-v3
  source: '0xbabfb4936976573a9494a396ea078e6ecd926574'
  file: src/reactors/V3DutchOrderReactor.sol
  line: 159
  has: CosignerLib.verify(order.cosigner, order.cosignerDigest(orderHash), order.cosignature);
  says: every V3 order is checked against its cosigner
  for:
  - what
- id: validate-v4
  source: '0x444258f6069fc9272ad5ab5fc9fd66b1fec6ced1'
  file: src/reactors/V4DutchOrderReactor.sol
  line: 159
  has: CosignerLib.verify(order.cosigner, order.cosignerDigest(orderHash), order.cosignature);
  says: every V4 order is checked against its cosigner
  for:
  - what
- id: ecdsa
  source: '0x444258f6069fc9272ad5ab5fc9fd66b1fec6ced1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with all gas
  for:
  - what
- id: orderhash
  source: '0xbabfb4936976573a9494a396ea078e6ecd926574'
  file: src/lib/V3DutchOrderLib.sol
  lines:
  - 199
  - 205
  has: ORDER_TYPE_HASH, order.info.hash(), order.cosigner,
  says: the cosigner is part of the order the swapper signs, so each new order can name a new one
  for:
  - action
  - justification
- id: cosigner-field
  source: '0x444258f6069fc9272ad5ab5fc9fd66b1fec6ced1'
  file: src/lib/V4DutchOrderLib.sol
  line: 26
  has: address cosigner;
  says: a V4 order carries its own cosigner address
  for:
  - action
- id: fill-tx
  tx: '0x7a532c3a75cd7bf2bd35ac64548ca5dc93787fae1685affac4ac07c51536b9d2'
  to: '0x8e9d805e13c57f745600575534aeaeb0427475af'
  ok: true
  says: a fill through the router succeeded at block 26,436,172
  for:
  - evidence-2
  - what
- id: fill-log
  logs: '0x88815caf0b12208585832b693841c9da19c91687'
  topic: '0x78ad7ec0e9f89e74012afa58738b6b661c024cb0fd185ee2f616c0a28924bd66'
  from: 26435000
  to: 26436999
  min: 1
  says: the router emitted Fill in the days before the block
  for:
  - evidence-2
  - what
- id: fee
  call: '0x88815caf0b12208585832b693841c9da19c91687'
  fn: feeController()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no fee controller is set, so fee injection is skipped
  for:
  - evidence-2
  - what
- id: fee-skip
  source: '0x444258f6069fc9272ad5ab5fc9fd66b1fec6ced1'
  file: src/base/ProtocolFees.sol
  lines:
  - 40
  - 42
  has: if (address(feeController) == address(0)) { return; }
  says: with no fee controller the fee step returns
  for:
  - notes
- id: status
  storage: '0x88815caf0b12208585832b693841c9da19c91687'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the reentrancy guard is in its not-entered state
  for:
  - evidence-2
  - what
- id: owner
  call: '0x88815caf0b12208585832b693841c9da19c91687'
  fn: owner()(address)
  is: '0x21835332cbdf1b3530fae9f6cd66feb9477dfc02'
  says: the router's owner is the Safe 0x21835332
  for:
  - evidence-3
- id: admin-owner
  call: '0x3da3340d47c7644408d6841f4d85897dd4637615'
  fn: owner()(address)
  is: '0x21835332cbdf1b3530fae9f6cd66feb9477dfc02'
  says: the same Safe owns the ProxyAdmin
  for:
  - evidence-3
- id: upgrade
  source: '0x88815caf0b12208585832b693841c9da19c91687'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/ProxyAdmin.sol
  lines:
  - 38
  - 43
  has: function upgradeAndCall(
  says: the ProxyAdmin's owner can upgrade the router
  for:
  - evidence-3
- id: safe-thr
  call: '0x21835332cbdf1b3530fae9f6cd66feb9477dfc02'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs three signatures
  for:
  - evidence-3
- id: safe-nonce
  call: '0x21835332cbdf1b3530fae9f6cd66feb9477dfc02'
  fn: nonce()(uint256)
  is: '213'
  says: 'the owner Safe has executed 213 transactions: it is live'
  for:
  - evidence-3
- id: permit2
  call: '0x88815caf0b12208585832b693841c9da19c91687'
  fn: permit2()(address)
  is: '0x31c2f6fcff4f8759b3bd5bf0e1084a055615c768'
  says: the router's Permit2
  for:
  - notes
- id: permit2-1271
  source: '0x31c2f6fcff4f8759b3bd5bf0e1084a055615c768'
  file: contracts/libraries/SignatureVerification.sol
  line: 43
  has: IERC1271(claimedSigner).isValidSignature(hash, signature)
  says: Permit2 asks a swapper with code through ERC-1271
  for:
  - notes
- id: cosigner-eoa
  code: '0x5669fc30bd5b86287c8c0da140fd401b34aa7f7c'
  is: empty
  says: the cosigner named in the cited fill has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-88815caf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the PancakeSwap X router fills V3/V4 Dutch orders only with an ECDSA cosignature
    from the cosigner each order names, no ERC-1271 path; the operator rotates by naming a new cosigner in new orders.
    Live at the block: no pause, last fill 2026-11-17. PQ-17 is the closest fit (refuter checked PQ-15, 16, 19,
    21). LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify and orderhash: cosignature recovered by ECDSA against the cosigner the order names; step 6: live, no pause, last fill 2026-11-17"
  claims: "e5a5a80a84181d00d9ab359b16971b9f448372e20fa5483123e80b8cb72b4c23"
related: []
---

## What happens

This router fills signed swap orders. Its V3 and V4 Dutch orders fill only if ECDSA recovers a cosignature to the cosigner the order names. If that cosigner's account moves to real code, those orders stop filling; an EIP-7702 delegation keeps working. Fills are open at the block.

## Evidence

- [CosignerLib.verify](https://etherscan.io/address/0x444258f6069fc9272ad5ab5fc9fd66b1fec6ced1#code) reverts unless ECDSA recovers the order's cosigner; it asks no contract signer.
- A V3 order [filled](https://etherscan.io/tx/0x7a532c3a75cd7bf2bd35ac64548ca5dc93787fae1685affac4ac07c51536b9d2) through the router on 2026-11-17; nothing pauses fills.
- [The router](https://etherscan.io/address/0x6daca881fe954c0787c7b994a75bf75307d541be#code) runs that check by delegatecall; a Safe with threshold 3 owns and can upgrade it.

## Reviewer notes

### Mechanism

The proxy runs MultiReactorRouter (0x6daca881). executeV3Dutch/executeV4Dutch, their batch and callback forms, and executeByType with types 1 and 2 delegatecall the V3 (0xbabfb493) and V4 (0x444258f6) reactor code, so the check runs at this address with its storage. BaseReactor.execute (nonReentrant) calls resolve, whose _validateOrder checks the deadline and then CosignerLib.verify: OpenZeppelin ECDSA.recover over (orderHash, chainid, cosignerData), compared with order.cosigner, which is part of the order hash the swapper signs. A failed recovery reverts, so under EIP-8151 a cosigner whose account has real code cannot cosign. Guards read at block 26,438,999: _status (slot 2) is 1, not entered; feeController is zero, so fee injection is skipped (setProtocolFeeController, onlyOwner, could set one); owner() and the ProxyAdmin's owner are Safe 0x21835332 (threshold 3, nonce 213); cancelledOrders, the order's reactor field (must be this proxy), its deadline, its optional validation contract and the Permit2 nonce are per order. No pause, window or cap exists. The fill of 2026-11-17 came through executor 0x8e9d805e; its calldata names this router, reactor type 1 and cosigner 0x5669fc30, which has no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a cosigner with code: CosignerLib.verify has none (lines 18-21).
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls ecrecover with all gas (line 142).
- Ruled out: the swapper's signature: Permit2 0x31c2f6fc asks a swapper with code through ERC-1271 (SignatureVerification lines 26 and 43), so it is not this notice.
- Ruled out: a closed path: no pause, window or cap guards the fill; the only owner setting on the path, the fee controller, is unset and only adds fees.
- Ruled out: exclusive Dutch orders (type 0, 0xee49a7a1) need no cosigner; they are another order type, not a way to fill a V3 or V4 order.
- Ruled out: the reactor modules 0xbabfb493 and 0x444258f6 on their own: removed in their own rows as code used only through this router.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
