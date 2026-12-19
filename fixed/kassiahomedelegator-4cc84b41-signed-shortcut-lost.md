---
id: kassiahomedelegator-4cc84b41-signed-shortcut-lost
format: 2
title: KASSIAHOME holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; delegate still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cc84b41ececc387244512242eec226eb7948a92'
  name: KASSIAHOMEDelegator
  code: verified
  code_url: https://etherscan.io/address/0x472086adc75de97ede8070060de4c02f846adc29#code
  proxy_of: '0x472086adc75de97ede8070060de4c02f846adc29'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf7ccd6fa9ef5a9dbf7a82422bb19c82a8746cdad'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: impl
  call: '0x4cc84b41ececc387244512242eec226eb7948a92'
  fn: implementation()(address)
  is: '0x472086ADc75DE97Ede8070060de4c02f846aDC29'
  says: this delegator runs the code at 0x472086ad
  for:
  - evidence-1
  - proxy_of
  - what
- id: fwd-sig
  source: '0x4cc84b41ececc387244512242eec226eb7948a92'
  file: browser/KASSIAHOMEDelegator.sol
  lines:
  - 302
  - 314
  has: delegateAndReturn();
  says: delegateBySig is forwarded to the implementation
  for:
  - proxy_of
  - what
- id: fwd-call
  source: '0x4cc84b41ececc387244512242eec226eb7948a92'
  file: browser/KASSIAHOMEDelegator.sol
  line: 390
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: forwarded calls run the implementation's code by delegatecall
  for:
  - what
- id: recover
  source: '0x472086adc75de97ede8070060de4c02f846adc29'
  file: KASSIAHOMEGovernance.sol
  line: 80
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: checks-after
  source: '0x472086adc75de97ede8070060de4c02f846adc29'
  file: KASSIAHOMEGovernance.sol
  lines:
  - 81
  - 84
  has: return _delegate(signatory, delegatee);
  says: after the nonce and expiry checks, the recovered signer's votes are delegated; no pause guard
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0x472086adc75de97ede8070060de4c02f846adc29'
  file: KASSIAHOMEGovernance.sol
  lines:
  - 31
  - 33
  has: return _delegate(msg.sender, delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x472086adc75de97ede8070060de4c02f846adc29'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x472086adc75de97ede8070060de4c02f846adc29'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x4cc84b41ececc387244512242eec226eb7948a92'
  fn: totalSupply()(uint256)
  is: '149609375000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: gov
  call: '0x4cc84b41ececc387244512242eec226eb7948a92'
  fn: gov()(address)
  is: '0xF7cCD6fA9ef5a9dbf7A82422bB19c82A8746cDad'
  says: the gov, which may replace the implementation, is 0xf7ccd6fa
  for:
  - admin
  - upgradeable
- id: set-impl
  source: '0x4cc84b41ececc387244512242eec226eb7948a92'
  file: browser/KASSIAHOMEDelegator.sol
  lines:
  - 55
  - 63
  has: 'require(msg.sender == gov, "KASSIAHOMEDelegator::_setImplementation: Caller must be gov");'
  says: the gov can replace the implementation
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4cc84b41, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: KASSIAHOME delegator runs an ECDSA-only delegateBySig, direct delegate
    open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c350fbb33b26f7c7aeaf89abe616a16a2a0979e5f1da75f61ae7e732ff2cf8d9"
related: []
---

## What happens

The KASSIAHOME token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call; the signed path has no pause and is open at the block. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x472086adc75de97ede8070060de4c02f846adc29#code), in the code this token runs, recovers the signer with ECDSA and never asks the holder's account.
- [delegate](https://etherscan.io/address/0x472086adc75de97ede8070060de4c02f846adc29#code) moves the caller's own votes without a signature.

## Reviewer notes

### Mechanism

This address is a delegator: delegateBySig and delegate (KASSIAHOMEDelegator.sol, lines 302-321) forward the call data to implementation() by delegatecall (line 390); implementation() is 0x472086ad at the block. There, delegateBySig (KASSIAHOMEGovernance.sol, lines 44-85) builds an EIP-712 digest, recovers the signatory with ecrecover (line 80), requires it non-zero, its nonce and the expiry (lines 81-83), and moves the signatory's votes (line 84). delegate (lines 31-33) does the same for msg.sender. No branch asks a signer with code. Under EIP-8151 the recovery returns nothing for an account with real code, so only the signed path is lost. The gov (a timelock at 0xf7ccd6fa) can replace the implementation through _setImplementation (lines 55-56).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's code, and delegateBySig has no such branch (lines 44-85).
- Ruled out: another signed function: the only ecrecover in the verified sources is delegateBySig's (line 80); the token has no permit.
- Ruled out: an unused address: totalSupply() at this address is 149,609.375 tokens, so the token is in use here; the implementation behind it is not used alone.
- Ruled out: a fault that breaks with nobody migrating: the recovery is a plain ecrecover with all gas, no fixed gas amount.
- Ruled out: the last use of delegateBySig was not read (it needs logs over a wide range); the card says only that the path is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
