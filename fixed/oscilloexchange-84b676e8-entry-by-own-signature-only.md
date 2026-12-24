---
id: oscilloexchange-84b676e8-entry-by-own-signature-only
format: 2
title: Oscillo traders cannot get orders filled once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the executor is paid the trade's gas cost, so it calls the wallet first.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  name: OscilloExchange
  project: oscillo
  code: verified
  code_url: https://etherscan.io/address/0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe76ab79138509a9bc5a4a72fa9c80e13fa1bc6ba'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Remove this exchange's executors if it is retired; otherwise tell traders with real code to trade from another
  account.
evidence_level: source
checks:
- id: match
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/library/LibTrade.sol
  line: 104
  has: return signer != address(0) && signer == order.account;
  says: an order's signature counts when the recovered address is the order's own account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/library/LibTrade.sol
  line: 102
  has: signer = ecrecover(orderDigest, v, r, s);
  says: the signer comes straight from ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: both
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/library/LibTrade.sol
  line: 57
  has: return recoverOrder(ask, domainSeparator, exec.ask.sig) && recoverOrder(bid, domainSeparator, exec.bid.sig);
  says: both the sell and the buy order need their own account's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/OscilloExchange.sol
  line: 108
  has: function execute(LibTrade.MatchExecution[] calldata chunk, uint gasUsed) external onlyExecutor {
  says: execute, the function that settles orders, takes calls from approved executors
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate-check
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/OscilloExchange.sol
  line: 38
  has: require(msg.sender != address(0) && _executors[msg.sender], "!executor");
  says: a caller that is not an approved executor is refused
  for:
  - evidence-2
  - justification
  - what
- id: sig-fail
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/OscilloExchange.sol
  line: 122
  has: if (!e.recover(_domainSeparator) || e.reserve > RESERVE_MAX) code = code | (1 << LibTrade.CodeIdxSignature);
  says: a signature that does not match sets an error code
  for:
  - evidence-2
  - what
- id: skip
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/OscilloExchange.sol
  lines:
  - 124
  - 127
  has: emit Cancelled(e.mid, code);
  says: a match with an error code is reported as Cancelled and skipped before any transfer
  for:
  - evidence-2
  - what
- id: pull
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/OscilloExchange.sol
  lines:
  - 150
  - 151
  has: IERC20Meta(e.base).safeTransferFrom(e.ask.account, address(this), e.amount);
  says: tokens are pulled from the traders' own wallets when the match settles
  for:
  - evidence-3
- id: set
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/OscilloExchange.sol
  lines:
  - 170
  - 173
  has: _executors[target] = on;
  says: the owner approves or removes executors
  for:
  - action
- id: exec-1
  storage: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  slot: '0x105fa599c2838d33ca53f0bcbb893b1e57936bc1072fbb62c9e7e5e689b4f14b'
  is: 1
  says: 0x0894aa3e28a44723c154e4b9cbe63eb41628ac9a is an approved executor at the block (its entry in _executors,
    slot 2)
  for:
  - action
  - what
- id: exec-2
  storage: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  slot: '0x402c04dbf2d2b71a314770a9f6723e4129a9058a20fac3f5249682226dcc8485'
  is: 1
  says: the owner 0xe76ab79138509a9bc5a4a72fa9c80e13fa1bc6ba is an approved executor at the block (its entry in
    _executors, slot 2)
  for:
  - action
  - what
- id: idle-1a
  nonce: '0x0894aa3e28a44723c154e4b9cbe63eb41628ac9a'
  is: 93
  at: 17100000
  says: the first executor had sent 93 transactions by 2023-04-22
  for:
  - notes
- id: idle-1b
  nonce: '0x0894aa3e28a44723c154e4b9cbe63eb41628ac9a'
  is: 93
  says: the first executor has still sent 93 transactions at the block
  for:
  - notes
- id: idle-2a
  nonce: '0xe76ab79138509a9bc5a4a72fa9c80e13fa1bc6ba'
  is: 58
  at: 17100000
  says: the owner had sent 58 transactions by 2023-04-22
  for:
  - notes
- id: idle-2b
  nonce: '0xe76ab79138509a9bc5a4a72fa9c80e13fa1bc6ba'
  is: 58
  says: the owner has still sent 58 transactions at the block
  for:
  - notes
- id: eoa-1
  code: '0x0894aa3e28a44723c154e4b9cbe63eb41628ac9a'
  is: empty
  says: the first executor is an account without code, so its key can still send
  for:
  - notes
- id: owner
  call: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  fn: owner()(address)
  is: '0xe76ab79138509a9bc5a4a72fa9c80e13fa1bc6ba'
  says: the live owner, which can approve executors
  for:
  - notes
- id: eoa-2
  code: '0xe76ab79138509a9bc5a4a72fa9c80e13fa1bc6ba'
  is: empty
  says: the owner is an account without code, so its key can still send
  for:
  - notes
- id: fill
  tx: '0xc4c7bfb16c3de46784cb3c92d1ab2d65c02315250b8e49ae00c4c406479c9032'
  to: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  ok: true
  says: a settlement sent to this contract succeeded in June 2022 (block 15,006,151)
  for:
  - evidence-3
- id: fill-sell
  logs: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000001f4b4eb871b7929494c2cf5edf28cb3e41be63c'
  - '0x00000000000000000000000084b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  from: 15006151
  to: 15006151
  count: 1
  says: in that block the seller's WETH moved from its own wallet to the exchange
  for:
  - evidence-3
- id: fill-buy
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000007ee934d2e1a5c1a4ca6554e784effff849fb77a0'
  - '0x00000000000000000000000084b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  from: 15006151
  to: 15006151
  count: 1
  says: in that block the buyer's USDC moved from its own wallet to the exchange
  for:
  - evidence-3
- id: team
  call: '0x7e00aecaba5df64e9fefab55ac6b3f58100e79e2'
  fn: name()(string)
  is: Oscillo Token
  says: the governance contract this exchange names is the Oscillo Token
  for:
  - project
- id: team-link
  call: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  fn: governance()(address)
  is: '0x7e00aecaba5df64e9fefab55ac6b3f58100e79e2'
  says: the exchange's governance contract
  for:
  - project
- id: team-name
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/OscilloExchange.sol
  line: 13
  has: contract OscilloExchange is Ownable {
  says: the verified source names the contract OscilloExchange
  for:
  - project
- id: last-fill
  tx: '0x92265365b50fe0a98e028b4ccdbc7722e3bb8009c8b0d0de4a3b97feec31f69d'
  to: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  ok: true
  says: the executor's last call here, nonce 65, block 15,007,011
  for:
  - what
- id: gap-a
  nonce: '0x0894aa3e28a44723c154e4b9cbe63eb41628ac9a'
  is: 66
  at: 15007011
  says: 66 transactions sent after that last call
  for:
  - what
- id: gap-b
  nonce: '0x0894aa3e28a44723c154e4b9cbe63eb41628ac9a'
  is: 66
  at: 15055500
  says: none sent until just before the next exchange was used
  for:
  - what
- id: new1-exec
  tx: '0xdbec88412452b421de5734e74ec0aad65d34cfdbff222117a2657baae444524a'
  to: '0xbb0cb9007cef526cedec48fdc6d5f750641244f0'
  ok: true
  says: the executor fills on the first replacement, block 15,055,503
  for:
  - what
- id: new2-fill
  tx: '0xe804088b7d016ce97a1e8522975df8595e38fd4af8d42a05a99ee78bc6b8936c'
  to: '0x63c33e25051cf97312983f5e9624e00e7b4a424a'
  ok: true
  says: the executor fills on the second replacement, block 15,178,778
  for:
  - what
- id: executor-pay
  source: '0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca'
  file: contracts/OscilloExchange.sol
  lines:
  - 162
  - 163
  has: if (askTx > 0) IERC20Meta(e.quote).safeTransfer(msg.sender, askTx);
  says: execute pays the executor who sends it the trade's gas cost
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-84b676e8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: this is a retired deployment. The owner deployed replacements 0xbb0cb900 (June 2022)
    and 0x63c33e25 (July 2022); the executor''s last fill here is in block 15,007,011 and all its later fills go
    to those two. AGENTS.md: a retired copy is not affected there; the replacements are the rows to look at; what-3:
    the April 2023 date is when two accounts last moved their own tokens, not when this exchange stopped. If a card
    stays because the live owner could restart it, it must say that the last  (the card was edited after this answer)'
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Oscillo exchange; PQ-21, INFORMATIONAL. A fill needs each trader''s own ECDSA signature and only
    an approved executor can send it. unfixed: no-vouch under the ruling of 2026-12-21 on #209: the signer is the
    one who loses, and someone else sends the checking call. Reader''s corrections after the refuter: the card says
    that the last fill found is from June 2022 and that the executor then used newer exchanges. It stays a card
    and not a removal, because its executors are still approved at the block. The action no longer tells traders
    to settle orders here.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute is onlyExecutor (38, 108) and skips a match unless ecrecover returns each trader (LibTrade 57, 104); no other function fills; two executors are still approved at the block, so it is dormant."
  claims: "03075ea9d55f507d4c1d817bdc00b008f1d4aeb5cd7105adc8b67091bd93571a"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the executor sends execute and is paid the trade's gas cost, so it can call the traders' wallets first and the wallets vouch."
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the approved executor sends execute and is paid the trade's gas cost, so it can call the traders' wallets first; checks ok on node"
  claims: "4fdfe2d0976655b4d7a386d7c60dc85101c94122f0f42d4fbb4a8481ee01a08f"
related: []
---

## What happens

Oscillo's exchange fills a match only when ecrecover returns the seller's and buyer's address. An approved executor sends the fill and is paid the trade's gas cost, so it can call the traders' wallets first; a trader whose account takes real code can no longer trade. The last fill is from June 2022.

## Evidence

- [LibTrade](https://etherscan.io/address/0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca#code) accepts an order when the address ecrecover returns equals the order's account.
- [execute](https://etherscan.io/address/0x84b676e883d8ee7ca37160f2b21e0c5d6b81d0ca#code) refuses callers that are not approved executors, and skips a match whose signature check fails.
- In [a fill from June 2022](https://etherscan.io/tx/0xc4c7bfb16c3de46784cb3c92d1ab2d65c02315250b8e49ae00c4c406479c9032), the tokens came from two traders' own wallets.

## Reviewer notes

### Mechanism

execute (OscilloExchange.sol, lines 108-166) is onlyExecutor. For each match it checks balances and allowances, then e.recover, which rebuilds both EIP-712 orders and requires ecrecover (LibTrade.sol, lines 97-104) to return ask.account and bid.account. If either differs, the match emits Cancelled and is skipped; else price and fill limits are checked and transferFrom pulls the tokens from both wallets. Under EIP-8151 a trader's signature stops recovering once its account has real code; an EIP-7702 delegation keeps working. The executor sends the transaction and is paid the trade's gas cost: execute transfers askTx and bidTx to msg.sender from the traders' proceeds (lines 162-163). Under the owner's sender ruling the executor's side earns a payment from the call, so it can call the traders' wallets first, whose code vouches: covered by the amended EIP-8151. A trader loses the ability to trade here; its tokens stay in its own wallet. At the block, 0x0894aa3e28a44723c154e4b9cbe63eb41628ac9a and the owner are approved executors, both accounts without code; both last sent a transaction before 2023-04-22. The first one's last call here was in block 15,007,011 (June 2022); from block 15,055,503 on it filled on 0xbb0cb9007cef526cedec48fdc6d5f750641244f0 and then on 0x63c33e25051cf97312983f5e9624e00e7b4a424a. So this exchange looks replaced, but its executors are still approved and their keys can resume fills: dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for traders with code: recoverOrder has none (LibTrade.sol, lines 60-105).
- Ruled out: a direct call that places or fills an order without a signature: the external functions are execute (executors), setExecutor, setDistributor, distribute, sweep and the ownership functions (owner), and views.
- Ruled out: locked funds: tokens are pulled from the traders' wallets and paid out in the same call; no balance is kept for a trader.
- Covered by the amended text: the executor sends execute and is paid the trade's gas cost (check executor-pay), so it can call the traders' wallets first.
- Ruled out: a rated finding for a signature relied on earlier: the signature is checked in the call that uses it, and a failed match moves nothing.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the gas left.
- Ruled out: other executors: the mapping cannot be listed from state; the two named were read by key.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the executor is paid the trade's gas cost; covered by the amended text, moves to fixed/.
