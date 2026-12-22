---
id: tomatotoken-82fd56d1-signed-shortcut-lost
format: 2
title: Tomato Token holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation path is lost; the holder can still delegate by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82fd56d18c7dd07422bc138d8132837f90cacd28'
  name: TomatoToken
  code: verified
  code_url: https://etherscan.io/address/0x82fd56d18c7dd07422bc138d8132837f90cacd28#code
  copies: 2
  family: f43345ef17848d43616fcdee1a98539e
  upgradeable: 'no'
  admin: '0x35e2a1d4bd22f6b2a26adc913e313506b02bfd15'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to delegate by a direct call, not by signature.
evidence_level: source
checks:
- id: sig
  source: '0x82fd56d18c7dd07422bc138d8132837f90cacd28'
  file: contracts/TomatoToken.sol
  line: 132
  has: address signatory = ecrecover(digest, v, r, s);
  says: the delegator is the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x82fd56d18c7dd07422bc138d8132837f90cacd28'
  file: contracts/TomatoToken.sol
  line: 84
  has: return _delegate(msg.sender, delegatee);
  says: a holder delegates by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-82fd56d1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the delegator by ecrecover (TomatoToken.sol:132); delegate (line 84) is the direct twin, matching PQ-19; no pause or other signed path."
  claims: "93d5cbd62dea4dc1481acb53964d975f55195dedaefd07bcccb62fb74041650c"
related: []
---

## What happens

Tomato Token lets a holder delegate votes by an ECDSA signature that anyone can submit. A holder whose account takes real code can no longer use that path. Delegating by a direct call still works, and an EIP-7702 delegation keeps the signed path.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x82fd56d18c7dd07422bc138d8132837f90cacd28#code) takes the delegator from ecrecover.
- [delegate](https://etherscan.io/address/0x82fd56d18c7dd07422bc138d8132837f90cacd28#code) delegates for msg.sender with no signature.

## Reviewer notes

### Mechanism

delegateBySig (TomatoToken.sol lines 96-135) rebuilds the EIP-712 digest, recovers the signatory with ecrecover and delegates that account's votes. delegate (line 83) does the same for msg.sender. Under EIP-8151 ecrecover returns nothing for an account with real code, so only the direct call is left.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: delegateBySig has none (lines 96-135).
- Ruled out: funds: the signed function only moves vote delegation, never tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
