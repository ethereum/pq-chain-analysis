---
id: pumapaypullpaymentv2-cfe4b035-entry-by-own-signature-only
format: 2
title: PumaPay customers whose accounts take real code cannot sign up for pull payments
status: candidate
severity: INFORMATIONAL
justification: A new pull payment needs the customer's ECDSA signature; one whose account takes real code cannot
  sign up.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfe4b035f17209df73198bed33793718b277981b'
  name: PumaPayPullPaymentV2
  code: verified
  code_url: https://etherscan.io/address/0xcfe4b035f17209df73198bed33793718b277981b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x785ce4c81b873f2eee1532bbcd6ef7ef10ecc022'
value:
  usd: 902
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell customers that once their accounts take real code they can no longer sign new pull payments here.
evidence_level: source
checks:
- id: reg-fn
  source: '0xcfe4b035f17209df73198bed33793718b277981b'
  file: PumaPayPullPaymentV2.sol
  line: 393
  has: function registerPullPayment(
  says: the function that registers a pull payment
  for:
  - what
- id: reg-exec
  source: '0xcfe4b035f17209df73198bed33793718b277981b'
  file: PumaPayPullPaymentV2.sol
  line: 404
  has: isExecutor()
  says: only an executor may call registerPullPayment
  for:
  - what
- id: reg-rec
  source: '0xcfe4b035f17209df73198bed33793718b277981b'
  file: PumaPayPullPaymentV2.sol
  line: 669
  has: return ecrecover(
  says: isValidRegistration recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reg-cmp
  source: '0xcfe4b035f17209df73198bed33793718b277981b'
  file: PumaPayPullPaymentV2.sol
  line: 685
  has: v, r, s) == _customerAddress;
  says: the recovered address must be the customer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0xcfe4b035f17209df73198bed33793718b277981b'
  file: PumaPayPullPaymentV2.sol
  line: 578
  has: token.transferFrom(
  says: an executed pull payment moves tokens from the customer
  for:
  - what
- id: owner-live
  nonce: '0x785ce4c81b873f2eee1532bbcd6ef7ef10ecc022'
  min: 4000
  says: the owner account has sent thousands of transactions
  for:
  - action
- id: reg-tx
  tx: '0xbf012c138c0720080a78a476df9c4d30903124cb29272e4fbdd6b25ceb16b9b8'
  to: '0xcfe4b035f17209df73198bed33793718b277981b'
  ok: true
  says: a registerPullPayment call to this contract succeeded
  for:
  - evidence-2
- id: exec-still
  call: '0xcfe4b035f17209df73198bed33793718b277981b'
  fn: executors(address)(bool)
  args:
  - '0x67a4e8011fa2bfa7158baabff4c4d16f916c0117'
  is: 'true'
  says: the executor that sent the example registration is still an executor
  for:
  - what
- id: no-1271
  bytecode: '0xcfe4b035f17209df73198bed33793718b277981b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: float-const
  source: '0xcfe4b035f17209df73198bed33793718b277981b'
  file: PumaPayPullPaymentV2.sol
  line: 225
  has: FUNDING_AMOUNT = 0.5 ether
  says: the contract keeps 0.5 ETH portions to fund its owner and executors
  for:
  - whose
- id: float-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcfe4b035f17209df73198bed33793718b277981b'
  is: '500000000000000000'
  says: the contract holds exactly one 0.5 ETH funding portion
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cfe4b035, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 0.5 ETH held is the operator''s executor gas float (FUNDING_AMOUNT), so value.whose
    should be operator; the card could also state the contract has been dormant since block 9,817,349 (2020) but
    executor 0x67a4... and the owner can still register (the card was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PumaPayPullPaymentV2 (verified): executors register a pull payment only with the customer''s own
    ECDSA signature (line 685, no ERC-1271), and no direct call registers one: moved from signed-shortcut-lost to
    entry-by-own-signature-only, INFORMATIONAL PQ-21. Registration can still run (the example''s executor is still
    one; the owner, over 4,000 transactions, can add more). The refuter''s whose point is taken: the 0.5 ETH is
    the contract''s funding portion for its executors and owner (operator). Its dormancy point is shown by the card''s
    activity (0 transactions in 90 days); no check can back a last-use date.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks (ecrecover at line 669 compared with the customer at 685, executor-only registration, no ERC-1271 path, successful registration tx); a registration by the customer's own signature with no other entry path fits PQ-21 as an INFORMATIONAL migration notice, and the open use question correctly keeps it a candidate."
  claims: "535b68d18764bf3fe0e5239bb632a0ed58541a5f5d4748e5f65166a38ff8bfa3"
related: []
---

## What happens

PumaPay's executors register a pull payment, which lets a merchant pull PMA from a customer, only with that customer's ECDSA signature. A customer whose account takes real code can no longer sign up; an EIP-7702 delegation keeps working.

## Evidence

- [isValidRegistration](https://etherscan.io/address/0xcfe4b035f17209df73198bed33793718b277981b#code) recovers the signature with ecrecover and requires it to equal the customer address.
- [A registration](https://etherscan.io/tx/0xbf012c138c0720080a78a476df9c4d30903124cb29272e4fbdd6b25ceb16b9b8) to this contract, which succeeded.

## Reviewer notes

### Mechanism

registerPullPayment (line 393) can be called only by an executor (isExecutor, line 404); it requires isValidRegistration, which recovers the customer's signature over the payment terms with ecrecover (line 669) and compares it with the customer address (line 685). deletePullPayment (line 517) also needs the customer's signature (isValidDeletion, lines 708-714). executePullPayment pulls PMA from the customer with transferFrom (line 578). The owner, an account with no code and many transactions, adds and removes executors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for customers with code: neither isValidRegistration nor isValidDeletion calls isValidSignature (lines 657-719).
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover directly, which forwards the gas available.
- Ruled out: a lost cancel: a customer can stop pulls without a signature by lowering its PMA allowance on the token, so the signed deletion is not the only way out.

### Questions

- Is the contract still used? The study's tables show its last recovery at block 9,817,349 (2020) and no call in the 90 days to the block; no check here reads that.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
