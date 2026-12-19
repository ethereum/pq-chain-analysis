---
id: subscriptions-559517ef-rotate-signer-before-migrating
format: 2
title: BitxPay subscriptions stop if its plan and quote signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the owner can replace both keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  name: Subscriptions
  project: bitxpay
  code: verified
  code_url: https://etherscan.io/address/0x559517ef12417efb09ca9d8ff5fe240d0bd9b834#code
  copies: 1
  upgradeable: 'no'
  admin: '0xded76bed9338c130ae602344436802dc592b911e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 71
impact: liveness
action: Replace the plan and quote signer keys with setPlanSigner and setQuoteSigner before the signer's account
  moves to real code.
evidence_level: source
checks:
- id: plansig
  source: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  file: src/Subscriptions.sol
  line: 526
  has: if (ECDSA.recover(digest, bitxpaySig) != planSigner) revert BadPlanSignerSignature();
  says: a plan's BitxPay signature must recover to the stored plan signer
  for:
  - evidence-1
  - what
- id: quotesig
  source: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  file: src/Subscriptions.sol
  line: 530
  has: if (ECDSA.recover(hashQuote(quote), sig) != quoteSigner) revert BadQuoteSignature();
  says: a price quote must recover to the stored quote signer
  for:
  - evidence-1
  - what
- id: merchantsig
  source: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  file: src/Subscriptions.sol
  line: 525
  has: if (ECDSA.recover(digest, merchantSig) != merchant) revert BadMerchantSignature();
  says: the merchant's own signature is checked against the merchant named in the plan
  for:
  - what
