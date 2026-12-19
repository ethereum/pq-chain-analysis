---
id: shumaifinance-137268f8-signed-shortcut-lost
format: 2
title: SFI holders whose accounts take real code lose signed vote delegation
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
  address: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  name: ShumaiFinance
  code: verified
  code_url: https://etherscan.io/address/0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7#code
  copies: 2
  family: c834788422276be1c78a7d75c2e38afd
  upgradeable: 'no'
  admin: '0x21cf1a07ff3205b3c638421fac449f69409e1c11'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-fn
  selector: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-body
  source: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  file: browser/ShumaiFinance.sol
  line: 414
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-1
  - what
- id: bysig-recover
  source: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  file: browser/ShumaiFinance.sol
  line: 450
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  file: browser/ShumaiFinance.sol
  line: 454
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  file: browser/ShumaiFinance.sol
  line: 401
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  fn: totalSupply()(uint256)
  is: 88000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7'
  fn: symbol()(string)
  is: SFI
  says: the token's symbol is SFI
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: delegateBySig recovers the signer with ecrecover only (ShumaiFinance.sol:450, 454), no 1271 selector exists, and delegate (line 401) does the same act directly for msg.sender."
  claims: "47a2df818091f4d239b0ea4e542dcd7c899b51c1ba458c7ae79dccf96c63941a"
related: []
---

## What happens

The SFI token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0x137268f88cf6d1f7cf6ea9c750da4a16b5aa97f7#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (browser/ShumaiFinance.sol, line 414) recovers the signer on line 450 and delegates that signer's votes on line 454. delegate (browser/ShumaiFinance.sol, line 401) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 88,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
