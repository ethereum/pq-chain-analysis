---
id: limitorderexecutor-950256c8-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code can no longer place limit orders
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the owner sends and is paid the signed fee, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x950256c8f099538075096c3e2fc959d3c592b847'
  name: LimitOrderExecutor
  code: verified
  code_url: https://etherscan.io/address/0x950256c8f099538075096c3e2fc959d3c592b847#code
  copies: 1
  upgradeable: 'no'
  admin: '0x011443ccccabf001be7ca628225a69ea220935e1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell order signers that an account with real code cannot place orders here; an EIP-7702 delegation still
  can.
evidence_level: source
checks:
- id: recover
  source: '0x950256c8f099538075096c3e2fc959d3c592b847'
  file: LimitOrderExecutor.sol
  line: 641
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the order's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: ecdsa
  source: '0x950256c8f099538075096c3e2fc959d3c592b847'
  file: LimitOrderExecutor.sol
  line: 642
  has: require(recoveredAddress != address(0) && recoveredAddress == user, 'INVALID SIGNATURE');
  says: the recovered address must be the non-zero user named in the call, or the order reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0x950256c8f099538075096c3e2fc959d3c592b847'
  file: LimitOrderExecutor.sol
  line: 602
  has: ) external onlyOwner {
  says: executeOrder can be sent only by the owner
  for:
  - evidence-2
  - what
- id: pull
  source: '0x950256c8f099538075096c3e2fc959d3c592b847'
  file: LimitOrderExecutor.sol
  line: 608
  has: IERC20(path[0]).transferFrom(user, address(this), amountIn);
  says: the order's input tokens are pulled from the user's own wallet when the order executes
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: swap
  source: '0x950256c8f099538075096c3e2fc959d3c592b847'
  file: LimitOrderExecutor.sol
  lines:
  - 614
  - 620
  has: uniswapV2Router.swapExactTokensForTokensSupportingFeeOnTransferTokens(
  says: the tokens are swapped on the Uniswap V2 router with the user as recipient
  for:
  - what
- id: owner
  call: '0x950256c8f099538075096c3e2fc959d3c592b847'
  fn: owner()(address)
  is: '0x011443ccccabf001be7ca628225a69ea220935e1'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0x011443ccccabf001be7ca628225a69ea220935e1'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x011443ccccabf001be7ca628225a69ea220935e1'
  min: 90
  says: the owner has sent at least 90 transactions, so it is live
  for:
  - evidence-2
- id: no1271
  bytecode: '0x950256c8f099538075096c3e2fc959d3c592b847'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector, so a signer with code is not asked another way
  for:
  - notes
- id: "pays"
  source: "0x950256c8f099538075096c3e2fc959d3c592b847"
  file: "LimitOrderExecutor.sol"
  line: 609
  has: "IERC20(WETH).transferFrom(user, feeWallet, feeAmount);"
  says: "the signed fee goes to feeWallet in WETH"
  for:
  - what
  - justification
- id: "fee-to"
  call: "0x950256c8f099538075096c3e2fc959d3c592b847"
  fn: "feeWallet()(address)"
  is: "0x011443ccccabf001be7ca628225a69ea220935e1"
  says: "feeWallet is set at the block"
  for:
  - what
  - justification
- id: "owner-same"
  call: "0x950256c8f099538075096c3e2fc959d3c592b847"
  fn: "owner()(address)"
  is: "0x011443ccccabf001be7ca628225a69ea220935e1"
  says: "the owner that sends the orders is the same account"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-950256c8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21 is Fixed by vouch and the card has no unfixed, yet its own evidence-2 shows the
    user''s wallet cannot vouch (only the code-less owner sends executeOrder, so the user''s code never runs before
    the check); the card should say unfixed: no-vouch and stay in findings/ (the card was edited after this answer)'
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LimitOrderExecutor (verified, not a proxy): executeOrder is onlyOwner and runs a user''s Uniswap
    V2 limit order only when ecrecover returns the non-zero user named in it; tokens stay in the user''s wallet
    until the order runs, and the code has no ERC-1271 path. PQ-21, INFORMATIONAL migration notice, impact liveness,
    whose users. Kept as not covered, with unfixed: no-vouch under the lead''s ruling of 2026-12-21 (#4194, details
    on #209): the owner, not the signing user, sends the checking call (check onlyowner), so the user''s wallet
    code cannot run first to vouch. Corrections by the reader: the author left unfixed out (covered); the refuter
    objected that the owner-only sender makes it no-vouch, which I applied, rewrote What happens to name the sender,
    and added whose users (check pull).'
- who: "reader-185"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: executeOrder is onlyOwner (line 602), _verifySignature requires the non-zero ecrecover result to equal the user named in the order (lines 641-642), and tokens are pulled from the user's own wallet; the owner is a live account without code and the code holds no ERC-1271 selector. Since only the owner sends, the signing user's wallet code never runs first in that transaction, so unfixed: no-vouch holds (the lead's ruling of 2026-12-21 on #4194)."
  claims: "0267c5fc46eb9346e51a400b74e21b5f097a93258782aeded42b8eb2d4a0178f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends the call and is paid the signed fee, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner sends the call and is paid the signed fee, so by the sender ruling it can call the user's wallet first: covered."
  claims: "5f47f4d18086a747060e3d11bc71e9f1a60144d964d542db15f06ae79b0cc969"
related: []
---

## What happens

This contract swaps a user's approved tokens on Uniswap V2 when its owner sends a limit order the user signed with ECDSA. The owner's wallet is paid the signed fee in WETH, so it loses if the signature fails and can call the user's wallet first, which vouches.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x950256c8f099538075096c3e2fc959d3c592b847#code) requires the ECDSA-recovered address to equal the user named in the order.
- [executeOrder](https://etherscan.io/address/0x950256c8f099538075096c3e2fc959d3c592b847#code) can be sent only by the owner, an account without code, and pulls the tokens from the user.

## Reviewer notes

### Mechanism

executeOrder (lines 591-635) is onlyOwner. It calls _verifySignature (lines 637-643), which hashes the order with getMessageHash (user, side, input and output token, amount, limit price, fee, deadline, this address, chain id), prefixes it as an eth_sign message, recovers it with ecrecover and requires a non-zero result equal to the user named in the call. It then pulls amountIn of the input token and feeAmount of WETH from the user with transferFrom, swaps on the Uniswap V2 router with the user as recipient, and checks the price against the signed limit. No other function places an order, and the user cannot send executeOrder. Under EIP-8151 a user whose account has real code recovers to nothing, so its orders revert with INVALID SIGNATURE; its tokens stay in its own wallet, and it can still swap on Uniswap itself. The owner sends the call and is paid the signed fee, so it loses by a failure and can call the user's wallet first, whose code vouches. All ten orders sent here (XATU) paid 0.02 WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verifySignature has none (lines 637-643), and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a direct call that places an order: executeOrder is onlyOwner (line 602), and the only other state-changing functions are setFeeWallet and the Ownable owner functions.
- Ruled out: a closed path: the owner at the block is an account without code that has sent 90 transactions, so it can still submit orders.
- Ruled out: something that breaks with nobody migrating: the recovery is a plain ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: a rated signature finding: the signature is checked in the same call that uses it; no party relies on it earlier.
- Ruled out: use of this address before the block was not read (no logs); the card states only the code and the state at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