- id: setplan
  source: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  file: src/Subscriptions.sol
  lines:
  - 397
  - 401
  has: function setPlanSigner(address planSigner_) external onlyOwner {
  says: the owner replaces the plan signer
  for:
  - action
  - justification
  - what
- id: setquote
  source: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  file: src/Subscriptions.sol
  lines:
  - 403
  - 407
  has: function setQuoteSigner(address quoteSigner_) external onlyOwner {
  says: the owner replaces the quote signer
  for:
  - action
  - justification
  - what
- id: plan-key
  call: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  fn: planSigner()(address)
  is: '0xded76bed9338c130ae602344436802dc592b911e'
  says: the plan signer is 0xded7...911e at the block
  for:
  - what
- id: quote-key
  call: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  fn: quoteSigner()(address)
  is: '0xded76bed9338c130ae602344436802dc592b911e'
  says: the quote signer is the same key
  for:
  - what
- id: owner-key
  call: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  fn: owner()(address)
  is: '0xded76bed9338c130ae602344436802dc592b911e'
  says: the owner that can replace both keys is the same key
  for:
  - action
- id: owner-code
  code: '0xded76bed9338c130ae602344436802dc592b911e'
  is: empty
  says: the owner and both signers are a plain account, not a contract
  for:
  - notes
- id: owner-live
  nonce: '0xded76bed9338c130ae602344436802dc592b911e'
  min: 1
  says: the owner key has sent transactions, so it can call the setters
  for:
  - action
  - justification
- id: sub-tx
  tx: '0x5fb0df437e14b8f626919fdf558ff7af03c3417176ed996be92f7f630acae4d0'
  to: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  ok: true
  says: a subscribe that needs both plan signatures succeeded on 2026-10-19
  for:
  - evidence-2
  - what
- id: charge-tx
  tx: '0xf20d0a22146a01a224039c57bf4a9bf1fd6d153f1cba94d7f202312cb31940df'
  to: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  ok: true
  says: a by-value charge that needs a signed quote succeeded on 2026-10-19
  for:
  - evidence-3
  - what
- id: pull
  source: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  file: src/Subscriptions.sol
  lines:
  - 304
  - 307
  has: IERC20(token).safeTransferFrom(from, to, amount);
  says: charges pull the tokens from the subscriber's account
  for:
  - whose
- id: no-1271
  selector: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - notes
- id: project
  source: '0x559517ef12417efb09ca9d8ff5fe240d0bd9b834'
  file: src/Subscriptions.sol
  line: 29
  has: 'BitxPay Subscriptions: recurring pulls against off-chain EIP-712 plans co-signed'
  says: the verified source names BitxPay as the service that co-signs plans
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-559517ef, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitxPay Subscriptions 0x559517ef, verified source read at the block. Plans are co-signed by the
    merchant and the stored planSigner (ECDSA.recover compared at line 526); by-value charges carry a quote signed
    by the stored quoteSigner (line 530). Both keys are plain storage written only by setPlanSigner and setQuoteSigner,
    both onlyOwner, and owner(), planSigner(), quoteSigner() and executor() are all the same account with no code
    (nonce 520) at the block. A signer whose account takes real code stops recovering, so its subscribes or charges
    fail until the owner sets a new key: PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW. The
    paths are live: a subscribe on 2026-10-19 carried both plan signatures and a charge the same day carried a signed
    quote. The refuter agreed and raised no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: plans and quotes are checked with ECDSA against the stored planSigner and quoteSigner, both live at the block, and the owner can replace either key."
  claims: "f075c1da40413b841773c871eb46ce5637c8161234ef6a20936774948714280f"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: plans and quotes recover to the stored planSigner and quoteSigner, the live owner key can replace both, and real subscribe and charge txs succeeded."
  claims: "f075c1da40413b841773c871eb46ce5637c8161234ef6a20936774948714280f"
related: []
---

## What happens

Plans are co-signed by a merchant and BitxPay's plan signer; by-value charges carry a quote from BitxPay's quote signer. Both are stored keys the owner can replace, and both are live at this block. If a signer's account takes real code, the calls that check it fail until the owner sets a new key.

## Evidence

- The [verified source](https://etherscan.io/address/0x559517ef12417efb09ca9d8ff5fe240d0bd9b834#code) recovers the plan and quote signatures with ECDSA and compares them with the stored plan signer and quote signer.
- [This subscribe](https://etherscan.io/tx/0x5fb0df437e14b8f626919fdf558ff7af03c3417176ed996be92f7f630acae4d0) carried both plan signatures and succeeded on 2026-10-19.
- [This charge](https://etherscan.io/tx/0xf20d0a22146a01a224039c57bf4a9bf1fd6d153f1cba94d7f202312cb31940df) carried a signed quote and succeeded on the same day.

## Reviewer notes

### Mechanism

_verifyPlanSigs (src/Subscriptions.sol:521-527) recovers merchantSig and bitxpaySig with OpenZeppelin's ECDSA.recover and requires them to equal the plan's merchant and the stored planSigner; subscribeByAmount and subscribeByValue call it before _createSub. chargeByValue checks every pull's quote with _verifyQuoteSig (529-531), which requires the recovery to equal the stored quoteSigner. Both keys are plain storage addresses written only by setPlanSigner and setQuoteSigner (397-407, both onlyOwner). At the block owner(), planSigner(), quoteSigner() and executor() are all 0xdEd76bed9338C130ae602344436802dC592B911e, an account with no code and nonce 520. OpenZeppelin's recover reverts with ECDSAInvalidSignature when ecrecover returns zero, which EIP-8151 makes it do for an account with real code, so a migrated signer stops its path until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: isValidSignature and selector 0x1626ba7e do not appear in the verified source; _verifyPlanSigs and _verifyQuoteSig compare only the recovered address.
- Ruled out: An EIP-7702 delegation at a signer still recovers under EIP-8151, so only real code at the signer stops these calls; the card says real code for that reason.
- Ruled out: The signed paths are live, not dormant: subscribeByValue (0x5fb0df43...) succeeded at block 26,225,114 and chargeByValue (0xf20d0a22...) at block 26,225,115, both on 2026-10-19. The source has no pause, no global subscribe window and no supply cap; subscribeDeadline and revokedPlans are per-plan guards in calldata and storage. setPlanSigner and setQuoteSigner refuse the zero address, so a key cannot be unset.
- Ruled out: The merchant signature (line 525) is checked against the merchant named in the plan, not a stored key: a merchant whose account takes real code cannot co-sign its own plans. That is a different path from this card's stored BitxPay keys.
- Ruled out: The contract holds no ETH and no priced tokens at the block, so nothing is locked; what stops is new subscriptions and by-value charges, a liveness loss.
- Ruled out: The dossier's family lists no replay for this code (scan.families.*.replays is empty), so no executed evidence is cited.
- Ruled out: The family table lists one address for this code, this one; no copy is in use elsewhere.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
