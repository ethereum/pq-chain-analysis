---
id: itokenv2blp-2f956b2f-signed-shortcut-lost
format: 2
title: iUSDC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f956b2f801c6dad74e87e7f45c94f6283bf0f45'
  name: iTokenV2BLP
  code: verified
  code_url: https://etherscan.io/address/0x792254876bdd3eae31bd56a6dc71fa18f778bcf9#code
  proxy_of: '0x792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  copies: 28
  family: c0c5e6f581119f34c5355fbc7921c3e6
  upgradeable: 'yes'
  admin: '0x4ff0455bcfbb5886607c078e0f43efb5de34def4'
value:
  usd: 2121
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x2f956b2f801c6dad74e87e7f45c94f6283bf0f45'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  says: the EIP-1967 implementation slot names the same code as the iUNI card
  for:
  - what
- id: no-1271
  bytecode: '0x792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  file: src/TokenBase/Base.sol
  line: 549
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  file: src/TokenBase/Base.sol
  line: 578
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  file: src/library/ERC20.sol
  line: 101
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x792254876bdd3eae31bd56a6dc71fa18f778bcf9'
  file: src/TokenBase/Base.sol
  line: 580
  has: _recoveredAddress != address(0) && _recoveredAddress == _owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x2f956b2f801c6dad74e87e7f45c94f6283bf0f45'
  fn: totalSupply()(uint256)
  is: 23766160679
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x2f956b2f801c6dad74e87e7f45c94f6283bf0f45'
  fn: symbol()(string)
  is: iUSDC
  says: the token's symbol is iUSDC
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (Base.sol:578,580); direct approve exists (ERC20.sol:101); no ERC-1271 selector; token in use (supply, symbol)."
  claims: "63a8feb941f94e84415c9646b15f23904cb0cef8c4936919e5848b0ca39317e4"
related: []
---

## What happens

The iUSDC token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x792254876bdd3eae31bd56a6dc71fa18f778bcf9#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x792254876bdd3eae31bd56a6dc71fa18f778bcf9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy to the implementation 0x7922...bcf9, the same code as the iUNI token card this row copies. permit (src/TokenBase/Base.sol, line 549) builds its digest and recovers the signer on line 578; the recovered address must equal the holder (line 580) before the allowance is set. approve (src/library/ERC20.sol, line 101) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation, and permit has no such branch.
- Ruled out: this address is a different token from the parent's (iUSDC, not iUNI), with its own supply; only the code is shared.
- Ruled out: an unused copy: totalSupply() here is non-zero at the pinned block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
