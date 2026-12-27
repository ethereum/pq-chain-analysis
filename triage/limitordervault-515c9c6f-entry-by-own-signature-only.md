---
id: limitordervault-515c9c6f-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer have limit orders filled here
status: candidate
severity: INFORMATIONAL
justification: 'Only the keeper sends a fill and is paid nothing by it, so a maker with real code cannot vouch for its order.'
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-12-27
block: 26720816
contract:
  address: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  name: "LimitOrderVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9e2aa76d1971a8968986612717630b49101c0e67"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: Tell makers to let open orders fill before their account takes real code; accept ERC-1271 order signatures in a new vault.
evidence_level: source
checks:
- id: recover
  source: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  file: LimitOrderVault.sol
  line: 277
  has: if (_recover(digest, signature) != order.maker) revert BadSignature();
  says: fillOrder requires the order's signature to recover to the maker
  for: [what, evidence-1, justification]
- id: ecrecover
  source: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  file: LimitOrderVault.sol
  line: 623
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is a plain call to the ecrecover precompile, with no ERC-1271 branch
  for: [what, evidence-1, action]
- id: no-1271
  bytecode: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the code
  for: [evidence-1, action]
- id: keeper-only
  source: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  file: LimitOrderVault.sol
  line: 265
  has: ') external onlyKeeper nonReentrant returns (uint256 buyAmount) {'
  says: fillOrder takes calls only from the keeper
  for: [what, evidence-2, justification]
- id: modifier
  source: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  file: LimitOrderVault.sol
  line: 159
  has: if (msg.sender != keeper) revert NotKeeper();
  says: the keeper modifier compares the caller with the stored keeper
  for: [evidence-2, justification]
- id: keeper
  call: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  fn: keeper()(address)
  is: "0x9e2aa76d1971a8968986612717630b49101c0e67"
  says: the keeper at the block is 0x9e2aa76d1971a8968986612717630b49101c0e67, which is also the owner
  for: [evidence-2, notes]
- id: pull
  source: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  file: LimitOrderVault.sol
  lines: [285, 290]
  has: order.maker,
  says: the fill pulls the maker's sell amount from the maker's own wallet only once the signature passes
  for: [what, evidence-3]
- id: payout
  source: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  file: LimitOrderVault.sol
  line: 331
  has: _safeTransfer(order.buyToken, order.recipient, received);
  says: a same-chain fill sends the whole output to the order's recipient, none to the keeper
  for: [evidence-3, justification]
- id: cancel
  source: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  file: LimitOrderVault.sol
  line: 213
  has: nonceUsed[msg.sender][nonce] = true;
  says: a maker cancels an order by a direct call
  for: [notes]
- id: set-keeper
  source: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  file: LimitOrderVault.sol
  lines: [182, 183]
  has: keeper = _keeper;
  says: the owner replaces the keeper by a direct call
  for: [notes]
- id: own-call
  source: "0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f"
  file: LimitOrderVault.sol
  line: 421
  has: if (msg.sender != voucher.user) revert UnauthorizedCaller();
  says: instantSwap is the user's own call on a keeper voucher, a different act from a limit order
  for: [notes]
sources:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Makers approve this vault and sign limit orders off chain. Only the keeper can fill one, and the fill recovers the maker's signature with plain ecrecover. Once a maker's account has real code its orders no longer fill, and the keeper has no reason to call the maker's wallet first.

## Evidence

- [fillOrder](https://sourcify.dev/#/lookup/0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f) requires the order's signature to recover to the maker with plain ecrecover; the code has no ERC-1271 path.
- [fillOrder](https://sourcify.dev/#/lookup/0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f) takes calls only from the keeper, 0x9e2aa76d1971a8968986612717630b49101c0e67, which is also the owner.
- A [fill](https://sourcify.dev/#/lookup/0x515c9c6f41087e5dcbec8b551bc4bf9e3ccd3f9f) pulls the sell amount from the maker's own wallet and, on this chain, sends the output to the order's recipient; the keeper is paid nothing by it.

## Reviewer notes

### Mechanism

LimitOrderVault (src/LimitOrderVault.sol, Sourcify exact match) has no proxy and no upgrade. fillOrder (lines 257-318) is onlyKeeper (line 265; modifier line 159). It hashes the order with EIP-712 and requires _recover(digest, signature) == order.maker (line 277); _recover (lines 608-626) calls ecrecover with all gas and has no ERC-1271 branch. It then pulls order.sellAmount from the maker by transferFrom (lines 285-290), routes it through the aggregator, and same-chain sends the whole output to order.recipient (line 331). Under EIP-8151 the recovery returns nothing once the maker's account has real code, so the fill reverts. The keeper sends the fill and earns nothing by it (any subsidy comes from the vault's own reserve), so under the 2026-12-23 sender ruling it is a set party that loses nothing when the check fails: `unfixed: no-vouch`. Only the maker's own orders stop; its tokens stay in its wallet until a fill.

### Checks

- Header facts: this address alone, at block 26,720,816.
- Ruled out: Direct path for the same act: no function places or fills a limit order on the maker's call. instantSwap and instantSwapCrossChain (lines 411-460, 487-) are the user's own calls on a keeper-signed voucher (line 421), a swap at the quoted price now, not an order filled later.
- Ruled out: Signature re-checked later (PQ-15): the maker's signature is checked in the same call that uses it.
- Ruled out: Locked funds: the maker's tokens leave its wallet only in a fill; it cancels an order with cancelNonce (line 213) or by revoking its approval.
- Keeper and owner are 0x9e2aa76d1971a8968986612717630b49101c0e67 at the block; setKeeper (lines 182-183) lets the owner replace the keeper, which does not change whose signature fillOrder recovers.
- Recent use not established: found in Xatu's public contracts export (created at block 26,717,068); no transactions to it in the export window.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720816; reported by skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b for #5739.
