---
id: exchangewhitelist-fbf8ecb3-entry-by-own-signature-only
format: 2
title: "This exchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [justification, what, action, notes]
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "a080eb01110c8420357c178cc846a44f2b22ae998b46ecd5dcecba6f22868f60"
related: []
---

## What happens

A maker still has no on-chain order. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade](https://etherscan.io/address/0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff#code) fills an order only when the maker's ECDSA signature recovers to the named maker, for whitelisted takers.
- [withdraw](https://etherscan.io/address/0xfbf8ecb34acbc2c4d2d4cdc645c9a76efcbe2cff#code) pays the caller its own balance with no signature; ETH goes by a 2,300-gas send.

## Reviewer notes

### Mechanism

A maker still has no on-chain order. withdraw pays ETH only by a 2,300-gas send to the caller. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
