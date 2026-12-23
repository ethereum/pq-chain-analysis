---
id: strategy-eda2fec6-signed-shortcut-lost
format: 2
title: YSUSDC6MJD holders whose accounts take real code lose permit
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
  address: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  name: Strategy
  code: verified
  code_url: https://etherscan.io/address/0xeda2fec6953b90aa163c2737aef9a731b44ce17b#code
  copies: 8
  family: 5e3b9f2203e0ca7977631945e7d9f68a
value:
  usd: 51510
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 55
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 77
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  file: '@yield-protocol/utils-v2/src/token/ERC20.sol'
  line: 69
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  line: 79
  has: signer != address(0) && signer == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  fn: totalSupply()(uint256)
  is: '50952466625'
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xeda2fec6953b90aa163c2737aef9a731b44ce17b'
  fn: symbol()(string)
  is: YSUSDC6MJD
  says: the token's symbol is YSUSDC6MJD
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover (ERC20Permit.sol:77, owner match :79), no ERC-1271 anywhere in source, and a direct approve (ERC20.sol:69) remains: PQ-19 fits."
  claims: "90c18e3aad16705617d453e66516bf3ac07377f7c6c454aed0822d3b8808941a"
related: []
---

## What happens

The YSUSDC6MJD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xeda2fec6953b90aa163c2737aef9a731b44ce17b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xeda2fec6953b90aa163c2737aef9a731b44ce17b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 55) builds its digest and recovers the signer on line 77; the recovered address must equal the holder (line 79) before the allowance is set. approve (ERC20.sol, line 69) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() is 50952466625 base units here at the block and at block 25,400,000.
- Ruled out: another signed function: ecrecover appears only in permit (ERC20Permit.sol line 77).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
