---
id: contract-e5eb32f6-signed-shortcut-lost
format: 2
title: MILADYSTR holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  code: bytecode
  code_url: https://etherscan.io/address/0xe5eb32f6675d080228928fc0011b77dd167bc80d#code
  copies: 4
  family: 83ae74a54c49b69f7224de1f466e2316
  upgradeable: 'no'
value:
  usd: 103
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  fn: name()(string)
  is: Milady Strategy
  says: the token's name
  for:
  - what
- id: symbol
  call: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  fn: symbol()(string)
  is: MILADYSTR
  says: the token's symbol
  for:
  - what
- id: supply
  call: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  has: 60208060808960015afa
  says: a staticcall to precompile 1 (ecrecover) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-permit
  bytecode: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  has: 63ddafbaef
  says: the InvalidPermit revert used when the recovered signer is not the owner
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe5eb32f6675d080228928fc0011b77dd167bc80d'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5eb32f6-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code; read from the bytecode and a decompilation. permit (selector d505accf) checks
    the deadline, builds the EIP-712 digest and calls precompile 1 with all remaining gas (staticcall(gas(), 1,
    ...)); when the recovered address is not the owner it reverts with InvalidPermit (0xddafbaef), else it sets
    the allowance and bumps the nonce. approve (095ea7b3) sets msg.sender''s allowance directly. Nothing calls an
    isValidSignature selector. Under EIP-8151 a holder with real code recovers no address and its permits revert;
    a delegated account still recovers. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode evidence, as the
    author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run bytecode checks show permit recovers the signer through precompile 1 with all gas and no ERC-1271 path, beside a direct approve; this is the PQ-19 shape, rated INFORMATIONAL migration-notice with liveness impact, as the rules require."
  claims: "45dd600ed324878b0dee3a14d67a4df3f340445de0889baa41b769a0d200aaf2"
related: []
---

## What happens

The Milady Strategy token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe5eb32f6675d080228928fc0011b77dd167bc80d#code) recovers the signer with the ECDSA precompile and reverts when it is not the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe5eb32f6675d080228928fc0011b77dd167bc80d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompilation. permit (selector d505accf) checks the deadline, builds the EIP-712 digest and calls precompile 1 with all remaining gas (staticcall(gas(), 1, ...)); when the recovered address is not the owner it reverts with InvalidPermit (0xddafbaef), else it sets the allowance and bumps the nonce. approve (095ea7b3) sets msg.sender's allowance directly. Nothing calls an isValidSignature selector. Under EIP-8151 a holder with real code recovers no address and its permits revert; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call to precompile 1 passes gas() (bytecode 60015afa).
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: another signed function: the decompilation shows one recovery, in permit; the scanner counts one.
- Ruled out: an unused address: totalSupply() here is 1e27 base units.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
