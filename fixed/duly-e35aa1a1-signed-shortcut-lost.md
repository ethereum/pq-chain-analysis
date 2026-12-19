---
id: duly-e35aa1a1-signed-shortcut-lost
format: 2
title: DULY holders whose accounts take real code lose signed vote delegation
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
  address: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  name: Duly
  code: verified
  code_url: https://etherscan.io/address/0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92acb5b49e7b0e15db9ae687d9cdf9bd02b0dc0e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-fn
  selector: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-body
  source: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  file: contracts/Duly.sol
  line: 84
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-1
  - what
- id: bysig-recover
  source: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  file: contracts/Duly.sol
  line: 120
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  file: contracts/Duly.sol
  line: 124
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  file: contracts/Duly.sol
  line: 71
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  fn: totalSupply()(uint256)
  is: 1000000000100001000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b'
  fn: symbol()(string)
  is: DULY
  says: the token's symbol is DULY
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
reviews: []
related: []
---

## What happens

The DULY token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xe35aa1a17779d253236343ad0a6f5a5d8e71cb5b#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (contracts/Duly.sol, line 84) recovers the signer on line 120 and delegates that signer's votes on line 124. delegate (contracts/Duly.sol, line 71) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,100,001,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
