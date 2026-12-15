---
id: singlepullpayment-24500a5e-signed-shortcut-lost
format: 2
title: PumaPay pull payments stop for customers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A customer who moves to real code loses only the signed pull payment; a direct PMA transfer still
  pays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  name: SinglePullPayment
  project: pumapay
  code: verified
  code_url: https://etherscan.io/address/0x24500a5e24ced48eace9fb872bc8ecfd943f6e77#code
  copies: 1
  upgradeable: 'no'
  admin: '0x785ce4c81b873f2eee1532bbcd6ef7ef10ecc022'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell customers to finish signed pull payments before moving their accounts to real code, and to pay by direct
  PMA transfer after.
evidence_level: source
checks:
- id: ecdsa
  source: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  file: SinglePullPayment.sol
  line: 406
  has: v, r, s) == _pullPayment.customerAddress;
  says: the payment counts only if the ECDSA signature recovers to the customer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: executor-gate
  source: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  file: SinglePullPayment.sol
  line: 231
  has: require(executors[msg.sender], "msg.sender not an executor");
  says: only an enabled executor can submit a pull payment
  for:
  - what
- id: pull-from
  source: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  file: SinglePullPayment.sol
  lines:
  - 358
  - 359
  has: _addresses[0],
  says: transferFrom takes the PMA from the customer
  for:
  - evidence-1
  - justification
  - what
- id: pull-to
  source: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  file: SinglePullPayment.sol
  lines:
  - 358
  - 360
  has: _addresses[1],
  says: transferFrom pays the receiver
  for:
  - what
- id: token
  call: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  fn: token()(address)
  args: []
  is: '0x846c66cf71c43f80403b51fe3906b3599d63336f'
  says: the token the contract pulls is 0x846c...336f
  for:
  - what
- id: token-symbol
  call: '0x846c66cf71c43f80403b51fe3906b3599d63336f'
  fn: symbol()(string)
  args: []
  is: PMA
  says: the token is PumaPay's PMA
  for:
  - what
- id: pma-transfer
  selector: '0x846c66cf71c43f80403b51fe3906b3599d63336f'
  fn: transfer(address,uint256)
  says: PMA has a direct transfer the customer can call without a signature
  for:
  - action
  - justification
  - what
- id: exec1
  call: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  fn: executors(address)(bool)
  args:
  - '0xd8d0eed6de6ddc3a51a96bfe3ab2026df455c0af'
  is: true
  says: executor 0xd8d0...c0af is enabled at the block
  for:
  - evidence-2
- id: exec2
  call: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  fn: executors(address)(bool)
  args:
  - '0x67a4e8011fa2bfa7158baabff4c4d16f916c0117'
  is: true
  says: executor 0x67a4...0117 is enabled at the block
  for:
  - evidence-2
- id: exec1-added
  logs: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  topic: '0x8002cf25aa76b379f7f97c8fe71f2bb091370573ab719fd656612219aae890ba'
  from: 8336228
  to: 8336228
  has: d8d0eed6de6ddc3a51a96bfe3ab2026df455c0af
  says: LogExecutorAdded for 0xd8d0...c0af in August 2019
  for:
  - evidence-2
- id: exec2-added
  logs: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  topic: '0x8002cf25aa76b379f7f97c8fe71f2bb091370573ab719fd656612219aae890ba'
  from: 8336247
  to: 8336247
  has: 67a4e8011fa2bfa7158baabff4c4d16f916c0117
  says: LogExecutorAdded for 0x67a4...0117 in August 2019
  for:
  - evidence-2
- id: owner
  call: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  fn: owner()(address)
  args: []
  is: '0x785ce4c81b873f2eee1532bbcd6ef7ef10ecc022'
  says: the owner who manages executors
  for:
  - notes
- id: owner-live
  nonce: '0x785ce4c81b873f2eee1532bbcd6ef7ef10ecc022'
  min: 4006
  says: the owner account has sent transactions
  for:
  - notes
- id: gas-forward
  bytecode: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  has: 5afa
  says: the recovery's STATICCALL forwards the remaining gas
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: pma-held
  call: '0x846c66cf71c43f80403b51fe3906b3599d63336f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  is: 0
  says: the contract holds no PMA
  for:
  - notes
- id: team
  source: '0x24500a5e24ced48eace9fb872bc8ecfd943f6e77'
  file: SinglePullPayment.sol
  line: 187
  has: '@author PumaPay Dev Team'
  says: the verified source names PumaPay's team as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-24500a5e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: refuter agrees: executors only call, customers sign; direct PMA transfer stays open, so PQ-19 INFORMATIONAL'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerPullPayment requires ecrecover to equal the customer (SinglePullPayment.sol:406) before transferFrom (358-362); both executors are enabled at the block and PMA keeps a direct transfer."
  claims: "0e39d5c9633402bb17ff723e96822882b6f79713ef175c963d59226a0a1e7a31"
related: []
---

## What happens

PumaPay's SinglePullPayment lets an executor move PMA from a customer to a receiver when the customer signed the payment with ECDSA. A customer whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. The customer can still pay with a direct PMA transfer.

## Evidence

- [registerPullPayment](https://etherscan.io/address/0x24500a5e24ced48eace9fb872bc8ecfd943f6e77#code) pays only if the ECDSA signature recovers to the customer, then pulls the customer's PMA.
- Two [executors](https://etherscan.io/address/0x24500a5e24ced48eace9fb872bc8ecfd943f6e77#code) added in 2019 are still enabled and can submit signed payments.

## Reviewer notes

### Mechanism

registerPullPayment (lines 324-373) is gated by isExecutor (line 231: executors[msg.sender]). It stores the payment, then isValidRegistration (lines 385-406) hashes paymentID, businessID, amount, customer, receiver and reference and requires ecrecover(hash, v, r, s) == customerAddress (line 406); on success token.transferFrom(customer, receiver, amount) (lines 358-362) moves PMA (token() is 0x846c...336f, symbol PMA). The recovered address is the customer named in the call, not a stored key: the executors are checked by msg.sender, so the old claim that the executor keys are the signer (rotate before migrating) does not fit. Executors 0xd8d0...c0af and 0x67a4...0117 were added at blocks 8,336,228 and 8,336,247 and are enabled at the block; both are EOAs (nonces 322 and 273). The owner 0x785c...c022 is an EOA with nonce 4,006 and can add or remove executors (lines 284-306). The signature is checked in the same call that uses it, so nothing another party already relied on is voided.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer key (the old root issue): the recovered address is compared with _addresses[0], the customer named in the call (line 406); executors are matched by msg.sender (line 231).
- Ruled out: a fixed gas amount: the recovery is a STATICCALL that forwards GAS (bytecode 5afa at the call site), so nothing fails at activation with nobody migrating.
- Ruled out: an ERC-1271 or code-size path for customers with code: the source has none (lines 385-406).
- Ruled out: a later re-check of a signature others relied on: the signature is checked and used in the same call, so it is a notice, not a rated finding.
- Ruled out: funds held: 0 ETH and 0 PMA at the block; the contract moves PMA straight from the customer to the receiver and does not hold it.
- Ruled out: this contract has no direct payment function of its own; the direct path is the customer's own PMA transfer to the receiver.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
