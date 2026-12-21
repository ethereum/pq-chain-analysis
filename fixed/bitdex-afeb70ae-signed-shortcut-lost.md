---
id: bitdex-afeb70ae-signed-shortcut-lost
format: 2
title: BitDex makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only a maker who moves its account to real code loses signed orders; it can still post orders on
  chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  name: BitDex
  code: verified
  code_url: https://etherscan.io/address/0xafeb70ae58052456772f0d5e7a42e13fcd2a429e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x998dc1d6bff8ed2621fbc21d78c86de300d3989a'
value:
  usd: 199
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts take real code to post orders with order(), since their signed orders stop counting.
evidence_level: source
checks:
- id: signed
  source: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  file: BitDex.sol
  line: 249
  has: (orders[user][hash] || ecrecover(keccak256(
  says: trade() takes an order posted on chain or one whose ECDSA signature recovers to the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  file: BitDex.sol
  lines:
  - 239
  - 243
  has: orders[msg.sender][hash] = true;
  says: order() records an order for its caller without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: moves
  source: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  file: BitDex.sol
  lines:
  - 253
  - 271
  has: tokens[tokenGive][msg.sender] = safeAdd(tokens[tokenGive][msg.sender]
  says: a filled order moves the maker's balance to the taker
  for:
  - what
- id: deposits
  source: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  file: BitDex.sol
  line: 208
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH sent with deposit() is credited to the depositor
  for:
  - whose
- id: fee-balance
  call: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x998dc1d6bff8ed2621fbc21d78c86de300d3989a'
  is: 0
  says: the fee account (also the admin) holds no ETH balance in the contract
  for:
  - whose
- id: fee-account
  call: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  fn: feeAccount()(address)
  is: '0x998dc1d6bff8ed2621fbc21d78c86de300d3989a'
  says: the fee account is 0x998d...989a
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  is: 110000000000000000
  says: the contract holds 0.11 ETH
  for:
  - notes
- id: no1271-final
  bytecode: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 (final selector)
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-orders
  logs: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  topic: '0x3f7f2eda73683c21a15f9435af1028c93185b5f1fa38270762dc32be606b3e85'
  from: 26438000
  to: 26438999
  count: 0
  says: no Order event in the 1,000 blocks to the pinned block
  for:
  - what
- id: no-trades
  logs: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  topic: '0x6effdda786735d5033bfad5f53e5131abcced9e52be6c507b62d639685fbed6d'
  from: 26438000
  to: 26438999
  count: 0
  says: no Trade event in the 1,000 blocks to the pinned block
  for:
  - what
- id: no-deposits
  logs: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  topic: '0xdcbc1c05240f31ff3ad067ef1ee35ce4997762752e3a095284754544f4c709d7'
  from: 26438000
  to: 26438999
  count: 0
  says: no Deposit event in the 1,000 blocks to the pinned block
  for:
  - what
- id: admin
  call: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  fn: admin()(address)
  is: '0x998dc1d6bff8ed2621fbc21d78c86de300d3989a'
  says: the admin is 0x998d...989a
  for:
  - notes
- id: admin-live
  code: '0x998dc1d6bff8ed2621fbc21d78c86de300d3989a'
  is: delegation
  says: the admin is an account with an EIP-7702 delegation, not real code
  for:
  - notes
- id: admin-nonce
  nonce: '0x998dc1d6bff8ed2621fbc21d78c86de300d3989a'
  is: 38
  says: the admin account has sent 38 transactions
  for:
  - notes
- id: no-pause
  source: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  file: BitDex.sol
  lines:
  - 248
  - 252
  has: block.number <= expires &&
  says: trade()'s only guards are the order test, its expiry and its fill
  for:
  - notes
- id: withdraw-inverted
  source: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  file: BitDex.sol
  line: 215
  has: require(!msg.sender.call.value(amount)());
  says: withdraw() reverts when the ETH payment succeeds
  for:
  - notes
- id: withdrawtoken-inverted
  source: '0xafeb70ae58052456772f0d5e7a42e13fcd2a429e'
  file: BitDex.sol
  line: 231
  has: require(!Token(token).transfer(msg.sender, amount));
  says: withdrawToken() reverts when the token transfer returns true
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-afeb70ae, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitDex: a maker whose account takes real code loses only ECDSA-signed orders and can still post
    orders on chain with order(); no ERC-1271 path. INFORMATIONAL PQ-19 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() takes orders[user][hash] or ecrecover==user (BitDex.sol:249) and order() sets orders[msg.sender][hash] unsigned (239-243); no 1271 selectors in bytecode; no other findings"
  claims: "68aee94370ca0bc4d688b2278473e4062aa83567836308466c3ffb81963a3e5f"
related: []
---

## What happens

BitDex, an exchange, fills an order if its maker posted it on chain with order() or signed it with ECDSA. A maker whose account takes real code loses signed orders but can still post them; an EIP-7702 delegation keeps signing. It logged no order, trade or deposit in its last 1,000 blocks.

## Evidence

- trade(), line 249 of the [verified source](https://etherscan.io/address/0xafeb70ae58052456772f0d5e7a42e13fcd2a429e#code): an order counts if orders[user][hash] is set or ecrecover(…) == user.
- order(), line 241 of the [verified source](https://etherscan.io/address/0xafeb70ae58052456772f0d5e7a42e13fcd2a429e#code), records an order for its caller with no signature.

## Reviewer notes

### Mechanism

trade() (lines 245-256) hashes the order with sha256(this, ...) and accepts it if orders[user][hash] is set or ecrecover of the Ethereum-signed-message hash equals user, the block is not past expires and the fill fits amountGet; tradeBalances (lines 258-272) then moves internal balances between maker, taker and fee account. order() (lines 239-243) sets orders[msg.sender][hash] with no signature, so a maker whose account takes real code can still post orders that trade() accepts. availableVolume, testTrade and cancelOrder use the same test; a maker's signed order that no longer recovers needs no cancel. There is no ERC-1271 call. The admin (an EIP-7702-delegated account, nonce 38 at the block) can change only the admin, the fee account, the account-levels address and lower the fees; accountLevelsAddr is zero, feeTake is 0.3%. Separate from EIP-8151: withdraw (line 215) and withdrawToken (line 231) require that the payment fail, so deposits cannot be paid out through them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and trade() has only the on-chain order and the ECDSA test (line 249).
- Ruled out: a fixed gas amount for the recovery: the scan records no constant gas for its three recovery calls; solc 0.4 forwards all gas to the precompile.
- Ruled out: a signature another party already holds and relies on: the order is checked in the same call that fills it, and the maker can post it on chain instead.
- Ruled out: a pause or closed path: trade() has no flag or phase guard (lines 248-252), only the order's own expiry and fill, and deposit() is open to anyone.
- Ruled out: copies: the dossier lists no other address with this code; this address is a standalone deployment with its own admin set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
