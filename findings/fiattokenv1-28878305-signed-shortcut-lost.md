---
id: fiattokenv1-28878305-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; its own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  name: FiatTokenV1
  code: verified
  code_url: https://etherscan.io/address/0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93#code
  copies: 2
  family: d084e0aff367984a56e5b0f8165bf903
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve directly, not permit, once the holder's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  file: STABLECOINMAIN/FiatTokenV1.sol
  line: 28
  has: contract FiatTokenV1 is
  says: the contract is declared FiatTokenV1
  for:
  - name
- id: permit-head
  source: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  file: STABLECOINMAIN/FiatTokenV1.sol
  line: 345
  has: function permit(
  says: the permit function header
  for:
  - what
- id: permit-rec
  source: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  file: STABLECOINMAIN/FiatTokenV1.sol
  lines:
  - 345
  - 363
  has: ECDSA.recover(hash, v, r, s)
  says: the whole permit body recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: ecrecover(hash, v, r, s)
  says: the recovery calls ecrecover
  for:
  - what
- id: permit-cmp
  source: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  file: STABLECOINMAIN/FiatTokenV1.sol
  line: 360
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  file: STABLECOINMAIN/FiatTokenV1.sol
  line: 362
  has: _approve(owner, spender, value);
  says: permit approves the spender
  for:
  - what
- id: no1271
  selector: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 selector 1626ba7e
  for:
  - justification
  - what
- id: appr-head
  source: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  file: STABLECOINMAIN/FiatTokenV1.sol
  line: 402
  has: function approve(address spender, uint256 value)
  says: the direct approve header
  for:
  - action
  - what
- id: appr-act
  source: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  file: STABLECOINMAIN/FiatTokenV1.sol
  line: 405
  has: _approve(owner, spender, value);
  says: approve approves the spender for the caller
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  fn: totalSupply()(uint256)
  is: '1000000'
  says: total supply reads 1000000
  for:
  - what
- id: paused
  call: '0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93'
  fn: paused()(bool)
  is: 'false'
  says: paused reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x28878305, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; its own approve call
    still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (FiatTokenV1.sol:345-363) recovers via ECDSA.recover/ecrecover, requires signer == owner, approves; isValidSignature selector absent; approve (l.402-405) does the same act; paused false."
  claims: "1a6464c9cad1726837a614ca02090526d30c48e569c0196ee4c8fd6cb6305d3b"
related: []
---

## What happens

The permit function recovers the signer with ECDSA, requires it to equal the owner, then approves the spender. It has no ERC-1271 branch. The holder's own approve call does the same act. Total supply reads 1000000 and paused reads false.

## Evidence

- [permit](https://etherscan.io/address/0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93#code) recovers the signer with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

permit-head, permit-rec, ecrec, permit-cmp and permit-act show the signed path; no1271 shows the selector absent; appr-head and appr-act show the direct path; supply and paused are the read state.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no1271 and permit-rec: no ERC-1271 branch in the whole permit body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
