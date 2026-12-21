---
id: strategy-a874c4df-signed-shortcut-lost
format: 2
title: YSUSDC6MMS holders whose accounts take real code lose permit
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
  address: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  name: Strategy
  code: verified
  code_url: https://etherscan.io/address/0xa874c4df3caa250307c0351aaa13d3d20f70c321#code
  copies: 8
  family: 5e3b9f2203e0ca7977631945e7d9f68a
value:
  usd: 230984
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 55
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 77
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  file: '@yield-protocol/utils-v2/src/token/ERC20.sol'
  line: 69
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 79
  has: signer != address(0) && signer == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  fn: totalSupply()(uint256)
  is: '229881685309'
  says: the token has a supply at the block
  for:
  - what
- id: supply-old
  call: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  fn: totalSupply()(uint256)
  at: 20000000
  is: '231477806981'
  says: the token had a supply at block 20,000,000
  for:
  - what
- id: symbol
  call: '0xa874c4df3caa250307c0351aaa13d3d20f70c321'
  fn: symbol()(string)
  is: YSUSDC6MMS
  says: the token's symbol is YSUSDC6MMS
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires signer == owner (ERC20Permit.sol:77,79); no ERC-1271 selector; direct approve (ERC20.sol:69) remains; supply nonzero."
  claims: "5d712af08154fd2f72dc3c28411614a92e43675ee44bfda88aad6343383a20b0"
related: []
---

## What happens

The YSUSDC6MMS token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has a supply, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0xa874c4df3caa250307c0351aaa13d3d20f70c321#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa874c4df3caa250307c0351aaa13d3d20f70c321#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@yield-protocol/utils-v2/src/token/ERC20Permit.sol, line 55) builds its digest and recovers the signer on line 77; the recovered address must equal the holder (line 79) before the allowance is set. approve (ERC20.sol line 69) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 recovery returns nothing for an account with real code; a delegated account still recovers. Same code size as the parent card's token, but a different product (USDC strategy).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() is nonzero at the block and at block 20,000,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
