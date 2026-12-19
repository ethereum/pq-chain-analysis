---
id: gdaodelegator-22a259f8-signed-shortcut-lost
format: 2
title: Delegation signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: delegateBySig recovers with ecrecover, no ERC-1271 selector; the holder's own delegate call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22a259f8a78cf2d38dd5ff92ae9d1ae7bfff7419'
  name: GDAODelegator
  code: verified
  code_url: https://etherscan.io/address/0x22a259f8a78cf2d38dd5ff92ae9d1ae7bfff7419#code
  copies: 2
  family: 121efc4cdb29bb95d92e5e7628554ae5
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask holders whose accounts will take real code to call delegate directly instead of signing a delegation.
evidence_level: source
checks:
- id: cname
  source: '0x22a259f8a78cf2d38dd5ff92ae9d1ae7bfff7419'
  file: GDAODelegator.sol
  line: 5
  has: contract GDAODelegator is
  says: the contract declaration
  for:
  - name
- id: impl
  call: '0x22a259f8a78cf2d38dd5ff92ae9d1ae7bfff7419'
  fn: implementation()(address)
  is: '0xA8cc8230E3192dBc2513e3134043bF5605b3dB4C'
  says: the implementation address
  for:
  - notes
- id: fwd
  source: '0x22a259f8a78cf2d38dd5ff92ae9d1ae7bfff7419'
  file: GDAODelegator.sol
  lines:
  - 330
  - 342
  has: delegateAndReturn();
  says: delegateBySig forwards to the implementation
  for:
  - notes
- id: hdr
  source: '0xa8cc8230e3192dbc2513e3134043bf5605b3db4c'
  file: GDAODelegate.sol
  line: 356
  has: function delegateBySig(
  says: header of the signed function
  for:
  - evidence-1
  - justification
  - what
- id: sig
  source: '0xa8cc8230e3192dbc2513e3134043bf5605b3db4c'
  file: GDAODelegate.sol
  lines:
  - 356
  - 397
  has: ecrecover(digest, v, r, s)
  says: the whole signed function recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0xa8cc8230e3192dbc2513e3134043bf5605b3db4c'
  file: GDAODelegate.sol
  line: 396
  has: return _delegate(signatory, delegatee);
  says: it delegates the recovered address's votes
  for:
  - evidence-1
  - justification
  - what
- id: dhdr
  source: '0xa8cc8230e3192dbc2513e3134043bf5605b3db4c'
  file: GDAODelegate.sol
  line: 343
  has: function delegate(address delegatee) external {
  says: direct function header
  for:
  - action
  - justification
  - what
- id: dact
  source: '0xa8cc8230e3192dbc2513e3134043bf5605b3db4c'
  file: GDAODelegate.sol
  line: 344
  has: return _delegate(msg.sender, delegatee);
  says: direct call delegates msg.sender's votes
  for:
  - action
  - justification
  - what
- id: noerc
  bytecode: '0xa8cc8230e3192dbc2513e3134043bf5605b3db4c'
  has: 1626ba7e
  absent: true
  says: the implementation runtime code has no 1626ba7e byte sequence
  for:
  - justification
- id: supply
  call: '0x22a259f8a78cf2d38dd5ff92ae9d1ae7bfff7419'
  fn: totalSupply()(uint256)
  is: 5096107000000000000000000
  says: total supply reads 5096107000000000000000000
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
- who: r-0x22a259f8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: delegateBySig recovers with ecrecover, no ERC-1271 selector; the holder''s
    own delegate call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (GDAODelegate.sol:356-397) recovers with ecrecover and calls _delegate(signatory, delegatee) at 396; delegate() at 343-344 does the same with msg.sender; no 1626ba7e in the runtime."
  claims: "e9fb8982318c94cb95b290badad28f79cc67937b992feed6198771b9ad4edea3"
related: []
---

## What happens

delegateBySig recovers the signer with ecrecover and delegates that signer's votes. The holder's own delegate call does the same act. Total supply reads 5096107000000000000000000.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x22a259f8a78cf2d38dd5ff92ae9d1ae7bfff7419#code) recovers the signer with ecrecover and passes it to _delegate.

## Reviewer notes

### Mechanism

hdr and sig: delegateBySig recovers the signer with ecrecover. act: it calls _delegate with the recovered address. noerc: the implementation code has no 1626ba7e sequence. dhdr, dact: delegate calls _delegate with msg.sender. fwd, impl: the address forwards delegateBySig to the implementation it reads.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: noerc shows no 1626ba7e sequence in the implementation code and sig covers the whole delegateBySig body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
