---
id: oasis-49f70390-signed-shortcut-lost
format: 2
title: Delegation signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation path is lost; the holder's own delegate call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49f70390f0e3c0758b281ae906bd4e388ce96985'
  name: Oasis
  code: verified
  code_url: https://etherscan.io/address/0x49f70390f0e3c0758b281ae906bd4e388ce96985#code
  copies: 2
  family: d295707633659cc237e9d50c00ecdd17
  upgradeable: 'no'
  admin: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate votes with delegate from the holder's own account before moving that account to real code.
evidence_level: source
checks:
- id: decl
  source: '0x49f70390f0e3c0758b281ae906bd4e388ce96985'
  file: Oasis.sol
  line: 26
  has: contract Oasis is
  says: the contract is named Oasis
  for:
  - name
- id: sig
  source: '0x49f70390f0e3c0758b281ae906bd4e388ce96985'
  file: ERC721Checkpointable.sol
  line: 130
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x49f70390f0e3c0758b281ae906bd4e388ce96985'
  file: ERC721Checkpointable.sol
  line: 103
  has: function delegate(address delegatee) public {
  says: a holder can delegate by calling delegate itself
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x49f70390f0e3c0758b281ae906bd4e388ce96985'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x49f70390, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: a signed delegation by ECDSA recovery with a direct call alongside; supply
    0; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer only via ecrecover (ERC721Checkpointable.sol:130) and delegate() (line 103) stays open; totalSupply() read 0, so the state is stated."
  claims: "aaffa40815b36c65e44942a39dacac6c66de04e5a7008cfdbbfab153aa68b003"
related: []
---

## What happens

The contract lets a token holder delegate votes by an ECDSA signature or by a direct call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. Total supply is 0 at the block, so no one holds a token yet.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x49f70390f0e3c0758b281ae906bd4e388ce96985#code) recovers the signer with ecrecover and has no other signature check.

## Reviewer notes

### Mechanism

sig recovers the signer of the delegation with ecrecover and delegates for it; direct is the holder's own delegate function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: supply shows total supply 0 at the block, so the path has no holder to serve yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
