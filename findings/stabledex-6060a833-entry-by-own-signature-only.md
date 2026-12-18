---
id: stabledex-6060a833-entry-by-own-signature-only
format: 2
title: "StableDEX ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-2, justification, what, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "b3c8690db85a4c6ebdf55abf4f284b61f8ba20e751652a48be68fd65a966a61b"
related: []
---

## What happens

Only the fee address submits a new order. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [makeOrder](https://etherscan.io/address/0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d#code) is open only to the fee address and requires each new order to recover to its trader.
- [withdraw](https://etherscan.io/address/0x6060a8335e1f69ea6a90cd855318bd7c2d6d798d#code) needs no signature and pays ETH to the caller with a 2,300-gas transfer.

## Reviewer notes

### Mechanism

Only the fee address submits a new order. withdraw takes no signature and pays ETH to the caller with transfer (2,300 gas). Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
