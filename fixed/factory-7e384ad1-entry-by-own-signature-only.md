---
id: factory-7e384ad1-entry-by-own-signature-only
format: 2
title: Robonomics parties with real code can no longer enter new liabilities
status: confirmed
severity: INFORMATIONAL
justification: Only a party that moves its own account to real code is refused, and only when entering a new liability.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  name: Factory
  project: robonomics
  code: verified
  code_url: https://etherscan.io/address/0x7e384ad1fe06747594a6102ee5b377b273dc1225#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell parties that an account with real code cannot sign a demand or offer here; EIP-7702 delegations still
  work.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  line: 332
  has: return ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: demand
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  lines:
  - 1759
  - 1762
  has: require(promisee == _sender);
  says: demand recovers the promisee from its signature and requires it to equal the party named
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: offer
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  lines:
  - 1809
  - 1812
  has: require(promisor == _sender);
  says: offer recovers the promisor from its signature and requires it to equal the party named
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: onlyfactory
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  line: 1735
  has: require(msg.sender == factory);
  says: only the factory can enter a demand on a liability
  for:
  - what
- id: clone
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  line: 1991
  has: liability = ILiability(liabilityCode.proxy());
  says: createLiability deploys a new Liability clone of liabilityCode
  for:
  - what
- id: calls
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  lines:
  - 1997
  - 2005
  has: bytes4(0x413781d2), _offer
  says: createLiability calls the clone's demand and offer and requires each to succeed
  for:
  - evidence-1
  - what
- id: template
  call: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  fn: liabilityCode()(address)
  is: '0x2D6173EDBDc4260f61389b9A191DFa9A275c7853'
  says: the factory clones the Liability code at 0x2D6173ED
  for:
  - what
- id: tpl-demand
  selector: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  fn: demand(bytes,bytes,address,uint256,address,address,uint256,uint256,address,bytes)
  says: the cloned code has demand
  for:
  - notes
- id: tpl-offer
  selector: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  fn: offer(bytes,bytes,address,uint256,address,address,uint256,uint256,address,bytes)
  says: the cloned code has offer
  for:
  - notes
- id: tpl-prefix
  bytecode: '0x2d6173edbdc4260f61389b9a191dfa9a275c7853'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the cloned code hashes an Ethereum signed message, as the source's recover path does
  for:
  - notes
- id: onlylh
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  line: 1987
  has: onlyLighthouse
  says: only a registered lighthouse can call createLiability
  for:
  - notes
- id: lh
  call: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  fn: isLighthouse(address)(bool)
  args:
  - '0x04c672af1e54d6c9bd3f153d590f5681d8ecbbee'
  is: 'true'
  says: the lighthouse used in February 2026 is still registered at the block
  for:
  - evidence-2
- id: tx
  tx: '0xb33ac4bb5d363300d2adb1c6e514e3e442e7f9f07c99ffac29e7ebae9a5fad8f'
  to: '0x04c672af1e54d6c9bd3f153d590f5681d8ecbbee'
  ok: true
  says: a createLiability through that lighthouse succeeded at block 24,489,502
  for:
  - evidence-2
- id: nonce-then
  nonce: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  is: 462
  at: 24000000
  says: the factory had created 461 contracts by block 24,000,000
  for:
  - evidence-2
- id: nonce-now
  nonce: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  is: 9403
  says: the factory had created 9,402 contracts by the block
  for:
  - evidence-2
- id: team
  source: '0x7e384ad1fe06747594a6102ee5b377b273dc1225'
  file: Factory.sol
  line: 1292
  has: '@title Robonomics liability factory interface'
  says: the factory's source is the Robonomics liability factory
  for:
  - notes
