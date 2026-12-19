---
id: stabledex-6060a833-entry-by-own-signature-only
format: 2
title: StableDEX traders whose accounts take real code can no longer trade
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader moves its account to real code; withdrawals need no signature.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  name: StableDEX
  code: verified
  code_url: https://etherscan.io/address/0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2712
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Tell traders to withdraw their balances before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: ecrecover
  source: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  file: StableDEX.sol
  line: 266
  has: return ecrecover(check, v, r, s);
  says: verify returns the address recovered by plain ecrecover, with no ERC-1271 path
  for:
  - action
  - what
- id: maker-sig
  source: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  file: StableDEX.sol
  line: 366
  has: v[0],rs[0],rs[1])==tradeAddress[1]);
  says: a new maker order must recover to the maker address
  for:
  - evidence-1
  - justification
  - what
- id: taker-sig
  source: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  file: StableDEX.sol
  line: 394
  has: v[1],rs[2],rs[3])==tradeAddress[3]);
  says: a new taker order must recover to the taker address
  for:
  - evidence-1
  - justification
  - what
- id: onlyfee
  source: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  file: StableDEX.sol
  line: 344
  has: onlyFeeAddress public returns(bool){
  says: makeOrder, the trading function, is restricted to the fee address
  for:
  - evidence-1
  - what
- id: onlyfee-mod
  source: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  file: StableDEX.sol
  lines:
  - 108
  - 109
  has: require(msg.sender == feeAddress);
  says: onlyFeeAddress lets only the stored fee address call
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  file: StableDEX.sol
  line: 154
  has: userDetails[msg.sender][address(0)]=userDetails[msg.sender][address(0)].add(msg.value);
  says: deposited ETH is credited to the depositor's own balance
  for:
  - what
  - whose
- id: withdraw-eth
  source: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  file: StableDEX.sol
  lines:
  - 175
  - 182
  has: msg.sender.transfer(amount.sub(withdrawfee[address(0)]));
  says: withdraw takes no signature and pays ETH to the caller with transfer (2,300 gas)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-token
  source: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  file: StableDEX.sol
  line: 190
  has: Token(tokenaddr).transfer(msg.sender, (amount.sub(withdrawfee[tokenaddr])));
  says: withdraw pays tokens to the caller with the token's transfer
  for:
  - action
  - evidence-2
  - justification
- id: dex-on
  call: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  fn: dexStatus()(bool)
  args: []
  is: true
  says: the exchange is active at the block, so deposits and withdrawals are open
  for:
  - notes
- id: admin-profit
  call: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  fn: adminProfit(address,address)(uint256)
  args:
  - '0x3463d27b23a25725b10f6edf7021be5755855d00'
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the admin has no ETH profit booked, so the ETH held is traders' balances
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  is: 1502714489999999999
  says: the contract holds 1.50 ETH
  for:
  - whose
- id: fee-addr
  storage: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  slot: '0x1'
  is: '0x0000000000000000000000008c6e4d346d13b54ee06b37c53c9aa5fe2743ba6a'
  says: the fee address that submits trades is 0x8c6e...ba6a
  for:
  - what
- id: change-fee
  source: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  file: StableDEX.sol
  lines:
  - 123
  - 124
  has: feeAddress = changeFeeaddress;
  says: the admin can replace the fee address with changeFeeAddress
  for:
  - notes
- id: admin
  storage: '0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d'
  slot: '0x0'
  is: '0x0000000000000000000000003463d27b23a25725b10f6edf7021be5755855d00'
  says: the admin is 0x3463...5d00
  for:
  - notes
- id: admin-eoa
  code: '0x3463d27b23a25725b10f6edf7021be5755855d00'
  is: empty
  says: the admin has no code
  for:
  - notes
- id: fee-eoa
  code: '0x8c6e4d346d13b54ee06b37c53c9aa5fe2743ba6a'
  is: empty
  says: the fee address has no code
  for:
  - what
- id: fee-nonce-2021
  nonce: '0x8c6e4d346d13b54ee06b37c53c9aa5fe2743ba6a'
  is: 555
  at: 12000000
  says: the fee address had sent 555 transactions by block 12,000,000
  for:
  - what
- id: fee-nonce
  nonce: '0x8c6e4d346d13b54ee06b37c53c9aa5fe2743ba6a'
  is: 555
  says: the fee address has sent nothing since block 12,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6060a833, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: StableDEX (verified): a trade needs the trader''s own ECDSA signature and no direct call can place
    one (makeOrder is fee-address-only and checks a signature per new order), so the issue is entry-by-own-signature-only
    (PQ-21), not signed-shortcut-lost; withdrawals stay direct: migration notice, INFORMATIONAL, down from the study''s
    LOW; impact funds-locked since ETH leaves by a 2,300-gas transfer, and the 1.50 ETH is traders''. Trading is
    dormant since 2021 but the admin can set a new fee address. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: makeOrder is onlyFeeAddress and requires new orders to recover to the trader (StableDEX.sol:344,366,394); withdraw takes no signature, uses transfer (:182); fee nonce 555 since block 12,000,000"
  claims: "239313738d77faa241a607a9938bf355ad56a027d80c8505c6e493b4548613f9"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the submitter of an order calls the trader's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "239313738d77faa241a607a9938bf355ad56a027d80c8505c6e493b4548613f9"
related: []
---

## What happens

StableDEX fills a new order only if its ECDSA signature recovers to the trader; there is no other way to trade. Its fee address, the only submitter, sent nothing after March 2021. A trader whose account takes real code cannot trade, and withdraws ETH only if that code takes a 2,300-gas transfer.

## Evidence

- [makeOrder](https://etherscan.io/address/0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d#code) is open only to the fee address and requires each new order to recover to its trader.
- [withdraw](https://etherscan.io/address/0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d#code) needs no signature and pays ETH to the caller with a 2,300-gas transfer.

## Reviewer notes

### Mechanism

makeOrder (line 344) is onlyFeeAddress (lines 108-109). For a maker or taker order not yet stored (Order[id].status == 0) it rebuilds a decimal string of order id, token, price, quantity and expiry, hashes it with the personal-sign prefix in verify (lines 228-266, plain ecrecover at line 266) and requires the result to equal tradeAddress[1] (maker, line 366) or tradeAddress[3] (taker, line 394). An order already stored with status 1 (partly filled) is filled further without a new signature. There is no function that lets a trader place or fill an order by a direct call and no ERC-1271 path. deposit, tokenDeposit and withdraw are direct calls gated by dexStatus, which is true at the block; withdraw sends ETH with transfer (2,300 gas, line 182) and tokens with token.transfer (line 190). adminProfit for ETH is 0 at the block, so the 1.50 ETH held is credited to traders. The fee address 0x8c6e...ba6a is an account without code whose nonce is 555 at block 12,000,000 and at the block: it has sent nothing since early 2021, so trading is dormant, but the key is live and the admin 0x3463...5d00 (no code) can change it with changeFeeAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way to trade: makeOrder is the only function that moves balances between traders and it is onlyFeeAddress with a signature per new order (lines 344, 366, 394).
- Ruled out: ERC-1271 or a code-size branch: verify returns plain ecrecover (line 266) and the result is compared with the trader address.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a signature checked later by a party that already acted on it: each order signature is checked in the same call that fills it.
- Ruled out: an unused address: dexStatus is true and the contract holds 1.50 ETH of trader deposits at the block; no copies are listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
