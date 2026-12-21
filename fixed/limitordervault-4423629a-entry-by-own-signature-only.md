---
id: limitordervault-4423629a-entry-by-own-signature-only
format: 2
title: Limit-order makers whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker's account takes real code; nothing is locked, but no direct call places a
  limit order.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  name: LimitOrderVault
  code: verified
  code_url: https://etherscan.io/address/0x4423629af7f2c1270a928dceabf3ac428395f1b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers to get pending limit orders filled or expired before their accounts take real code, then use
  keeper-voucher swaps.
evidence_level: source
checks:
- id: maker-sig
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  line: 277
  has: if (_recover(digest, signature) != order.maker) revert BadSignature();
  says: fillOrder requires the order's signature to recover to the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-keeper
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  line: 265
  has: external onlyKeeper nonReentrant returns (uint256 buyAmount)
  says: only the keeper submits fills
  for:
  - justification
  - what
- id: ecrecover
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  lines:
  - 608
  - 626
  has: address signer = ecrecover(digest, v, r, s);
  says: _recover uses ecrecover only, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: maker-pull
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  lines:
  - 285
  - 290
  has: order.maker,
  says: a fill pulls the sell amount from the maker's own account
  for:
  - justification
  - whose
- id: user-only
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  line: 421
  has: if (msg.sender != voucher.user) revert UnauthorizedCaller();
  says: instantSwap is sent by the user the voucher names
  for:
  - action
  - evidence-2
  - what
- id: user-pull
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  lines:
  - 441
  - 446
  has: voucher.user,
  says: instantSwap pulls the sell amount from that user
  for:
  - evidence-2
- id: keeper
  call: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  fn: keeper()(address)
  is: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  says: the keeper is set
  for:
  - action
  - what
- id: keeper-code
  code: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the keeper holds an EIP-7702 delegation, so it can still sign vouchers
  for:
  - action
- id: keeper-nonce
  nonce: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  min: 218
  says: the keeper and owner account is live
  for:
  - notes
- id: owner
  call: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  fn: owner()(address)
  is: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  says: the owner is the keeper account
  for:
  - notes
- id: subsidy-zero
  call: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  fn: maxSubsidyBps()(uint256)
  is: '0'
  says: the subsidy cap is zero, which only forces a zero subsidy
  for:
  - notes
- id: cancel
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  lines:
  - 212
  - 215
  has: nonceUsed[msg.sender][nonce] = true;
  says: a maker cancels an order nonce by a direct call
  for:
  - notes
- id: withdraw-tx
  tx: '0xf8ead6aae7c895e4c897b140345e06cc292ed62d0621cb75cadcfa58c480bfd8'
  to: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  ok: true
  says: 'the vault is in use: a recent withdraw call to it succeeded'
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  is: '0'
  says: the vault holds no ETH
  for:
  - whose
- id: keeper-sig
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  line: 435
  has: if (_recover(digest, keeperSig) != keeper) revert BadSignature();
  says: instantSwap needs a keeper ECDSA signature over the voucher
  for:
  - action
  - evidence-2
  - what
- id: fill-time-check
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  lines:
  - 257
  - 277
  has: bytes32 digest = hashOrder(order);
  says: the maker's signature is recovered inside fillOrder, when the keeper fills, not when the order is signed
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4423629a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: placing orders before migrating does not help, since the maker''s signature is recovered
    at fill time (line 277); the card should tell makers to have pending limit orders filled or let them lapse before
    their accounts take real code, and to use keeper-voucher swaps after (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LimitOrderVault second issue (verified): a limit order is placed only through the keeper''s fillOrder
    (line 265), which needs the maker''s own ECDSA signature (line 277, ecrecover only); instantSwap is a different
    act needing a keeper voucher (line 435), so it is entry by own signature only (PQ-21), not PQ-19: moved, after
    the first refuter''s objection, by the author. The second refuter objected that signing orders early does not
    help, since the signature is checked at fill time: action corrected by the reader (get pending orders filled
    or expired before migrating), with a check added. INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LimitOrderVault second issue (verified): a limit order is placed only through the keeper's fillOrder (line 265), which needs the maker's own ECDSA signature (line 277, ecrecover only); instantSwap ..."
  claims: "0f4334f7efdee2747a100cb88d9bafffda3cd4e6a68cf58d6aa0414d1066914a"
related:
- limitordervault-4423629a-rotate-signer-before-migrating
---

## What happens

The keeper fills makers' signed limit orders; the vault requires an ECDSA signature by the maker. A maker whose account takes real code can no longer get orders filled; an EIP-7702 delegation keeps working. No direct call places an order; the maker can only swap at once with a keeper voucher.

## Evidence

- [fillOrder](https://etherscan.io/address/0x4423629af7f2c1270a928dceabf3ac428395f1b7#code) reverts unless the order's signature recovers, by ecrecover alone, to the maker.
- [instantSwap](https://etherscan.io/address/0x4423629af7f2c1270a928dceabf3ac428395f1b7#code) swaps at once for the user it names, and only on a voucher the keeper signs; it places no standing order.

## Reviewer notes

### Mechanism

fillOrder (lines 257-317) is onlyKeeper (line 265). After the deadline, minimum, nonce and subsidy checks it hashes the order with EIP-712 and requires _recover(digest, signature) == order.maker (line 277); _recover (lines 608-626) calls ecrecover only and reverts on address(0). It then pulls sellAmount from the maker with transferFrom (lines 285-290), so the maker's tokens stay in the maker's account until a fill. Guards at the block: keeper() and owner() are the same live account (nonce 218) with an EIP-7702 delegation; maxSubsidyBps is 0, which only forces a zero subsidy; there is no pause. The path is open; the owner can replace the keeper with setKeeper (lines 182-185). Under EIP-8151 a maker account with real code recovers nothing, so its orders revert with BadSignature. No function lets a maker place a limit order by a direct call: fillOrder is the only order path and is keeper-only. instantSwap (line 421 binds the caller to voucher.user; lines 441-446 pull from that user) is an immediate swap that also needs a keeper ECDSA voucher (line 435), not a standing order at a limit. The maker can cancel any order nonce directly with cancelNonce (lines 212-215).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the same act (a signed shortcut): no direct call places a limit order; instantSwap needs a keeper-signed voucher (line 435) and swaps at once on the keeper's route, so it is a different act.
- Ruled out: an ERC-1271 or code-size branch for makers: _recover (lines 608-626) only calls ecrecover; there is none.
- Ruled out: rechecked later (a rated issue): the keeper gives up nothing before the fill; a fill that fails leaves the maker's tokens with the maker, and the maker can cancel a nonce directly at any time (lines 212-215).
- Ruled out: a gas amount fixed in the code: ecrecover is the Solidity builtin, which forwards all remaining gas.
- Ruled out: a closed path: there is no pause; the keeper is set to a live account with an EIP-7702 delegation, and the subsidy cap of 0 does not block fills.
- Ruled out: the keeper-voucher issue on this contract (instantSwap and instantSwapCrossChain require the stored keeper's signature) is a separate root issue, already filed as its own card; not folded in here.
- Ruled out: copies: the filed card on this contract says three addresses run this code and names 0xe63670e4088b89e82ff106e88ef5ff894c7a16a6 from study data; the dossier lists none by address. This address is in use (its owner called withdraw on it), so the card is about it alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
