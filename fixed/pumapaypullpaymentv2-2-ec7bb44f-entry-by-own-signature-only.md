---
id: pumapaypullpaymentv2-2-ec7bb44f-entry-by-own-signature-only
format: 2
title: PumaPay customers whose accounts take real code cannot sign up for pull payments
status: candidate
severity: INFORMATIONAL
justification: A new pull payment needs the customer's ECDSA signature; a customer whose account takes real code
  can no longer sign up.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec7bb44fd9a199aba45176abb67d4ff5058490bf'
  name: PumaPayPullPaymentV2_2
  code: verified
  code_url: https://etherscan.io/address/0xec7bb44fd9a199aba45176abb67d4ff5058490bf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x785ce4c81b873f2eee1532bbcd6ef7ef10ecc022'
value:
  usd: 902
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask customers to delete their pull payments, which also needs their signature, before moving their accounts
  to real code.
evidence_level: source
checks:
- id: reg-exec
  source: '0xec7bb44fd9a199aba45176abb67d4ff5058490bf'
  file: PumaPayPullPaymentV2_2.sol
  lines:
  - 376
  - 388
  has: isExecutor()
  says: registerPullPayment can be called only by an executor
  for:
  - evidence-1
  - justification
  - what
- id: reg-req
  source: '0xec7bb44fd9a199aba45176abb67d4ff5058490bf'
  file: PumaPayPullPaymentV2_2.sol
  lines:
  - 423
  - 429
  has: Invalid pull payment registration - ECRECOVER_FAILED
  says: registration requires the customer's signature to check out
  for:
  - evidence-1
  - justification
  - what
- id: reg-rec
  source: '0xec7bb44fd9a199aba45176abb67d4ff5058490bf'
  file: PumaPayPullPaymentV2_2.sol
  line: 665
  has: v, r, s) == _customerAddress;
  says: the recovered address must equal the customer named in the call
  for:
  - evidence-1
  - justification
  - what
- id: reg-pull
  source: '0xec7bb44fd9a199aba45176abb67d4ff5058490bf'
  file: PumaPayPullPaymentV2_2.sol
  line: 589
  has: require(token.transferFrom(_addresses[0], _addresses[2], amountInPMA));
  says: a payment on registration pulls tokens from the customer to the treasury
  for:
  - what
- id: no-1271
  bytecode: '0xec7bb44fd9a199aba45176abb67d4ff5058490bf'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: exec-1
  call: '0xec7bb44fd9a199aba45176abb67d4ff5058490bf'
  fn: executors(address)(bool)
  args:
  - '0xd8d0eed6de6ddc3a51a96bfe3ab2026df455c0af'
  is: 'true'
  says: first deployment executor is still an executor
  for:
  - what
- id: exec-2
  call: '0xec7bb44fd9a199aba45176abb67d4ff5058490bf'
  fn: executors(address)(bool)
  args:
  - '0x67a4e8011fa2bfa7158baabff4c4d16f916c0117'
  is: 'true'
  says: second deployment executor is still an executor
  for:
  - what
- id: del-rec
  source: '0xec7bb44fd9a199aba45176abb67d4ff5058490bf'
  file: PumaPayPullPaymentV2_2.sol
  line: 694
  has: v, r, s) == _customerAddress
  says: deletion also needs the customer's ECDSA signature
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec7bb44f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: should not be empty; deletePullPayment also needs the customer''s ECDSA signature, so:
    cancel pull payments (or revoke the PMA approval) before migrating your account to code (the card was edited
    after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PumaPayPullPaymentV2_2 (verified): an executor registers a customer''s pull payment only with the
    customer''s ECDSA signature (no ERC-1271), and no direct call registers one, so a customer with real code can
    no longer sign up: moved from signed-shortcut-lost to entry-by-own-signature-only, INFORMATIONAL PQ-21. Registration
    can still run (both deployment executors still set, owner an EOA). The refuter''s objection is taken: deletion
    also needs the customer''s signature, so the action asks customers to delete pull payments first.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every checked claim holds at the block: registration is executor-only and requires ecrecover to equal the customer named in the call, with no ERC-1271 path; PQ-21, migration-notice and INFORMATIONAL follow the rules, and the open question correctly keeps it a candidate."
  claims: "551a4362ec66a9776df0e01ed976b8c404e4b3d6bc0ad2f9e83bc5ef1a69a34f"
related: []
---

## What happens

An executor registers a customer's pull payment only with that customer's ECDSA signature, and the first payment pulls the customer's tokens. A customer whose account moves to real code can no longer sign up; an EIP-7702 delegation keeps working.

## Evidence

- [registerPullPayment](https://etherscan.io/address/0xec7bb44fd9a199aba45176abb67d4ff5058490bf#code) is open to executors only and requires the signature to recover to the customer named in the call.

## Reviewer notes

### Mechanism

registerPullPayment (line 376) has the isExecutor modifier (line 387) and requires isValidRegistration (line 423-429), which compares ecrecover over the payment's terms with the customer address given in the call (line 665). No function registers a pull payment for the caller without that signature. deletePullPayment (line 499) is also executor-only and requires the customer's signature over the payment ID and executor (lines 513, 694); a customer with real code can instead stop pulls by revoking the token allowance, since executePullPayment pulls with transferFrom (line 560).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for customers with code: isValidRegistration and isValidDeletion use ecrecover only (lines 665, 694).
- Ruled out: fixed gas for the recovery: the source calls ecrecover directly, which forwards all gas.
- Ruled out: a direct registration by the customer: the only writer of a new pull payment is registerPullPayment, executor-only (line 387).

### Questions

- Which executors are set at block 26,438,999 (LogExecutorAdded / LogExecutorRemoved logs)? The dossier shows no call in the last 90 days and the last recovery at block 13,225,488 (2021), so the service may be dormant; the owner 0x785c...c022 is an EOA with nonce 4006 that can add executors.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
