---
id: kassiakommercialdelegator-ba4418f8-signed-shortcut-lost
format: 2
title: CROWN holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed vote delegation stops, for holders who move to real code; a direct delegate call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba4418f862a8d37c67991d658a3c5c09bd8c7366'
  name: KASSIAKOMMERCIALDelegator
  code: verified
  code_url: https://etherscan.io/address/0xba4418f862a8d37c67991d658a3c5c09bd8c7366#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to delegate votes with a direct delegate() call instead of a
  signature.
evidence_level: source
checks:
- id: bysig
  source: '0xba4418f862a8d37c67991d658a3c5c09bd8c7366'
  file: browser/KASSIAKOMMERCIALGovernance.sol
  lines:
  - 80
  - 84
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover and delegates that signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xba4418f862a8d37c67991d658a3c5c09bd8c7366'
  file: browser/KASSIAKOMMERCIALGovernance.sol
  lines:
  - 31
  - 33
  has: return _delegate(msg.sender, delegatee);
  says: delegate() lets the holder delegate its own votes by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proxy-bysig
  selector: '0xba4418f862a8d37c67991d658a3c5c09bd8c7366'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token address exposes delegateBySig
  for:
  - what
- id: proxy-direct
  selector: '0xba4418f862a8d37c67991d658a3c5c09bd8c7366'
  fn: delegate(address)
  says: the token address exposes delegate
  for:
  - action
  - justification
  - what
- id: impl
  call: '0xba4418f862a8d37c67991d658a3c5c09bd8c7366'
  fn: implementation()(address)
  is: '0x8a7d723836f77a1a93d70f27e19c80fece420f03'
  says: the token delegates its calls to 0x8a7d7238
  for:
  - what
- id: impl-bysig
  bytecode: '0x8a7d723836f77a1a93d70f27e19c80fece420f03'
  has: 4b41535349414b4f4d4d45524349414c3a3a64656c656761746542795369673a
  says: the implementation holds delegateBySig's revert text, so this code runs there
  for:
  - notes
- id: no1271
  bytecode: '0x8a7d723836f77a1a93d70f27e19c80fece420f03'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: no1271s
  bytecode: '0x8a7d723836f77a1a93d70f27e19c80fece420f03'
  has: 0b135d3f
  absent: true
  says: nor through the shifted ERC-1271 selector
  for:
  - what
- id: nopermit
  bytecode: '0x8a7d723836f77a1a93d70f27e19c80fece420f03'
  has: d505accf
  absent: true
  says: the implementation has no permit
  for:
  - notes
- id: name
  call: '0xba4418f862a8d37c67991d658a3c5c09bd8c7366'
  fn: name()(string)
  is: Kassia Kommercial Crown
  says: the token is initialized as Kassia Kommercial Crown
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ba4418f8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kassia Kommercial Crown (CROWN) proxy running 0x8a7d7238: delegateBySig recovers with ecrecover only
    (all gas forwarded, no ERC-1271); a holder whose account takes real code loses signed delegation but can still
    call delegate directly. PQ-19, INFORMATIONAL. Kept; the refuter agreed and confirmed the implementation runs
    the cited code.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover and delegates the signatory (Governance.sol:80-84); delegate() uses msg.sender (31-33); a direct delegate eth_call succeeds at the block."
  claims: "71be10fc45fb39a02e3062a6ee9dc03ea25a841558e1874f8f3a1227c67592f1"
related: []
---

## What happens

The Kassia Kommercial Crown token lets a holder delegate its votes by an ECDSA signature that anyone can submit, or by calling delegate() itself. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working, and nothing is locked.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xba4418f862a8d37c67991d658a3c5c09bd8c7366#code) recovers the signer with ecrecover and moves that signer's votes; delegate() does the same for the caller.

## Reviewer notes

### Mechanism

The address is a Compound-style delegator: delegateBySig and delegate (KASSIAKOMMERCIALDelegator.sol lines 302-321) forward msg.data by delegatecall to the implementation read at the block, 0x8a7d7238. In the governance code (KASSIAKOMMERCIALGovernance.sol lines 44-85) delegateBySig builds an EIP-712 digest, recovers the signatory with ecrecover, checks its nonce and expiry and calls _delegate(signatory, delegatee); delegate (lines 31-33) calls _delegate(msg.sender, delegatee). The implementation's bytecode holds the delegateBySig selector and its revert text, so the code that runs is this one. The token has no permit. Signatures only move voting weight, not tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 0b135d3f is in the implementation's bytecode.
- Ruled out: a permit: the selector d505accf is absent from the implementation's bytecode.
- Ruled out: an unused address: the proxy is initialized at the block (name Kassia Kommercial Crown, totalSupply 364,975.59 CROWN, gov a contract at 0x327b6e6c).
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
