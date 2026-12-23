---
id: etherdelta-e1746aa4-signed-shortcut-lost
format: 2
title: EtherDelta makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a maker who moves to real code, and that maker can still post orders on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  name: EtherDelta
  code: verified
  code_url: https://etherscan.io/address/0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x077e4c395c751e69f00ae6db23aa87cf173fc6b1'
value:
  usd: 211
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts take real code to post their orders on chain with order() instead of signing
  them.
evidence_level: source
checks:
- id: trade-or
  source: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  file: EtherDelta.sol
  line: 305
  has: if (!((orders[user][hash] ||
  says: trade accepts an order posted on chain by its maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-ec
  source: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  file: EtherDelta.sol
  line: 306
  has: ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),v,r,s) == user
  says: or an order whose ECDSA signature recovers to the maker named in the call
  for:
  - evidence-1
  - justification
  - what
- id: order
  source: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  file: EtherDelta.sol
  lines:
  - 284
  - 286
  has: orders[msg.sender][hash] = true;
  says: order() posts the caller's order on chain without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  file: EtherDelta.sol
  lines:
  - 411
  - 412
  has: ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),v,r,s) == msg.sender
  says: cancelOrder takes an order posted by the caller or signed by it
  for:
  - notes
- id: deposit
  source: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  file: EtherDelta.sol
  line: 226
  has: tokens[etherAddress][msg.sender] = safeAdd(tokens[etherAddress][msg.sender], msg.value);
  says: deposited ETH is credited to the depositor
  for:
  - whose
- id: withdraw
  source: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  file: EtherDelta.sol
  line: 237
  has: msg.sender.transfer(amount);
  says: withdraw pays ETH with a 2,300-gas transfer
  for:
  - notes
- id: admin-fns
  source: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  file: EtherDelta.sol
  lines:
  - 201
  - 222
  has: function changeFeeTake(uint newFee) onlyAdmin public
  says: the admin functions change only the admin, the fee account and the fee
  for:
  - notes
- id: credit
  call: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xc63d68868fe195ba925f526f1f58ad709d29f4ba'
  is: '13148542000000000'
  says: a trader is credited 0.0131 ETH at the block
  for:
  - whose
- id: fee
  call: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x88df955fc88f253e21beeccfdd81f01d141219c9'
  is: '67950000000000'
  says: the fee account is credited only 0.00007 ETH
  for:
  - whose
- id: bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  is: '116949242000000000'
  says: the contract holds 0.116949242 ETH at the block
  for:
  - evidence-2
  - what
- id: bal-2019
  call: '0xeefba1e63905ef1d7acba5a8513c70307c1ce441'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  is: '116949242000000000'
  at: 7929876
  says: the balance was the same at block 7,929,876 (2019-06-10), read through the older Multicall
  for:
  - evidence-2
  - what
- id: admin
  call: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  fn: admin()(address)
  is: '0x077e4c395c751e69f00ae6db23aa87cf173fc6b1'
  says: the admin at the block
  for:
  - notes
- id: admin-eoa
  code: '0x077e4c395c751e69f00ae6db23aa87cf173fc6b1'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: no-proxy
  storage: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-1271
  selector: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: trade-2019
  tx: '0x4b03114862a24d8808e74b1565bdf3e3aa42b545a57189e1bb3cab9d5c325076'
  to: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  ok: true
  says: a transaction to this address succeeded in February 2019
  for:
  - notes
- id: trade-log
  logs: '0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf'
  topic: '0x6effdda786735d5033bfad5f53e5131abcced9e52be6c507b62d639685fbed6d'
  from: 7210063
  to: 7210063
  count: 1
  says: the address logged one Trade event in block 7,210,063
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e1746aa4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDelta copy, idle with 0.117 ETH: a maker whose account takes real code loses only the signed
    order path and can still post orders with order(). INFORMATIONAL PQ-19 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (EtherDelta.sol:305-306) accepts orders[user][hash] or ecrecover == user, order() (284-286) sets that flag by direct call; no ERC-1271, proxy or admin path changes it"
  claims: "24d8710714e9b9afe18b109068db59457552696a32a39ec3aa10d029f57d7401"
related: []
---

## What happens

EtherDelta, an exchange, fills an order that its maker posted on chain or signed with ECDSA. A maker whose account takes real code can no longer sign orders but can still post them; an EIP-7702 delegation keeps signing. It is idle and holds 0.117 ETH, the same as in June 2019.

## Evidence

- [trade](https://etherscan.io/address/0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf#code) takes an order if orders[user][hash] is set or ecrecover(...) == user; order() sets that flag by a direct call.
- The [contract](https://etherscan.io/address/0xe1746aa4c9489acabab5e5fcfe154a8cd8f40edf) holds 0.117 ETH at the block, the same balance as at block 7,929,876 (June 2019).

## Reviewer notes

### Mechanism

trade (lines 291-318) hashes the order with sha256(this, tokenGet, amountGet, tokenGive, amountGive, expires, nonce) and accepts it if orders[user][hash] is true or ecrecover of the eth_sign-prefixed hash equals user, the order has not expired and is not overfilled; tradeBalances then moves the maker's tokenGive credit to msg.sender. order() (lines 278-289) sets orders[msg.sender][hash] = true by a direct call, so a maker whose account has real code keeps the act by posting the order. availableVolume (line 371) and cancelOrder (lines 411-412) use the same either-or check; cancelOrder compares with msg.sender, and a maker can post the order first and then cancel it. No ERC-1271 path. The admin (an EOA) can change only the admin, the fee account and the fee (lines 201-222), not the order check; no proxy and no upgrade function. A transaction to this address succeeded in block 7,210,063 (February 2019, tx 0x4b03…5076) and the address logged a Trade event in that block; the ETH balance was already 0.116949242 ETH in June 2019.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for makers with code: the code has no isValidSignature(bytes32,bytes) selector and the source has no such call.
- Ruled out: A fixed gas amount for the recovery: Solidity's ecrecover here forwards all gas; the scan found no gas constant.
- Ruled out: A signature others relied on and checked later: the signed order is checked in the same trade call that uses it, and the maker can cancel it with cancelOrder.
- Ruled out: Copies or proxies: the dossier lists none, and the address runs its own state (admin set, balance held).
- Ruled out: Withdraw pays ETH with a 2,300-gas transfer (line 237): a depositor whose new code needs more gas to receive cannot withdraw ETH that way; this is a migration effect outside the signed path, not folded into this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
