---
id: stabledex-7d738afb-entry-by-own-signature-only
format: 2
title: StableDEX users whose accounts take real code can place no new orders
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the fee account sends and its side earns 50 STDEX, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  name: StableDEX
  code: verified
  code_url: https://etherscan.io/address/0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3463d27b23a25725b10f6edf7021be5755855d00'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to finish trading before their accounts take real code; withdrawing afterwards needs no signature.
evidence_level: source
checks:
- id: maker
  source: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  file: StableDEX.sol
  line: 366
  has: v[0],rs[0],rs[1])==tradeAddress[1]);
  says: a new maker order needs a signature that recovers to the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker
  source: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  file: StableDEX.sol
  line: 394
  has: v[1],rs[2],rs[3])==tradeAddress[3]);
  says: a new taker order needs a signature that recovers to the taker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  file: StableDEX.sol
  line: 266
  has: return ecrecover(check, v, r, s);
  says: the signature check is ecrecover alone, with no other path for accounts with real code
  for:
  - evidence-1
  - what
- id: gate
  source: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  file: StableDEX.sol
  lines:
  - 108
  - 111
  has: require(msg.sender == feeAddress);
  says: the modifier refuses callers other than the stored fee account
  for:
  - evidence-2
  - what
- id: gate-fn
  source: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  file: StableDEX.sol
  line: 344
  has: onlyFeeAddress public returns(bool)
  says: makeOrder, which checks the signatures, can be sent by the fee account and not by the user
  for:
  - evidence-2
  - what
- id: fee-account
  storage: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  slot: '0x1'
  is: '0x0000000000000000000000008c6e4d346d13b54ee06b37c53c9aa5fe2743ba6a'
  says: the stored fee account, which sends the trades, at the block
  for:
  - evidence-2
  - what
- id: fee-eoa
  code: '0x8c6e4d346d13b54ee06b37c53c9aa5fe2743ba6a'
  is: empty
  says: the fee account has no code, so it calls makeOrder directly
  for:
  - evidence-2
  - what
- id: fee-used
  nonce: '0x8c6e4d346d13b54ee06b37c53c9aa5fe2743ba6a'
  is: 555
  says: the fee account has sent 555 transactions
  for:
  - notes
- id: withdraw
  source: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  file: StableDEX.sol
  line: 175
  has: function withdraw(uint8 type_,address tokenaddr,uint256 amount) dexstatuscheck public
  says: withdraw takes no signature and is open to callers while the exchange is on
  for:
  - action
  - evidence-3
  - justification
- id: withdraw-pay
  source: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  file: StableDEX.sol
  lines:
  - 178
  - 193
  has: Token(tokenaddr).transfer(msg.sender, (amount.sub(withdrawfee[tokenaddr])));
  says: withdraw pays the caller from the caller's own recorded balance
  for:
  - action
  - evidence-3
  - justification
- id: open
  call: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  fn: dexStatus()(bool)
  is: true
  says: the exchange is switched on at the block, so withdraw is open
  for:
  - evidence-3
  - justification
- id: admin-slot
  storage: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  slot: '0x0'
  is: '0x0000000000000000000000003463d27b23a25725b10f6edf7021be5755855d00'
  says: the stored admin at the block
  for:
  - admin
