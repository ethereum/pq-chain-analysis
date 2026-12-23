---
id: pearltoken-e3451fd6-signed-shortcut-lost
format: 2
title: PEARL holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops for holders with real code; delegating by a direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3451fd6c9f259fdb065834c719f40b64dca09f0'
  name: PearlToken
  code: verified
  code_url: https://etherscan.io/address/0xe3451fd6c9f259fdb065834c719f40b64dca09f0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c176a92d959e18a632b244c338113faf0ee0933'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Delegate votes by calling delegate from the account itself once it has real code; signed delegateBySig stops
  working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe3451fd6c9f259fdb065834c719f40b64dca09f0'
  file: PearlToken.sol
  lines:
  - 1495
  - 1499
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xe3451fd6c9f259fdb065834c719f40b64dca09f0'
  file: PearlToken.sol
  lines:
  - 1446
  - 1448
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xe3451fd6c9f259fdb065834c719f40b64dca09f0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - justification
  - what
- id: no1271s
  bytecode: '0xe3451fd6c9f259fdb065834c719f40b64dca09f0'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3451fd6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PEARL token: delegateBySig takes the voter from ecrecover with no ERC-1271 path, so a holder whose
    account takes real code loses signed delegation but can still call delegate directly. PQ-19, INFORMATIONAL.
    The refuter agreed; after the pre-filing check, a false clause in the Reviewer notes saying the contract holds
    nothing was removed (it holds its own unpriced PEARL); the card was corrected after its refuter answered.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig takes the signatory from ecrecover with no ERC-1271 path (PearlToken.sol:1495, both selectors absent); delegate (1446-1448) keeps the direct act for the caller"
  claims: "9c8763fee6023cd13cb41b30a44e7429a2ce67bf01ef1f096a51641612553f68"
related: []
---

## What happens

The PEARL token lets a holder delegate its votes by a direct call or by an ECDSA signature that anyone can submit. A holder whose account moves to real code loses the signed path and keeps the direct call; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xe3451fd6c9f259fdb065834c719f40b64dca09f0#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (PearlToken.sol, lines 1459-1500) builds an EIP-712 digest of (delegatee, nonce, expiry), recovers the signatory with ecrecover (line 1495), requires it to be non-zero, consumes its nonce, checks the expiry and calls _delegate(signatory, delegatee). delegate (lines 1446-1448) calls _delegate(msg.sender, delegatee), the same act without a signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so the signatory check fails and only delegateBySig is lost for that holder. Nothing is locked: the votes move tokens nowhere.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has neither 1626ba7e nor its shifted form 0b135d3f, and the source has no isValidSignature call.
- Ruled out: a breakage with nobody migrating: ecrecover is a plain Solidity call that forwards all gas, so no fixed gas amount; the dossier lists no replays.
- Ruled out: an unused address: the dossier records 33 transactions calling it in the 90 days to the block; it is not a proxy and has no copies.
- Ruled out: a rated signature-rechecked issue: a signed delegation is acted on at once when submitted; nobody holds it to check later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
