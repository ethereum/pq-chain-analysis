---
id: dondidelegator-45ed25a2-signed-shortcut-lost
format: 2
title: Dondi holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to delegate, and only by moving to real code; a direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45ed25a237b6ab95ce69af7555cf8d7a2ffee67c'
  name: DONDIDelegator
  code: verified
  code_url: https://etherscan.io/address/0x3a6d08f8131fee10f139edb8e27df2827bdf95a8#code
  proxy_of: '0x3a6d08f8131fee10f139edb8e27df2827bdf95a8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe038fa404aabb2d1cba589b6ef84bdaf722fb762'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x45ed25a237b6ab95ce69af7555cf8d7a2ffee67c'
  slot: '0x11'
  is: '0x0000000000000000000000003a6d08f8131fee10f139edb8e27df2827bdf95a8'
  says: the proxy's implementation slot points at the DONDIDelegate implementation
  for:
  - proxy_of
  - what
- id: fwd-sig
  source: '0x45ed25a237b6ab95ce69af7555cf8d7a2ffee67c'
  file: DONDIDelegator.sol
  lines:
  - 1315
  - 1327
  has: delegateAndReturn();
  says: the proxy forwards delegateBySig to its implementation
  for:
  - proxy_of
- id: set-impl
  source: '0x45ed25a237b6ab95ce69af7555cf8d7a2ffee67c'
  file: DONDIDelegator.sol
  lines:
  - 1061
  - 1069
  has: 'require(msg.sender == gov, "DONDIDelegator::_setImplementation: Caller must be gov");'
  says: gov can replace the implementation
  for:
  - admin
  - upgradeable
- id: gov
  call: '0x45ed25a237b6ab95ce69af7555cf8d7a2ffee67c'
  fn: gov()(address)
  is: '0xe038fa404AabB2d1CbA589b6EF84Bdaf722Fb762'
  says: gov is set to a contract at the block
  for:
  - admin
  - upgradeable
- id: recover
  source: '0x3a6d08f8131fee10f139edb8e27df2827bdf95a8'
  file: DONDIDelegate.sol
  line: 422
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-delegate
  source: '0x3a6d08f8131fee10f139edb8e27df2827bdf95a8'
  file: DONDIDelegate.sol
  line: 426
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's own votes are delegated
  for:
  - evidence-1
  - what
  - whose
- id: delegate-body
  source: '0x3a6d08f8131fee10f139edb8e27df2827bdf95a8'
  file: DONDIDelegate.sol
  lines:
  - 373
  - 375
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0x45ed25a237b6ab95ce69af7555cf8d7a2ffee67c'
  fn: delegate(address)
  says: the proxy exposes delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3a6d08f8131fee10f139edb8e27df2827bdf95a8'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3a6d08f8131fee10f139edb8e27df2827bdf95a8'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-45ed25a2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the Dondi token proxy''s delegateBySig checks the signer
    with ecrecover only; direct delegate stays open, so only the signed shortcut is lost. Upgradeable only by gov,
    a Timelock run by DONDI Governor Alpha. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "792850c877ab9476d2ee206b10519bb959defb39730f3a7cc911efeb1b51fe2a"
related: []
---

## What happens

The Dondi token lets a holder delegate its votes by a signature that anyone submits, recovered with ECDSA alone. A holder whose account takes real code loses that signed way; an EIP-7702 delegation keeps working, and a direct delegate call still works.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x3a6d08f8131fee10f139edb8e27df2827bdf95a8#code) recovers the signer with ecrecover and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x3a6d08f8131fee10f139edb8e27df2827bdf95a8#code) lets the caller delegate its own votes directly, with no signature.

## Reviewer notes

### Mechanism

The address is a DONDIDelegator: it keeps its implementation in storage slot 0x11 (0x3a6d08f8 at the block) and delegate-calls it for delegateBySig and delegate (DONDIDelegator.sol, lines 1315-1334). In the implementation, delegateBySig (DONDIDelegate.sol, lines 386-427) builds an EIP-712 digest, recovers the signatory with ecrecover, checks the nonce and expiry, and calls _delegate(signatory, delegatee). delegate (lines 373-375) calls _delegate(msg.sender, delegatee), the same act without a signature. Under EIP-8151 a holder whose account has real code no longer recovers, so only the signed path is lost. gov (0xe038fa40, a timelock) can replace the implementation through _setImplementation (DONDIDelegator.sol, lines 1061-1069).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation's code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a permit: the implementation's code has no permit selector (0xd505accf); delegateBySig is the only recovery in the source.
- Ruled out: a fixed gas amount: the disassembly passes GAS to the STATICCALL to the precompile at 0x01 (offset 0x159a), so the recovery forwards all gas.
- Ruled out: the implementation used alone: this proxy holds the token's state (name Dondi, totalSupply about 8.15e25 at the block), and is the address users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
