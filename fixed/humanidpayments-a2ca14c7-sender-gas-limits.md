---
id: humanidpayments-a2ca14c7-sender-gas-limits
format: 2
title: Payments sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Payers' limits leave less spare gas than the dearer recovery needs; a new estimate fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  name: HumanIDPayments
  code: verified
  code_url: https://etherscan.io/address/0xa2ca14c7d625895e6939961b87ce378836ca840f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 94
  whose: operator
  basis: held
activity:
  txs_90d: 2328
impact: liveness
action: Have the app and wallets that set pay gas limits re-estimate them under EIP-8151; many payers' limits sit
  about 1,160 above gas used.
evidence_level: executed
checks:
- id: pay
  source: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  file: contracts/HumanIDPayments.sol
  line: 110
  has: _processPayment(commitment, service, msg.value, timestamp, signature);
  says: pay records a payment of the ETH sent through _processPayment
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  file: contracts/HumanIDPayments.sol
  line: 180
  has: address signer = messageHash.toEthSignedMessageHash().recover(signature);
  says: the oracle's signature over the payment is recovered
  for:
  - evidence-1
  - justification
  - what
- id: oracle
  source: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  file: contracts/HumanIDPayments.sol
  line: 181
  has: if (signer != oracleAddress) revert InvalidSignature();
  says: the recovered signer must be the stored oracle
  for:
  - evidence-1
  - what
- id: ecr
  source: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recover is a plain ecrecover with no gas amount set in code
  for:
  - evidence-1
  - justification
  - what
- id: oracle-now
  call: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  fn: oracleAddress()(address)
  is: '0x1f39402d34ea3024dc7f6afc6addde198332a307'
  says: the oracle at the block is 0x1f39...a307
  for:
  - what
- id: p1-code
  code: '0xd6bb65fffa6918a2e3154f1b67457cd720d754d1'
  is: empty
  says: payer 0xd6bb...54d1 is an account without code that sets its own gas limit
  for:
  - action
- id: tx1
  tx: '0xecd53595055c723ba762df49f9f9758478ed4d3c7fe293b051049c3181a74c13'
  to: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  ok: true
  says: a payment from 0xd6bb...54d1 succeeded at block 26,438,402
  for:
  - action
  - evidence-2
  - what
- id: tx2
  tx: '0xf3c5a0583ed03d8acb4e85cf02552aa43e449f3ff15a11adbda76d7f4e4f55b8'
  to: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  ok: true
  says: a payment from 0x68d8...6d61 succeeded at block 26,400,739
  for:
  - action
  - evidence-3
  - what
- id: r1-ok
  replay: '0xecd53595055c723ba762df49f9f9758478ed4d3c7fe293b051049c3181a74c13'
  run: today
  ok: true
  says: replayed today it reproduces its receipt (146,094 gas)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r1-fail
  replay: '0xecd53595055c723ba762df49f9f9758478ed4d3c7fe293b051049c3181a74c13'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 147,257 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r2-ok
  replay: '0xf3c5a0583ed03d8acb4e85cf02552aa43e449f3ff15a11adbda76d7f4e4f55b8'
  run: today
  ok: true
  says: replayed today it reproduces its receipt (146,046 gas)
  for:
  - action
  - evidence-3
  - what
- id: r2-fail
  replay: '0xf3c5a0583ed03d8acb4e85cf02552aa43e449f3ff15a11adbda76d7f4e4f55b8'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 147,208 limit
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-role
  call: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x1f39402d34ea3024dc7f6afc6addde198332a307'
  is: 'true'
  says: the oracle key holds ADMIN_ROLE
  for:
  - whose
