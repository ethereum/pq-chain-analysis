---
id: lendingmarket-c8db6291-signed-shortcut-lost
format: 2
title: Lending market users whose accounts take real code lose signed authorization
status: confirmed
severity: INFORMATIONAL
justification: Only the signed route to grant a manager is lost; the user can still grant it by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8db629192a96d6840e88a8451f17655880a2e4d'
  name: LendingMarket
  code: verified
  code_url: https://etherscan.io/address/0xc8db629192a96d6840e88a8451f17655880a2e4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc21505439341748d5731480fd68f5221443167f9'
value:
  usd: 917
  basis: held
activity:
  txs_90d: 138
impact: liveness
action: Tell users whose accounts take real code to grant managers with setAuthorization, called from their own
  account.
evidence_level: source
checks:
- id: sig
  source: '0xc8db629192a96d6840e88a8451f17655880a2e4d'
  file: lib/fira-lending-market/src/lending_market/LendingMarket.sol
  lines:
  - 559
  - 565
  has: authorization.authorizer == signatory
  says: the signature is recovered with ecrecover and must come from the authorizer, then sets the authorization
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xc8db629192a96d6840e88a8451f17655880a2e4d'
  file: lib/fira-lending-market/src/lending_market/LendingMarket.sol
  lines:
  - 542
  - 545
  has: isAuthorized[msg.sender][authorized] = newIsAuthorized;
  says: setAuthorization grants the same authorization from the caller's own account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: uses
  source: '0xc8db629192a96d6840e88a8451f17655880a2e4d'
  file: lib/fira-lending-market/src/lending_market/LendingMarket.sol
  lines:
  - 573
  - 575
  has: msg.sender == onBehalf || isAuthorized[onBehalf][msg.sender]
  says: an authorized address may act on the user's positions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8db6291, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LendingMarket (verified): setAuthorizationWithSig takes only an ECDSA signature (no ERC-1271,
    all gas); setAuthorization by the user''s own call sets the same permission, so a user with real code loses
    only the signed shortcut. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter agreed (it reads the $917 as
    users'' deposits and collateral; the card leaves whose open).'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The re-run source checks back that setAuthorizationWithSig accepts only an ECDSA signature from the authorizer, while setAuthorization grants the same right from the caller, so PQ-19, migration-notice, INFORMATIONAL, liveness and the action follow the rules."
  claims: "e9f03ee15780a252131486c12b1c91f46155ad9a29657dbf0346e1e4e119bb0c"
related: []
---

## What happens

This lending market lets a user authorize another address to manage its positions by an ECDSA signature, checked against the user named in the message. A user whose account moves to real code can no longer sign it; an EIP-7702 delegation keeps working, and a direct call does the same.

## Evidence

- [setAuthorizationWithSig](https://etherscan.io/address/0xc8db629192a96d6840e88a8451f17655880a2e4d#code) accepts only an ECDSA signature by the authorizer; setAuthorization grants the same from the caller.

## Reviewer notes

### Mechanism

setAuthorizationWithSig (LendingMarket.sol, lines 551-570) recovers the signer of an EIP-712 authorization with ecrecover and requires it to equal authorization.authorizer, then sets isAuthorized[authorizer][authorized]. setAuthorization (lines 542-548) sets the same mapping for msg.sender. _isSenderAuthorized (lines 573-575) lets the account itself or an authorized address act for it in supply, withdraw, borrow and withdrawCollateral.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for authorizers with code: setAuthorizationWithSig has none (lines 551-570).
- Ruled out: a fixed gas amount for the recovery: the code calls ecrecover directly, which forwards all gas (line 559).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
