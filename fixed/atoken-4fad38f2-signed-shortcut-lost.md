---
id: atoken-4fad38f2-signed-shortcut-lost
format: 2
title: phSHIB holders whose accounts take real code lose permit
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
  address: '0x4fad38f26c19b2d01d69df1d9699b32abf8c486e'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x850e6306c2777e1a66b66680c7999240e7d312bf#code
  proxy_of: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  copies: 9
  family: e730056ab3bfce94d26d52a6129f852f
value:
  usd: 3436
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  file: contracts/protocol/tokenization/AToken.sol
  line: 387
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  file: contracts/protocol/tokenization/AToken.sol
  line: 416
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  file: contracts/protocol/tokenization/IncentivizedERC20.sol
  line: 130
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x4fad38f26c19b2d01d69df1d9699b32abf8c486e'
  fn: totalSupply()(uint256)
  is: '902962732551612614275940402'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x4fad38f26c19b2d01d69df1d9699b32abf8c486e'
  fn: symbol()(string)
  is: phSHIB
  says: the token's symbol is phSHIB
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (AToken.sol:416) requires owner == ecrecover with no 1271 path, and direct approve (IncentivizedERC20.sol:130) remains; the token is live (supply nonzero)."
  claims: "3ebdd07318b634478a9e9e7cc13f881a071e280800af636ae408602f5eea51c4"
related: []
---

## What happens

The phSHIB token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x850e6306c2777e1a66b66680c7999240e7d312bf#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x850e6306c2777e1a66b66680c7999240e7d312bf#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (AToken.sol, line 387) builds its digest and requires the ECDSA-recovered signer to equal the holder (line 416) before setting the allowance. approve (IncentivizedERC20.sol, line 130) sets the caller's own allowance. Neither isValidSignature selector is in the implementation this proxy runs. Under EIP-8151 recovery returns no address for an account with real code, so permit refuses it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the implementation code.
- Ruled out: an unused copy: this proxy has a nonzero totalSupply at the block (phSHIB, Phiat interest bearing SHIB); its supply and name differ from the parent card's phHDRN.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
