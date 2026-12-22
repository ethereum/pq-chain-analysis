---
id: limitordervault-4423629a-rotate-signer-before-migrating
format: 2
title: Swap vault's voucher signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the keeper's account takes real code, and the owner can replace the keeper key with
  setKeeper.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  name: LimitOrderVault
  code: verified
  code_url: https://etherscan.io/address/0x4423629af7f2c1270a928dceabf3ac428395f1b7#code
  copies: 3
  family: c0a198b63a6a69294320f93f1d81b075
  upgradeable: 'no'
  admin: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Set a new keeper key with setKeeper before moving the keeper account, which is also the owner, to real code.
evidence_level: source
checks:
- id: keeper-match
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  line: 435
  has: if (_recover(digest, keeperSig) != keeper) revert BadSignature();
  says: instantSwap requires the voucher to recover to the stored keeper
  for:
  - evidence-1
  - justification
  - what
- id: xchain-match
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  line: 501
  has: if (_recover(digest, keeperSig) != keeper) revert BadSignature();
  says: instantSwapCrossChain requires the voucher to recover to the stored keeper
  for:
  - evidence-1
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
- id: user-only
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  line: 421
  has: if (msg.sender != voucher.user) revert UnauthorizedCaller();
  says: the user named in the voucher submits it
  for:
  - what
- id: set-keeper
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  lines:
  - 182
  - 185
  has: function setKeeper(address _keeper) external onlyOwner {
  says: the owner can replace the keeper key
  for:
  - action
  - evidence-2
  - justification
- id: keeper
  call: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  fn: keeper()(address)
  is: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  says: the stored keeper key
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  fn: owner()(address)
  is: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  says: the owner is the same account as the keeper
  for:
  - action
  - evidence-2
  - justification
- id: keeper-code
  code: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the keeper account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: keeper-nonce
  nonce: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  min: 218
  says: the keeper and owner account is live
  for:
  - notes
- id: withdraw-tx
  tx: '0xf8ead6aae7c895e4c897b140345e06cc292ed62d0621cb75cadcfa58c480bfd8'
  to: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  ok: true
  says: 'the vault is in use: a recent withdraw call to it succeeded'
  for:
  - notes
- id: subsidy-zero
  call: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  fn: maxSubsidyBps()(uint256)
  is: '0'
  says: the subsidy cap is zero, so vouchers carry no subsidy today
  for:
  - what
- id: subsidy-setter
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  lines:
  - 191
  - 194
  has: function setMaxSubsidyBps(uint256 _bps) external onlyOwner {
  says: the owner can turn the subsidy back on
  for:
  - notes
- id: maker-sig
  source: '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  file: src/LimitOrderVault.sol
  line: 277
  has: if (_recover(digest, signature) != order.maker) revert BadSignature();
  says: fillOrder requires the maker's own signature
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
  - what
- id: usdt-zero
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4423629af7f2c1270a928dceabf3ac428395f1b7'
  is: '0'
  says: the vault holds no USDT, the token it last moved
  for:
  - what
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
  note: 'disagree: what-2: ''new swaps stop'' overstates it; only keeper-signed voucher swaps (instantSwap, instantSwapCrossChain)
    stop, while keeper-submitted limit-order fills (fillOrder, a msg.sender check plus the maker''s signature) keep
    working; say ''new voucher swaps stop'' (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LimitOrderVault (verified): instantSwap and instantSwapCrossChain vouchers are accepted only if they
    recover to the stored keeper key; the owner (the same live account, with an EIP-7702 delegation) can replace
    it with setKeeper. Open; subsidy off (maxSubsidyBps 0). Refuter objected that ''new swaps stop'' overstates,
    since fillOrder needs only the maker''s signature: corrected by the reader to ''new voucher swaps stop''. fillOrder''s
    maker signature is a second issue, added as its own row. PQ-17, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LimitOrderVault (verified): instantSwap and instantSwapCrossChain vouchers are accepted only if they recover to the stored keeper key; the owner (the same live account, with an EIP-7702 delegation)..."
  claims: "0b28ca9d8812e34a4396285a479f791caf71e1fe9eb07063d8b4daff35ce5721"
related:
- limitordervault-4423629a-entry-by-own-signature-only
---

## What happens

Users swap through this vault with a voucher that its keeper signs; the vault recovers the signer with ECDSA and requires the stored keeper key. If the keeper's account takes real code, new voucher swaps stop; its EIP-7702 delegation keeps working. The vault holds nothing and its subsidy is off.

## Evidence

- [instantSwap](https://etherscan.io/address/0x4423629af7f2c1270a928dceabf3ac428395f1b7#code) and instantSwapCrossChain revert unless the voucher recovers to the stored keeper.
- [setKeeper](https://etherscan.io/address/0x4423629af7f2c1270a928dceabf3ac428395f1b7#code) lets the owner replace the keeper; owner and keeper are the same account.

## Reviewer notes

### Mechanism

instantSwap (lines 411-464) and instantSwapCrossChain (lines 487-550) require the caller to be the voucher's user, check the deadline, cap the subsidy at maxSubsidyBps of the sell amount, bind swapData to its hash, then hash the voucher with EIP-712 and require _recover(digest, keeperSig) == keeper (lines 435, 501). _recover (lines 608-626) calls ecrecover and reverts on address(0). setKeeper (lines 182-185) is onlyOwner and replaces keeper. At the block owner() and keeper() are both 0x4141fa6e…7061, an account with an EIP-7702 delegation to 0x63c0c19a…e32b and nonce of at least 218; it called withdraw on this vault in a recent transaction. maxSubsidyBps is 0, so vouchers today can carry no subsidy (setMaxSubsidyBps, lines 191-194, owner-only, can raise it); the voucher path itself is open. Under EIP-8151 a keeper account with real code makes every new voucher fail with BadSignature; the owner (the same account) can install a new keeper key first.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 or code-size branch for the keeper: _recover (lines 608-626) only calls ecrecover and the result is compared to keeper; there is none.
- Ruled out: A direct path for the same act: instantSwap and instantSwapCrossChain have no keeper-call alternative; fillOrder, convertReserve and pullCollateral are onlyKeeper direct calls (line 265 and others) and keep working for a keeper with real code, but they do not replace the user's instant swap.
- Ruled out: Rechecked later (a rated issue): a voucher holder gives up nothing before submitting it; if the keeper's signature no longer counts, instantSwap reverts and the user's tokens stay with the user, and the vault holds nothing (ETH and USDT balances 0).
- Ruled out: A separate notice on this contract: fillOrder (line 277) requires the maker's own ECDSA signature on the order, so a maker whose account takes real code can no longer have its limit orders filled. That is a different root issue (signed shortcut lost) for its own row; not folded in here.
- Ruled out: Gas: ecrecover is the Solidity builtin, which forwards all remaining gas; no fixed gas amount.
- Ruled out: Copies: the row says three addresses run this code; the dossier lists none by address and names 0xe63670e4088b89e82ff106e88ef5ff894c7a16a6 as the family member holding about 150 USD (study data, not read here). This address is in use (its owner called withdraw on it), so the card is about it alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
