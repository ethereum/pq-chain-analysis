---
id: monocooler-db591ea2-signed-shortcut-lost
format: 2
title: Cooler borrowers whose accounts take real code lose signed authorizations
status: confirmed
severity: INFORMATIONAL
justification: Only the signed authorization stops for borrowers with real code; the direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb591ea2e5db886da872654d58f6cc584b68e7cc'
  name: MonoCooler
  code: verified
  code_url: https://etherscan.io/address/0xdb591ea2e5db886da872654d58f6cc584b68e7cc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4489
impact: liveness
action: Tell borrowers whose accounts take real code to call setAuthorization directly instead of signing an authorization.
evidence_level: source
checks:
- id: recover
  source: '0xdb591ea2e5db886da872654d58f6cc584b68e7cc'
  file: src/policies/cooler/MonoCooler.sol
  line: 246
  has: address signer = ECDSA.recover(
  says: setAuthorizationWithSig recovers the signer of the Authorization with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdb591ea2e5db886da872654d58f6cc584b68e7cc'
  file: src/policies/cooler/MonoCooler.sol
  line: 252
  has: if (signer != authorization.account) revert InvalidSigner(signer, authorization.account);
  says: the recovered signer must be the account named in the authorization
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xdb591ea2e5db886da872654d58f6cc584b68e7cc'
  file: src/policies/cooler/MonoCooler.sol
  lines:
  - 229
  - 232
  has: authorizations[msg.sender][authorized] = authorizationDeadline;
  says: setAuthorization sets the same authorization for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onbehalf
  source: '0xdb591ea2e5db886da872654d58f6cc584b68e7cc'
  file: src/policies/cooler/MonoCooler.sol
  line: 329
  has: _requireSenderAuthorized(msg.sender, onBehalfOf);
  says: an authorized address can withdraw a borrower's collateral on its behalf
  for:
  - what
  - whose
- id: no1271
  bytecode: '0xdb591ea2e5db886da872654d58f6cc584b68e7cc'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
- id: active
  call: '0xdb591ea2e5db886da872654d58f6cc584b68e7cc'
  fn: isActive()(bool)
  is: true
  says: the policy is active in the kernel at the block
  for:
  - notes
- id: replay
  replay: '0x96e39f0d8338d2ee85c4f585cc800c93e72db750ee4f0bfc773f9713a33c5899'
  run: eip8151
  ok: true
  says: a real signed authorization still succeeds under EIP-8151 when the signer has no real code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-db591ea2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xdb591ea2 is MonoCooler (verified): setAuthorizationWithSig (lines 246-252) recovers an ECDSA
    signer that must be the account, with no ERC-1271 path, so a borrower whose account takes real code loses that
    signed path; setAuthorization (lines 229-232) by direct call sets the same authorization. A real signed authorization
    replays fine under EIP-8151 alone. PQ-19, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: ECDSA.recover requires signer==account (MonoCooler.sol:246/252), no ERC-1271 selector in bytecode, direct setAuthorization for the same act, isActive true \u2014 PQ-19 fits"
  claims: "a2225bb11eb1ec532e749c2e26b9ed41e42688357049f230a49515bcf08c73c1"
related: []
---

## What happens

MonoCooler lets a borrower authorize another address to manage its loan, by a direct call or by an ECDSA signature. Once a borrower's account takes real code, its signature stops counting; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [setAuthorizationWithSig](https://etherscan.io/address/0xdb591ea2e5db886da872654d58f6cc584b68e7cc#code) accepts only an ECDSA signer equal to the account; setAuthorization takes a direct call.

## Reviewer notes

### Mechanism

setAuthorizationWithSig (MonoCooler.sol, lines 235-262) checks the deadline and nonce, recovers the EIP-712 Authorization with OpenZeppelin ECDSA.recover (line 246) and reverts unless the signer equals authorization.account (line 252); it then stores authorizations[account][authorized]. setAuthorization (lines 229-232) stores the same entry for msg.sender with no signature. isSenderAuthorized (line 269) lets an authorized address act for the account in withdrawCollateral, borrow and applyDelegations. The policy is active in the Olympus kernel at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for accounts with code: setAuthorizationWithSig has none, and the runtime code holds no 0x1626ba7e selector.
- Ruled out: a break with nobody migrating: tx 0x96e39f0d…5899, which reaches this contract through a helper with selector 0xb83f67ce, succeeds in both the today and the EIP-8151 replay; the recovery uses OpenZeppelin ECDSA with all gas, no fixed amount.
- Ruled out: unused address: isActive() is true at the block and the address had 4,489 transactions in the 90 days before it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
