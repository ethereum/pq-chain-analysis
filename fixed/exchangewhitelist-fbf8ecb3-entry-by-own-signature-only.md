---
id: exchangewhitelist-fbf8ecb3-entry-by-own-signature-only
format: 2
title: ExchangeWhitelist makers lose order signing if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a maker that moves to real code loses order signing; its ETH then leaves only by a 2,300-gas
  send.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  name: ExchangeWhitelist
  code: verified
  code_url: https://etherscan.io/address/0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6087
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell makers to withdraw before moving their accounts to real code; ETH leaves by a 2,300-gas send the new
  code must accept.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  file: ExchangeWhitelist.sol
  line: 172
  has: tradeHash),v,r,s) == user &&
  says: trade fills an order only when the ECDSA signature recovers to the maker named in the call
  for:
  - evidence-1
  - justification
  - what
- id: whitelisted
  source: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  file: ExchangeWhitelist.sol
  line: 168
  has: address user, uint8 v, bytes32 r, bytes32 s, uint256 amount) onlyWhitelisted {
  says: trade is open only to whitelisted callers
  for:
  - evidence-1
- id: no-order
  selector: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: there is no function that posts an order on chain
  for:
  - justification
  - what
- id: no-1271
  selector: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry
  for:
  - what
- id: withdraw
  source: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  file: ExchangeWhitelist.sol
  lines:
  - 148
  - 152
  has: if (!msg.sender.send(amount)) throw;
  says: withdraw pays the caller its own balance without a signature, ETH by a 2,300-gas send
  for:
  - action
  - evidence-2
  - what
- id: deposit
  source: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  file: ExchangeWhitelist.sol
  line: 139
  has: tokens[address(0)][msg.sender] = safeAdd(tokens[address(0)][msg.sender], msg.value);
  says: ETH deposits are credited to the depositor
  for:
  - whose
- id: fee
  source: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  file: ExchangeWhitelist.sol
  line: 184
  has: tokens[tokenBuy][feeAccount] = safeAdd(
  says: trade fees are credited to the fee account
  for:
  - whose
- id: fee-account
  call: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  fn: feeAccount()(address)
  is: '0x33DAeDaBAb9085bd1a94460a652e7FffF592Dfe3'
  says: the fee account is the owner's address
  for:
  - whose
- id: fee-balance
  call: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x33DAeDaBAb9085bd1a94460a652e7FffF592Dfe3'
  is: '599046166021490723'
  says: the fee account holds 0.599 ETH of the exchange's ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  is: '3373249536938745549'
  says: the exchange holds 3.373 ETH
  for:
  - whose
- id: owner
  storage: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  slot: '0x0'
  is: '0x00000000000000000000000033daedabab9085bd1a94460a652e7ffff592dfe3'
  says: the owner, who appoints whitelisters, is 0x33da…dfe3
  for:
  - what
- id: owner-eoa
  code: '0x33daedabab9085bd1a94460a652e7ffff592dfe3'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-live
  nonce: '0x33daedabab9085bd1a94460a652e7ffff592dfe3'
  min: 805
  says: the owner's key has sent 805 transactions
  for:
  - what
- id: whitelister
  source: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  file: ExchangeWhitelist.sol
  lines:
  - 112
  - 114
  has: function setWhitelister(address whitelister, bool isWhitelister) onlyOwner {
  says: the owner appoints the whitelisters
  for:
  - notes
- id: cancel-signed
  source: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  file: ExchangeWhitelist.sol
  line: 212
  has: '!= msg.sender) throw;'
  says: cancelOrder also needs the caller's ECDSA signature
  for:
  - notes
- id: send-only
  source: '0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff'
  file: ExchangeWhitelist.sol
  lines:
  - 148
  - 157
  has: if (!msg.sender.send(amount)) throw;
  says: withdraw pays ETH only by a 2,300-gas send to the caller
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbf8ecb3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness: a maker''s ETH leaves only by withdraw''s 2,300-gas
    send, the card should add ''unless the new code accepts a 2,300-gas transfer''; what-3 and justification: ''its
    balance/deposits still leave by withdraw'' holds for tokens only; ETH leaves only if the new code accepts a
    2,300-gas send; what-1: the card should state the dormancy (no calls in 90 days, last recoveries around block
    3.7M) while a live owner could restart it (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved by its author to entry-by-own-signature-only (PQ-21, INFORMATIONAL): ExchangeWhitelist fills
    an order only if its maker signed it with ECDSA, with no on-chain order function and no ERC-1271 path. Corrections
    by the reader, on the refuter''s objections: impact liveness to funds-locked, because a maker''s ETH leaves
    only by withdraw''s 2,300-gas send (line 152), as on the Bitcratic and EtherC cards; What happens now says the
    exchange is idle (no call in 90 days) and the owner (805 transactions) can still run it, and that only tokens
    leave freely; justification rewritten; the refuter''s send-only and cancel-signed checks added. Whose is mixed
    (fee account holds 0.599 of 3.373 ETH).'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (line 172) fills only when ecrecover equals the maker, no order() or ERC-1271 exists; withdraw (148-157) pays the caller by send; owner, fee and ETH balances read on the node"
  claims: "f2d7177646e6988afbbff4eb5798c035025e6f38d6e14a51be1fbe003f624951"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; the whitelisted sender of a trade calls the maker's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "f2d7177646e6988afbbff4eb5798c035025e6f38d6e14a51be1fbe003f624951"
related: []
---

## What happens

This idle exchange fills an order only if its maker signed it with ECDSA; no function posts one on chain, and its owner can still run it. A maker with real code can no longer offer trades; tokens leave by withdraw, but ETH only by a 2,300-gas send its new code must accept.

## Evidence

- [trade](https://etherscan.io/address/0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff#code) fills an order only when the maker's ECDSA signature recovers to the named maker, for whitelisted takers.
- [withdraw](https://etherscan.io/address/0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff#code) pays the caller its own balance with no signature; ETH goes by a 2,300-gas send.

## Reviewer notes

### Mechanism

trade (lines 168-193) is open only to whitelisted callers (onlyWhitelisted, line 129). It hashes the order with the exchange's address and the maker named in the call, and requires ecrecover of the prefixed hash to equal that maker (line 172); then it moves balances between maker, taker and the fee account. There is no on-chain order book: no order() function, so a maker can only offer a trade by signing. cancelOrder (lines 210-215) also requires the caller's own signature, but an order of a maker with real code no longer passes trade either, so nothing is lost there. deposit credits the sender (line 139); withdraw (lines 148-157) pays the caller its own balance without a signature, ETH by send (2,300 gas). Whitelisters are set by the owner (setWhitelister, lines 112-114, onlyOwner); the owner at the block (storage slot 0) is an account without code that has sent 805 transactions. The fee account is the owner and holds 0.599 ETH of the 3.373 ETH the contract holds; the rest is credited to depositors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for makers with code: trade checks only ecrecover (line 172) and the code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a direct way to offer an order (as EtherDelta's order()): the selector of order(address,uint256,address,uint256,uint256,uint256) is absent, so the old root issue (a signed shortcut beside a direct call) does not fit; the maker's offer exists only as a signature.
- Ruled out: a later re-check of a signature others relied on: the taker's trade checks the maker's signature in the same call that fills it.
- Ruled out: a break with nobody migrating: the dossier lists no fixed gas amount for the recovery and no replays; Solidity 0.4 forwards all gas to the precompile.
- Ruled out: no copies of this code are listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
