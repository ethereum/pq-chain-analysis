---
id: subscriptions-59fec9ac-rotate-signer-before-migrating
format: 2
title: BitxPay subscriptions stop if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the BitxPay key's account takes real code; the owner can then set new signer keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  name: Subscriptions
  project: bitxpay
  code: verified
  code_url: https://etherscan.io/address/0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xded76bed9338c130ae602344436802dc592b911e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set new keys with setPlanSigner and setQuoteSigner before moving the plan and quote signer's account to
  real code.
evidence_level: source
checks:
- id: plansig
  source: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  file: src/Subscriptions.sol
  line: 478
  has: if (ECDSA.recover(digest, bitxpaySig) != planSigner) revert BadPlanSignerSignature();
  says: a plan's BitxPay signature is recovered with ECDSA and must equal the stored planSigner
  for:
  - evidence-1
  - justification
  - what
- id: quotesig
  source: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  file: src/Subscriptions.sol
  line: 482
  has: if (ECDSA.recover(hashQuote(quote), sig) != quoteSigner) revert BadQuoteSignature();
  says: a quote's signature is recovered with ECDSA and must equal the stored quoteSigner
  for:
  - evidence-1
  - justification
  - what
- id: quotecall
  source: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  file: src/Subscriptions.sol
  line: 203
  has: _verifyQuoteSig(p.quote, p.quoteSig);
  says: every pull leg of a charge by value checks its quote signature
  for:
  - what
- id: setplan
  source: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  file: src/Subscriptions.sol
  lines:
  - 349
  - 353
  has: planSigner = planSigner_;
  says: the owner can replace planSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setquote
  source: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  file: src/Subscriptions.sol
  lines:
  - 355
  - 359
  has: quoteSigner = quoteSigner_;
  says: the owner can replace quoteSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  file: src/Subscriptions.sol
  line: 65
  has: if (msg.sender != owner) revert NotOwner();
  says: owner functions check only the caller, so they work from an account with code too
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  fn: owner()(address)
  is: '0xded76bed9338c130ae602344436802dc592b911e'
  says: the owner at the block
  for:
  - action
  - what
- id: plansigner
  call: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  fn: planSigner()(address)
  is: '0xded76bed9338c130ae602344436802dc592b911e'
  says: the plan key is the owner's account
  for:
  - what
- id: quotesigner
  call: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  fn: quoteSigner()(address)
  is: '0xded76bed9338c130ae602344436802dc592b911e'
  says: the quote key is the owner's account
  for:
  - what
- id: eoa
  code: '0xded76bed9338c130ae602344436802dc592b911e'
  is: empty
  says: the key's account has no code at the block
  for:
  - what
- id: eoanonce
  nonce: '0xded76bed9338c130ae602344436802dc592b911e'
  min: 520
  says: the key's account has sent 520 transactions, so it is live
  for:
  - notes
- id: nextsub
  call: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  fn: nextSubId()(uint256)
  is: 1
  says: no subscription has been created yet
  for:
  - what
- id: pull1
  source: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  file: src/Subscriptions.sol
  line: 155
  has: _pullExact(plan.token, s.subscriber, plan.destination, total);
  says: charges pull subscribers' tokens to the merchant's destination
  for:
  - whose
- id: pull2
  source: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  file: src/Subscriptions.sol
  line: 178
  has: _pullExact(tokens[i], s.subscriber, plan.destination, amounts[i]);
  says: charges by value pull subscribers' tokens to the merchant's destination
  for:
  - whose
- id: no1271
  selector: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: team
  source: '0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b'
  file: src/Subscriptions.sol
  line: 82
  has: EIP712("BitxPaySubscriptions", "1")
  says: the verified source names BitxPay as the contract's team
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
- who: r-59fec9ac, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BitxPay Subscriptions: plan and quote signatures must recover to two stored keys; the live owner
    can replace them. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: plan and quote signatures must recover to two stored keys; the live owner replaces both by a direct call; no subscription exists: PQ-17, covered."
  claims: "e41492dd3909621b49434290907753d1581665b5bd85b61ad02042264685e20e"
related: []
---

## What happens

BitxPay's subscription contract accepts a plan only with its plan key's ECDSA signature, and a charge by value only with quotes its quote key signs. Both keys and the owner are one plain account; no subscription exists yet. If it takes real code, both checks fail until the owner sets new keys.

## Evidence

- [The contract](https://etherscan.io/address/0x59fec9ac7c212d4b7807de3bcdf264a66d3a166b#code) compares recovered addresses with planSigner and quoteSigner; the owner replaces them with setPlanSigner and setQuoteSigner.

## Reviewer notes

### Mechanism

subscribeByAmount and subscribeByValue (lines 96-122) call _verifyPlanSigs (lines 473-479), which recovers the merchant's and BitxPay's signatures over the EIP-712 plan with OpenZeppelin ECDSA.recover and requires the second to equal the stored planSigner. chargeByValue (lines 159-181), callable only by the executor, validates every pull leg in _validatePulls, which calls _verifyQuoteSig (lines 481-483): the quote must recover to the stored quoteSigner. chargeByAmount checks no signature. setPlanSigner and setQuoteSigner (lines 349-359) replace the keys behind onlyOwner, a plain msg.sender check (line 65), so the owner can rotate the keys before or after the signer account migrates. At the block, owner, planSigner, quoteSigner and executor are all 0xded76bed9338c130ae602344436802dc592b911e, an account without code with nonce 520, and nextSubId is 1, so no subscription has been created.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the recoveries use ECDSA.recover only (lines 477-482) and the runtime code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: the merchant's signature (line 477) is compared with plan.merchant, an argument of each plan: a merchant whose account takes real code can no longer co-sign new plans at that address, but can name another address in a new plan, and existing subscriptions are charged without any merchant signature (lines 140-181).
- Ruled out: a fixed gas amount: the recoveries go through Solidity's ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