- id: team-line
  source: "0x7e384ad1fe06747594a6102ee5b377b273dc1225"
  file: Factory.sol
  line: 1292
  has: "* @title Robonomics liability factory interface"
  says: the verified source titles the factory interface Robonomics
  for: [project]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-7e384ad1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Robonomics liability factory (verified), added in #441: it clones a Liability and enters
    its demand and offer, each accepted only with its party''s plain ECDSA signature, no direct or ERC-1271 path;
    only a registered lighthouse calls it, and about 8,900 liabilities were created in February 2026. A party whose
    account takes real code can no longer enter a new liability. INFORMATIONAL, PQ-21 (a migration notice: it breaks
    only if a party migrates); the row added at LOW from the clone''s row. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: demand/offer require the ecrecover signer to equal the party (Factory.sol:1759-1812, 332), are callable only by the factory, and the template and lighthouse are live at the block"
  claims: "fff466d2692ee2626df410161d76c41520b9bb17f89d95a0ee96b49ef1d4ea7f"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 1292 of Factory.sol in the verified source reads \"@title Robonomics liability factory interface\"."
  claims: "8a7ea4a9a4671838cfa39c130d8958a2921eb32896c2657897c3fad851185f98"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: entryByOwnSignatureOnly takes an ECDSA-signed demand and stores the liability; the verified source titles the interface Robonomics, which backs the project"
  claims: "dbef206ea6ccb3df1a9d7360425ebc2308eda40d7839722810ebaddec8d3d332"
related: []
---

## What happens

New Robonomics liabilities are made here: the factory clones a Liability and enters its demand and offer, each accepted only with its party's ECDSA signature. A party whose account takes real code can no longer enter; an EIP-7702 delegation keeps working.

## Evidence

- [createLiability](https://etherscan.io/address/0x7e384ad1fe06747594a6102ee5b377b273dc1225#code) calls demand and offer on the new clone, which require the recovered signer to equal the named party.
- [A liability made in February 2026](https://etherscan.io/tx/0xb33ac4bb5d363300d2adb1c6e514e3e442e7f9f07c99ffac29e7ebae9a5fad8f) through a registered lighthouse; the factory made about 8,900 contracts since block 24,000,000.

## Reviewer notes

### Mechanism

Factory.createLiability (lines 1982-2028, callable only by a lighthouse the factory created) deploys a minimal proxy of liabilityCode (0x2D6173ED…, read at the block), calls its setup, then calls demand (0x48a984e4) and offer (0x413781d2) with the bytes the lighthouse passed and requires both to succeed. demand (lines 1716-1764) accepts only the factory as caller, hashes the terms with the party's nonce, recovers the signer from an Ethereum signed message with the ECDSA library (ecrecover, line 332) and requires it to equal _sender; offer (lines 1766-1814) does the same for the promisor. The factory then pulls the promisor's lighthouse fee and the promisee's cost and validator fee with transferFrom. The template's bytecode holds both selectors and the signed-message prefix. Under EIP-8151 a party whose account has real code recovers nothing, so demand or offer reverts and no liability can be made with it as promisee or promisor. Tokens already in a liability are not held here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: demand and offer accept only the factory as caller (lines 1735, 1785) and createLiability only a registered lighthouse (line 1987); even when the party sends the transaction itself (as in the February 2026 transaction, whose sender is both parties), its signature is still recovered and required.
- Ruled out: an ERC-1271 path: the ECDSA library's recover (lines 303-334) calls ecrecover only; no code check or second scheme.
- Ruled out: a closed path: lighthouse 0x04c672af… is registered at the block, and createLighthouse is open to any caller; the factory made about 8,900 contracts between blocks 24,000,000 and 24,489,502.
- Ruled out: a fixed gas amount or a sender gas limit: the calls forward all gas, and the February 2026 transaction used 788,745 of its 1,500,000 limit; no replay is listed for this address.
- Ruled out: the result signature checked in each Liability clone's finalize (line 1833) when no validator is set: that check runs in the clones, after the party has acted, and belongs to the clones' own rows, not to entry here.
- Team: line 1292 of Factory.sol in the verified source reads "@title Robonomics liability factory interface".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
