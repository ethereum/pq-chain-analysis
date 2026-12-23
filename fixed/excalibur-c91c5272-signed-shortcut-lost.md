---
id: excalibur-c91c5272-signed-shortcut-lost
format: 2
title: EXBR holders whose accounts take real code lose permit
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
  address: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  name: Excalibur
  code: verified
  code_url: https://etherscan.io/address/0xc91c52727eb1762e937b2d861bab62dbb6fd1431#code
  copies: 2
  family: 3b7ee425f569e1cea9b95a79cfa86de1
  upgradeable: 'no'
  admin: '0xd1fa74f1038413244305b97e80e1b0624f876256'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 40
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 130
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xc91c52727eb1762e937b2d861bab62dbb6fd1431'
  fn: symbol()(string)
  is: EXBR
  says: the token's symbol is EXBR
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The checks show permit recovering the signer with ECDSA (draft-ERC20Permit.sol:57-58) next to a direct approve (ERC20.sol:130), with no ERC-1271 selector in the code. That fits PQ-19."
  claims: "19393255d71d0e8b87273339dcf2836d536bafc3c447303f911ad431d3c5f6be"
related: []
---

## What happens

The EXBR token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc91c52727eb1762e937b2d861bab62dbb6fd1431#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc91c52727eb1762e937b2d861bab62dbb6fd1431#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol, line 40) builds its digest and recovers the signer on line 57; the recovered address must equal the holder (line 58) before the allowance is set. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 130) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000,000,000,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