- id: admin-set
  source: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  file: StableDEX.sol
  lines:
  - 123
  - 126
  has: function changeFeeAddress(address changeFeeaddress) onlyOwner public returns(bool){
  says: the admin can replace the fee account
  for:
  - admin
- id: stdex-held
  call: '0xdf44a80c17813789f60090638827aeb23698b122'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  is: 200000000000000000000
  says: the contract holds 200 STDEX
  for:
  - notes
- id: stdex-profit
  call: '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  fn: adminProfit(address,address)(uint256)
  args:
  - '0x3463d27b23a25725b10f6edf7021be5755855d00'
  - '0xdf44a80c17813789f60090638827aeb23698b122'
  is: 200000000000000000000
  says: 200 STDEX are recorded as the admin's fee profit
  for:
  - notes
- id: eth-0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: usdt-0
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  is: 0
  says: the contract holds no USDT
  for:
  - notes
- id: usdc-0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a'
  is: 0
  says: the contract holds no USDC
  for:
  - notes
- id: "rate"
  call: "0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a"
  fn: "feeAmount()(uint256)"
  is: "50000000000000000000"
  says: "the fee is 50 STDEX at the block"
  for:
  - what
  - justification
- id: "pays"
  source: "0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a"
  file: "StableDEX.sol"
  line: 386
  has: "require(userDetails[tradeAddress[3]][feeTokenAddress]>=feeAmount);"
  says: "a new order of a taker who sells needs the fee in its balance"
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
- who: r-7d738afb, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StableDEX; PQ-21, INFORMATIONAL. makeOrder needs each new order''s user to have signed and only the
    fee account can send it; withdrawing needs no signature. unfixed: no-vouch under the ruling of 2026-12-21 on
    #209: the signer is the one who loses, and someone else sends the checking call. The refuter agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: makeOrder is onlyFeeAddress (344) and requires ecrecover to equal each new order's user (366, 394); no other function writes Order; withdraw is direct and dexStatus is true."
  claims: "8a6994fdd4c423b8b65ec8ced89b7f11ec50653a080ef3d231ab998460017192"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fee account sends the call and its side earns 50 STDEX, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The fee account sends the call and its side earns 50 STDEX, so by the sender ruling it can call the user's wallet first: covered."
  claims: "25ddcbd5b6b9e4cbb319889779aa6ec440b4c7c14e767c9818df7d99e9f3a190"
related: []
---

## What happens

StableDEX fills a new order only if an ECDSA signature recovers to the user it names. The exchange's fee account sends each trade, and the exchange takes 50 STDEX from the seller, so it loses if a signature fails and can call the user's wallet first, which vouches.

## Evidence

- [makeOrder](https://etherscan.io/address/0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a#code) requires the recovered address to equal the maker, and then the taker, of each new order.
- [onlyFeeAddress](https://etherscan.io/address/0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a#code) lets one stored account call makeOrder; that account has no code.
- [withdraw](https://etherscan.io/address/0x7d738afb447d99cfaad14a1fffcbbebbf2cd004a#code) pays callers from their own balance with no signature; the exchange is switched on.

## Reviewer notes

### Mechanism

makeOrder (lines 344-554) settles a maker order against a taker order. For an order id with no stored status it calls verify (lines 228-267), which runs ecrecover on a prefixed message of the order id, token, price, quantity and expiry, and requires the result to equal tradeAddress[1] (maker, line 366) or tradeAddress[3] (taker, line 394). No function lets a user post or approve an order directly: Order is written only inside makeOrder. A partly filled order is stored and its remainder trades later without a second signature check, so migrating does not void it. makeOrder is onlyFeeAddress. The fee account sends the call and its side earns 50 STDEX, so it loses by a failure and can call the user's wallet first, whose code vouches. The recorded profit of 200 STDEX is the four trades sent here. A buyer, or a seller paid in STDEX, pays no fee; every trade has one seller. The admin can replace the fee account (changeFeeAddress), but not the signature check. Deposits and withdrawals are direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: verify and makeOrder have none (lines 228-267, 344-404).
- Ruled out: a direct call for the same act: the user functions are deposit, tokenDeposit and withdraw; none writes an order.
- Ruled out: a closed path: dexStatus is true, the fee account is set and has sent 555 transactions, and tokens are listed at the block. makeOrder itself does not read dexStatus.
- Ruled out: funds locked by the signature: withdraw is a direct call. It needs dexStatus true, which the admin sets. Its ETH payout is a 2,300-gas transfer in the holder's own transaction.
- Ruled out: a signature checked again later: a stored order is not verified a second time (lines 369-377, 397-404).
- Ruled out: a fixed gas amount: verify uses Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: users' STDEX here: the contract holds 200 STDEX and records 200 STDEX as the admin's fee profit. ETH, USDT and USDC balances are 0; other tokens were not all listed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
