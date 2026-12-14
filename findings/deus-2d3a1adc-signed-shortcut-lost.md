---
id: deus-2d3a1adc-signed-shortcut-lost
format: 2
title: DEUS holders lose delegateBySig once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops, and only for a holder whose account takes real code; the direct call
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d3a1adc8c81d79251876ed686c996554fb31c1f'
  name: DEUS
  code: verified
  code_url: https://etherscan.io/address/0x2d3a1adc8c81d79251876ed686c996554fb31c1f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3dd1fbde214894432baa10e60879e143de697b88'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders to use the direct call before moving their accounts to real code; the signed path stops for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x2d3a1adc8c81d79251876ed686c996554fb31c1f'
  file: DEUS.sol
  lines:
  - 2324
  - 2329
  has: address signer = ECDSA.recover(
  says: the delegation signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x2d3a1adc8c81d79251876ed686c996554fb31c1f'
  file: DEUS.sol
  lines:
  - 2330
  - 2332
  has: _useCheckedNonce(signer, nonce);
  says: the recovered address is used as the delegator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x2d3a1adc8c81d79251876ed686c996554fb31c1f'
  file: DEUS.sol
  lines:
  - 2305
  - 2308
  has: function delegate(address delegatee) public virtual {
  says: delegate sets the same delegation from the caller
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
- who: r-2d3a1adc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the bullet is true but its `direct` check cites approve() at DEUS.sol:1611-1614,
    which would pass even if delegate() did not exist; it backs action and justification too, so the card''s ''nothing
    is locked'' rests on approve(). Cite delegate() at DEUS.sol:2305-2308 (and its 0x5c19a95c selector) instead.
    (the card was edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DEUS''s delegateBySig recovers the delegator with ECDSA and uses that address, while delegate
    sets the same delegation from the caller. PQ-19 migration notice, severity moved from the study''s LOW to INFORMATIONAL.
    Correction from the refuter: the direct-path check now cites delegate (lines 2305-2308) instead of approve,
    so the card''s ''nothing is locked'' rests on the function that does the same act.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers ECDSA.recover(hashTypedDataV4(...)) at line 2324 and delegates for that address; delegate sets it from _msgSender with no signature."
  claims: "70a1903b84386077d7a9e6da50a1d120832550acd11693d998b0983c39152332"
related: []
---

## What happens

DEUS lets a holder delegate votes with an off-chain ECDSA signature, accepted only when it recovers to the delegator. A holder whose account takes real code recovers nothing, so delegateBySig stops working; delegate, a direct call, still works.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2d3a1adc8c81d79251876ed686c996554fb31c1f#code) recovers the delegator with ECDSA and uses that address as the signer.
- [delegate](https://etherscan.io/address/0x2d3a1adc8c81d79251876ed686c996554fb31c1f#code) sets the same delegation from the caller, so a holder keeps the direct path.

## Reviewer notes

### Mechanism

DEUS.delegateBySig (DEUS.sol lines 2310-2333) checks the expiry, recovers ECDSA.recover(_hashTypedDataV4(...), v, r, s) at line 2324 and calls _useCheckedNonce(signer, nonce) then _delegate(signer, delegatee), so the recovered address is the delegator. delegate (in the same contract) sets the delegation from _msgSender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address is used directly as the delegator, with no signature check on that account.
- Ruled out: a direct path for the same act: delegate sets the same delegation from the caller.
- Ruled out: a fixed gas amount on the recovery: the call forwards all gas.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
