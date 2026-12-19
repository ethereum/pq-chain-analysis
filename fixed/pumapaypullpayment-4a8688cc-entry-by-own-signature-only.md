---
id: pumapaypullpayment-4a8688cc-entry-by-own-signature-only
format: 2
title: PumaPay pull payments need the customer's own signature to start
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a customer moves its own account to real code before signing up.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  name: PumaPayPullPayment
  code: verified
  code_url: https://etherscan.io/address/0x4a8688ccc04aee23b868cf66fbbf3a88428d095b#code
  copies: 2
  family: 534d4b470b440ceaffcc96911c7ee4b1
  upgradeable: 'no'
  admin: '0x785ce4c81b873f2eee1532bbcd6ef7ef10ecc022'
value:
  usd: 1983
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before reopening it with addExecutor, give customers a sign-up path that accepts accounts with code; it
  looks dormant now.
evidence_level: source
checks:
- id: reg-ec
  source: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  file: PumaPayPullPayment.sol
  line: 986
  has: v, r, s) == _client;
  says: the registration signature must recover to the customer address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reg-call
  source: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  file: PumaPayPullPayment.sol
  line: 796
  has: require(isValidRegistration(
  says: registerPullPayment requires the customer's signature
  for:
  - justification
  - what
- id: exec-only
  source: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  file: PumaPayPullPayment.sol
  line: 768
  has: isExecutor()
  says: only an executor can register a payment
  for:
  - what
- id: pull
  source: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  file: PumaPayPullPayment.sol
  line: 905
  has: token.transferFrom(
  says: payments are pulled through the customer's token allowance
  for:
  - notes
- id: owner
  call: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  fn: owner()(address)
  is: '0x785ce4c81b873f2eee1532bbcd6ef7ef10ecc022'
  says: the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0x785ce4c81b873f2eee1532bbcd6ef7ef10ecc022'
  min: 4006
  says: the owner account has sent transactions
  for:
  - notes
- id: add-exec
  source: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  file: PumaPayPullPayment.sol
  line: 684
  has: function addExecutor(
  says: the owner can add executors
  for:
  - notes
- id: token-approve
  selector: '0x846c66cf71c43f80403b51fe3906b3599d63336f'
  fn: approve(address,uint256)
  says: the customer can lower its PMA allowance with a direct call
  for:
  - notes
- id: old-exec-gone
  call: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  fn: executors(address)(bool)
  args:
  - '0x2b297661044404e4dd5664c49afc6c21d0e2ff60'
  is: 'false'
  says: the address seen in 2019 recoveries is not an executor at the block
  for:
  - action
- id: add-exec2
  source: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  file: PumaPayPullPayment.sol
  line: 684
  has: function addExecutor(
  says: the owner can add executors
  for:
  - action
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  is: '1099150000000000000'
  says: the contract holds 1.09915 ETH
  for:
  - whose
- id: fund-exec
  source: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  file: PumaPayPullPayment.sol
  line: 690
  has: _executor.transfer(FUNDING_AMOUNT);
  says: the ETH funds executors' gas
  for:
  - whose
- id: fund-owner
  source: '0x4a8688ccc04aee23b868cf66fbbf3a88428d095b'
  file: PumaPayPullPayment.sol
  line: 694
  has: owner().transfer(FUNDING_AMOUNT);
  says: the ETH tops up the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a8688cc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 1.099 ETH ($1,983) is the operator''s gas float for its owner and executors, not users''
    funds; customers'' PMA stays in their wallets; action: the card should say the contract looks dormant (no transactions
    in 90 days, the 2019 executor removed) and that the owner can reopen it with addExecutor (the card was edited
    after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PumaPayPullPayment (verified): an executor registers a pull payment only with the customer''s
    own ECDSA signature (no ERC-1271); payments are then pulled through the allowance, and a customer can stop them
    by lowering its PMA allowance directly, so not PQ-16. Re-rated LOW -> INFORMATIONAL PQ-21 (entry only by one''s
    own signature). Dormant: no transaction in 90 days, the 2019 executor is no longer one; the live owner can add
    executors. Candidate: which executors are enabled (logs). Reader corrections from the refuter: whose is operator
    (the 1.099 ETH funds the executors'' and owner''s gas, not customers), and the action names the dormancy and
    addExecutor (refuter''s checks added).'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidRegistration requires the recovered signer == _client (PumaPayPullPayment.sol:986), the only registration path (796); owner can add executors (684), not retired"
  claims: "cf39256f58213e1c53a907cf1732f8c674ed70ac23626966dc158e3a04e62c19"
related: []
---

## What happens

PumaPay's pull payment contract registers a subscription only with the customer's own ECDSA signature, sent in by an executor. A customer whose account takes real code cannot sign up; an EIP-7702 delegation keeps working.

## Evidence

- [isValidRegistration](https://etherscan.io/address/0x4a8688ccc04aee23b868cf66fbbf3a88428d095b#code) recovers the signature and requires it to equal the customer address.

## Reviewer notes

### Mechanism

registerPullPayment (executor only, line 768) stores the payment for the customer _addresses[0] and requires isValidRegistration, which recovers an ECDSA signature over the payment terms and compares it with the customer (line 986). There is no ERC-1271 path and no way for the customer to register directly. deletePullPayment likewise needs the customer's signature (line 1016), but a customer can always stop payments by lowering its allowance on the PMA token, which executePullPayment draws through transferFrom (line 905). The owner is a live externally owned account (nonce 4006) that can add executors (line 684), so registration stays open. Use: no transaction in 90 days; the executor seen in the 2019 recoveries is no longer one, and the live owner can add executors (addExecutor). The 1.099 ETH held funds the executors' and owner's gas, not customers; customers' PMA stays in their wallets.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct registration by the customer: registerPullPayment requires an executor caller and the customer's signature (lines 768, 986).
- Ruled out: a locked exit: a customer stops pulls by reducing its PMA allowance on the token, so the signed deletion is not the only way out (line 905).
- Ruled out: a fixed gas budget: ecrecover is called through Solidity's builtin, which forwards all gas.

### Questions

- Which executors are enabled at the block, and does PumaPay still register payments here? Only logs show it; no call to the contract reached it in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