- id: sweep
  logs: '0xa2ca14c7d625895e6939961b87ce378836ca840f'
  topic: '0x8b192dc173e314b16d9067e45c2afbdcdc1713fc4fe1a95aff9076249648abc0'
  from: 26437000
  to: 26438999
  count: 1
  has: cc2ca22aaefe22a0144a0260731a40a725affff0
  says: the admin swept the balance to 0xcc2c...fff0 at block 26,438,420
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a2ca14c7, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the header reads ''whose funds not established''; set value.whose to operator. The oracle
    key 0x1f39...a307 holds ADMIN_ROLE and made all 86 AdminWithdrawal sweeps in the 90-day window (to 0xcc2c...fff0
    and itself), and lines 253-260 call the balance a refund reserve that is swept regularly. Back it with checks
    admin-role (hasRole(ADMIN_ROLE, 0x1f39...) is true) and sweep (AdminWithdrawal log at 26,438,420). The rest
    of the card holds: re-bisected margins are 1,099 and 1,162; 553 of 1,911 d (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: HumanIDPayments: pay recovers the stored oracle (cold, +3,100) with no fixed gas; 553 of 1,911 direct
    pays tight (1,162-1,163 spare, one estimator''s output) from 344 payers, re-bisected by the refuter; the 29
    relayed pays are not tight. LOW PQ-18, liveness, candidate; the action names the app and wallets that set pay
    limits. whose operator: the balance is a refund reserve the admin key sweeps (refuter''s fix with its checks),
    applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

This contract records ETH payments for Human ID services; pay requires the oracle's signature, recovered with ecrecover given no fixed gas amount. Many payers set limits about 1,160 gas above what pay uses, so those payments run out of gas under EIP-8151.

## Evidence

- [pay](https://etherscan.io/address/0xa2ca14c7d625895e6939961b87ce378836ca840f#code) recovers the oracle's signature with ecrecover and requires the stored oracle; the code sets no gas amount.
- [This payment](https://etherscan.io/tx/0xecd53595055c723ba762df49f9f9758478ed4d3c7fe293b051049c3181a74c13) succeeds today and runs out of gas under EIP-8151 at its payer's limit of 147,257.
- [Another](https://etherscan.io/tx/0xf3c5a0583ed03d8acb4e85cf02552aa43e449f3ff15a11adbda76d7f4e4f55b8), from another payer, runs out of gas under EIP-8151 at its limit of 147,208.

## Reviewer notes

### Mechanism

pay (HumanIDPayments.sol 104-111) is payable and open to anyone; _processPayment (158-194) checks the amount, that the commitment is new and the timestamp, then recovers the oracle's EIP-191 signature with OpenZeppelin ECDSA.recover (180; a plain ecrecover, ECDSA.sol 139, given all but 1/64 of the gas), requires the stored oracleAddress 0x1f39...a307 (181) and stores the payment. The oracle is only read from storage and is not the payer, so its account is cold under EIP-8151: 3,100 more gas per payment. pay has no refund and no inner call, so the least limit that passes equals the gas used: 0xecd5...4c13 (block 26,438,402, 2026-11-18, payer 0xd6bb...54d1, no code, value 0.00275 ETH) passes by eth_call bisect at the block before (same sender, calldata, value) at 146,094, its gas used; a limit 1,163 above it. 0xf3c5...55b8 (block 26,400,739) used 146,046 with a limit of 147,208.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: how many are tight (blocks 25,791,000-26,438,999, PaymentReceived logs in 2,000-block windows, each transaction's limit and receipt): 1,940 payments in 1,940 transactions; 1,911 call pay here directly. 553 of the 1,911 (from 344 payers, limits 1,162 or 1,163 above the gas used, so at most that above the least that passes) are tight; the other 1,358 are at least 15,886 above. Too many payers to name: the action names the app and wallets. The 553 run from block 25,793,328 (2026-08-20) to 0xecd5...4c13 (block 26,438,402, 2026-11-18), the last found.
- Ruled out: relayers or routers in front: 29 payments went through EntryPoint 0x5ff137d4 (20), EntryPoint 0x00000000...a032 (3), 0x36a7cd5b (4) and DelegationManager 0xdb9b1e94 (2); their transaction limits are at least 23,106 above the gas used; user-operation limits were not measured.
- Ruled out: a fixed gas amount: ECDSA.sol 139 is a plain ecrecover; the replays end out of gas at the payer's own limit.
- Ruled out: refund by signature (205-225) also recovers the oracle; no RefundIssued log in the window (168 RefundIssuedByAdmin), so it gives no gas row.
- Ruled out: the oracle's migration notice is the separate card humanidpayments-a2ca14c7-rotate-signer-before-migrating; not folded here.

### Questions

- No eip8151_more_gas replay exists for 0xecd53595...4c13 or 0xf3c5a058...55b8: do they succeed under EIP-8151 with 300,000 more gas? That more gas fixes it rests on the code fixing no gas amount to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
