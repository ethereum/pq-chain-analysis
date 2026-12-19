---
id: gpv2settlement-3328f5f2-signed-shortcut-lost
format: 2
title: CoW order owners lose ECDSA orders once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An ECDSA order fails for an owner with real code; pre-signing or ERC-1271 still places the order.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3328f5f2cecaf00a2443082b657cedeaf70bfaef'
  name: GPv2Settlement
  code: verified
  code_url: https://etherscan.io/address/0x3328f5f2cecaf00a2443082b657cedeaf70bfaef#code
  copies: 1
value:
  usd: 123
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Sign orders by pre-signing or ERC-1271 instead of ECDSA once your account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3328f5f2cecaf00a2443082b657cedeaf70bfaef'
  file: src/contracts/mixins/GPv2Signing.sol
  line: 198
  has: signer = ecrecover(message, v, r, s);
  says: ECDSA orders recover the owner with ecrecover
  for:
  - justification
  - what
- id: scheme
  source: '0x3328f5f2cecaf00a2443082b657cedeaf70bfaef'
  file: src/contracts/mixins/GPv2Signing.sol
  lines:
  - 147
  - 156
  has: signingScheme == Scheme.Eip1271
  says: the order's own scheme field picks ECDSA, ERC-1271 or pre-sign
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presign
  source: '0x3328f5f2cecaf00a2443082b657cedeaf70bfaef'
  file: src/contracts/mixins/GPv2Signing.sol
  lines:
  - 81
  - 84
  has: 'require(owner == msg.sender, "GPv2: cannot presign order");'
  says: the order owner pre-signs by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip1271
  source: '0x3328f5f2cecaf00a2443082b657cedeaf70bfaef'
  file: src/contracts/mixins/GPv2Signing.sol
  lines:
  - 293
  - 297
  has: isValidSignature(orderDigest, signature)
  says: ERC-1271 orders ask the owner contract
  for:
  - action
  - justification
  - what
- id: solver
  source: '0x3328f5f2cecaf00a2443082b657cedeaf70bfaef'
  file: src/contracts/GPv2Settlement.sol
  lines:
  - 114
  - 119
  has: onlySolver
  says: settle is callable by approved solvers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3328f5f2-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what/action: the card must state that this is a dormant first CoW deployment (no call in 90 days,
    recoveries stopped near block 13.0M in 2021) that the authenticator''s manager could restart'
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GPv2Settlement, CoW''s first settlement deployment (verified): an order owner can sign with ECDSA,
    pre-sign by direct call or sign through ERC-1271, so an owner with real code loses only the ECDSA scheme; the
    recovery gets all gas. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found. The refuter''s only objection
    (state dormancy since 2021) is not taken: no check on the card''s block backs it without a wide log read.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by verified-source checks that pass at the block: ECDSA orders use ecrecover, and the order's scheme field also offers ERC-1271 and owner-only pre-signing as direct alternatives. PQ-19, migration-notice, INFORMATIONAL and liveness match the rules, and the 7702 sentence matches the rules' EIP-8151 definition."
  claims: "fefb82f37e6d1e9f315d2c7e12cd84fa4bf8117810ab0138c2e8d9796e64626b"
related: []
---

## What happens

This CoW settlement contract trades users' orders that approved solvers submit. The owner picks how an order is signed: ECDSA, ERC-1271, or a pre-signature set by a direct call. An owner whose account takes real code loses the ECDSA scheme; an EIP-7702 delegation keeps working.

## Evidence

- [recoverOrderSigner](https://etherscan.io/address/0x3328f5f2cecaf00a2443082b657cedeaf70bfaef#code) lets the order choose ECDSA, ERC-1271 or pre-sign; [setPreSignature](https://etherscan.io/address/0x3328f5f2cecaf00a2443082b657cedeaf70bfaef#code) lets the owner approve an order by a direct call.

## Reviewer notes

### Mechanism

settle (onlySolver) calls computeTradeExecutions, which recovers each order's owner through recoverOrderSigner. The scheme is chosen per order: Eip712 and EthSign go through ecdsaRecover (ecrecover, all gas), Eip1271 calls isValidSignature on the owner, PreSign reads preSignature set by setPreSignature, where msg.sender must be the order owner. An owner with real code loses only the ECDSA schemes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call forwarding all gas (GPv2Signing line 198).
- Ruled out: a lost act: the owner can still place the order by pre-signing directly or through ERC-1271.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
