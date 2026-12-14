---
id: eusddelegator-b220d53f-signed-shortcut-lost
format: 2
title: EUSD holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8'
  name: EUSDDelegator
  code: verified
  code_url: https://etherscan.io/address/0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: impl
  call: '0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8'
  fn: implementation()(address)
  is: '0x08C9771c44CFb8d02805E0C51013a71a20cD5a3D'
  says: this proxy runs the EUSDDelegate code at 0x08c9771c
  for:
  - what
- id: bysig-fn
  selector: '0x08c9771c44cfb8d02805e0c51013a71a20cd5a3d'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x08c9771c44cfb8d02805e0c51013a71a20cd5a3d'
  fn: delegate(address)
  says: the implementation's code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x08c9771c44cfb8d02805e0c51013a71a20cd5a3d'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x08c9771c44cfb8d02805e0c51013a71a20cd5a3d'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-body
  source: '0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8'
  file: EUSDDelegator.sol
  line: 377
  has: function delegateBySig(
  says: delegateBySig of the EUSD token logic is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8'
  file: EUSDDelegator.sol
  line: 413
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: acts
  source: '0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8'
  file: EUSDDelegator.sol
  line: 417
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - justification
  - what
- id: delegate-body
  source: '0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8'
  file: EUSDDelegator.sol
  line: 364
  has: function delegate(address delegatee) external {
  says: delegate is a direct call that delegates the caller's votes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balances
  source: '0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8'
  file: EUSDDelegator.sol
  line: 660
  has: _eusdBalances[msg.sender] = _eusdBalances[msg.sender].sub(eusdValue);
  says: balances are the holders' own and move by their call
  for:
  - whose
- id: supply
  call: '0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8'
  fn: totalSupply()(uint256)
  is: '86245777056023629580522641061158'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b220d53f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: the proxy in use runs an ECDSA-only permit or delegateBySig with
    no ERC-1271 path; direct approve or delegate open. The refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "af08fde3bf6a9aa5e15d2c0012cdb3b30dff0dc949ce577a2d57fcdf690f9573"
related: []
---

## What happens

The EUSD token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call; nothing pauses the signed path, so it is open. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xb220d53f7d0f52897bcf25e47c4c3dc0bac344f8#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

This address is the EUSD token's storage proxy (EUSDDelegator). delegateBySig and delegate (lines 1282-1300) forward the call by delegatecall (line 1370) to implementation(), which reads 0x08c9771c44cfb8d02805e0c51013a71a20cd5a3d at the block. That implementation runs EUSDDelegate, whose source is in the same verified file: delegateBySig (line 377) builds the EIP-712 digest, recovers the signer with ecrecover (line 413), checks the nonce and expiry, and delegates the signer's votes (line 417). delegate (line 364) delegates msg.sender's votes with no signature. Neither ERC-1271 selector is in the implementation's code or the proxy's. Under EIP-8151 the recovery returns nothing for an account with real code, so that holder's signed delegation fails; the direct call still works. Only votes move; no tokens leave a holder by either path. gov (an EOA with nonce 238 at the block) can swap the implementation through _setImplementation (lines 1035-1036).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code or this address's code, and delegateBySig has no such branch (lines 377-418).
- Ruled out: an unused address: totalSupply() at this address is non-zero at the block and implementation() is set.
- Ruled out: another signed function: no function in the source recovers a signature except delegateBySig; there is no permit.
- Ruled out: a failure with nobody migrating: ecrecover is called through Solidity with all remaining gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
