---
id: etherdelta-4b6ddb08-signed-shortcut-lost
format: 2
title: EtherDelta signed orders stop for makers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a maker that moves its account to real code, and posting the order on chain still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  name: EtherDelta
  code: verified
  code_url: https://etherscan.io/address/0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x077e4c395c751e69f00ae6db23aa87cf173fc6b1'
value:
  usd: 238
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders on chain with order() before their accounts take real code; an EIP-7702 delegation
  keeps signing.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  file: EtherDelta.sol
  line: 316
  has: ),v,r,s)==user
  says: trade accepts an order whose ECDSA signature recovers the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: posted
  source: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  file: EtherDelta.sol
  line: 315
  has: (orders[user][hash]
  says: trade also accepts an order the maker posted on chain, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  file: EtherDelta.sol
  lines:
  - 286
  - 298
  has: orders[msg.sender][hash] = true;
  says: order() lets the maker post an order on chain by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry, so a maker with real code is not asked another way
  for:
  - what
- id: tx2019
  tx: '0x92a0d0f59e1388e8749a8868adc01b1c2fa4228fa5f241228a0e2f0eb1fd5f32'
  to: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  ok: true
  says: a trade call to this contract succeeded in block 7,219,613
  for:
  - evidence-2
- id: unposted
  call: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  fn: orders(address,bytes32)(bool)
  args:
  - '0x1af5d8ec31cde8f66717ab786eee74e84aeea1ff'
  - '0x00436db3b25d5c8cfba37f37fd9bb6b18a4256bcba656de20fccc7060d38ce8f'
  is: false
  says: the maker never posted that trade's order on chain (no function clears the flag once set), so the trade
    was accepted on the signature
  for:
  - evidence-2
- id: filled
  call: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0x1af5d8ec31cde8f66717ab786eee74e84aeea1ff'
  - '0x00436db3b25d5c8cfba37f37fd9bb6b18a4256bcba656de20fccc7060d38ce8f'
  is: 4984
  says: the order hash is the one that 2019 trade filled (it filled 4,984, the amount in its input)
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  is: 132000000000000000
  says: the contract holds 0.132 ETH
  for:
  - evidence-3
- id: deposits
  source: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  file: EtherDelta.sol
  line: 224
  has: tokens[etherAddress][msg.sender] = safeAdd(tokens[etherAddress][msg.sender], msg.value);
  says: deposited ETH is credited to the depositor
  for:
  - evidence-3
  - whose
- id: feeacct
  call: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  fn: feeAccount()(address)
  is: '0x88df955fc88f253e21beECcfdD81f01D141219c9'
  says: the fee account at the block
  for:
  - evidence-3
  - whose
- id: feebal
  call: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x88df955fc88f253e21beECcfdD81f01D141219c9'
  is: 0
  says: the fee account holds no ETH in the contract
  for:
  - evidence-3
  - whose
- id: noproxy
  storage: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: withdraw
  source: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  file: EtherDelta.sol
  line: 235
  has: msg.sender.transfer(amount);
  says: withdraw pays ETH with a 2,300-gas transfer and takes no signature
  for:
  - notes
- id: adminfns
  source: '0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5'
  file: EtherDelta.sol
  lines:
  - 199
  - 220
  has: function changeFeeTake(uint newFee)
  says: the admin functions change only the admin, the fee account and the fee
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b6ddb08, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDelta: trade fills a maker''s off-chain order only on its ECDSA signature, with no ERC-1271
    path; the maker can post the same order on chain with order(), which uses the same hash. Re-rated from LOW to
    INFORMATIONAL PQ-19 on the same root issue: a maker whose account takes real code loses only signed orders.
    The deposits are users'' ETH; withdraw needs no signature. The refuter agreed and confirmed the 2019 fill rested
    on a signature.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade accepts orders[user][hash] or ecrecover==user (EtherDelta.sol:315-316) and order() posts by direct call (286-298); tx 0x92a0 input hashes to 0x0043...8f, unposted, fill 4984"
  claims: "3602aaa40d1fc0fe7fd3f25c15ce96ed8d5b7e8e859c97367d3a9aac29184041"
related: []
---

## What happens

This EtherDelta exchange fills an order that its maker either posted on chain or signed with ECDSA. A maker whose account takes real code can no longer sign orders, but can still post them on chain; an EIP-7702 delegation keeps signing.

## Evidence

- [trade](https://etherscan.io/address/0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5#code) accepts an order if the maker posted it with order() or if ecrecover returns the maker.
- [A 2019 trade](https://etherscan.io/tx/0x92a0d0f59e1388e8749a8868adc01b1c2fa4228fa5f241228a0e2f0eb1fd5f32) filled an order its maker signed and never posted.
- The [contract](https://etherscan.io/address/0x4b6ddb08e3ca085dd52266e7fd8ec91010f6f8b5) holds 0.132 ETH; deposits are credited to each depositor, and the fee account's balance is zero.

## Reviewer notes

### Mechanism

trade (lines 300-327) hashes the order with sha256(this, tokenGet, amountGet, tokenGive, amountGive, expires, nonce) and requires that orders[user][hash] is set or that ecrecover of the prefixed hash equals user, that the order has not expired and that the fill fits; tradeBalances then moves the maker's tokenGive balance to the caller and the caller's tokenGet balance to the maker. order (lines 286-298) sets orders[msg.sender][hash] by a direct call, so a maker can always post the same order on chain. availableVolume uses the same check (a view). cancelOrder (lines 412-432) accepts the caller's own posted order or its own signature; a maker with real code can post the order and then cancel it. No ERC-1271 call anywhere. Under EIP-8151 ecrecover returns nothing for a maker with real code, so its signed orders stop filling; its posted orders, deposits and withdrawals are unchanged. The admin (an EOA with 2,341 transactions) can change only the admin, the fee account and the fee (lines 199-220); no function moves a depositor's balance without that depositor's own call or order.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and the source calls none.
- Ruled out: a failure with nobody migrating: every STATICCALL in the runtime code takes its gas from the GAS opcode, so no fixed gas amount reaches the precompile; the dossier lists no replays.
- Ruled out: a proxy or an unused implementation: the EIP-1967 implementation slot is empty, the contract has its own admin and depositors with balances (0x1af5...a1ff holds 0.0155144 ETH, 0x5745...05b1 0.0144771 ETH in the contract).
- Ruled out: funds locked for a migrated depositor: withdraw pays ETH with a 2,300-gas transfer (line 235), which can fail for an account with real code, but that is not an effect of EIP-8151, and the balance can also leave through an order the depositor posts on chain; no signature is needed for either.
- Ruled out: activity: the dossier records no call in the 90 days before the block and two recoveries in February 2019; I did not check the 90-day count myself, so the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
