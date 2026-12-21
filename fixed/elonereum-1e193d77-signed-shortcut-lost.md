---
id: elonereum-1e193d77-signed-shortcut-lost
format: 2
title: ELON holders whose accounts take real code lose permit and signed delegation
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
  address: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  name: Elonereum
  code: verified
  code_url: https://etherscan.io/address/0x1e193d770019e03ce7da86bf6855ae704639a76f#code
  copies: 2
  family: fd7fa812226c5519b956237d53ec6f21
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve and
  delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  file: Elonereum.sol
  line: 538
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  file: Elonereum.sol
  line: 549
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  file: Elonereum.sol
  line: 514
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: match
  source: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  file: Elonereum.sol
  line: 551
  has: 'require(signatory == owner, "ERC20::permit: unauthorized");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  file: Elonereum.sol
  line: 620
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  file: Elonereum.sol
  line: 624
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  file: Elonereum.sol
  line: 628
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  file: Elonereum.sol
  line: 607
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: supply
  call: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x1e193d770019e03ce7da86bf6855ae704639a76f'
  fn: symbol()(string)
  is: ELON
  says: the token's symbol is ELON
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (Elonereum.sol:549-551) and delegateBySig (624-628) recover only by ecrecover with no 1271 path; approve (514) and delegate (607) do the same acts by direct call."
  claims: "add02aba5f7771b67875dd40bb9c1906cc7ae741ab1114c6144767b013f3788a"
related: []
---

## What happens

The ELON token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1e193d770019e03ce7da86bf6855ae704639a76f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x1e193d770019e03ce7da86bf6855ae704639a76f#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x1e193d770019e03ce7da86bf6855ae704639a76f#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (Elonereum.sol, line 538) builds its digest and recovers the signer on line 549; the recovered address must equal the holder (line 551) before the allowance is set. approve (Elonereum.sol, line 514) sets the caller's own allowance. delegateBySig (Elonereum.sol, line 620) recovers the signer on line 624 and delegates that signer's votes on line 628. delegate (Elonereum.sol, line 607) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
