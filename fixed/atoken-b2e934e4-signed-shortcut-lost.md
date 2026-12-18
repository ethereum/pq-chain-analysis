---
id: atoken-b2e934e4-signed-shortcut-lost
format: 2
title: phWBTC holders whose accounts take real code lose permit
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
  address: '0xb2e934e42092be566c00ee78b07e242228bd757c'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x850e6306c2777e1a66b66680c7999240e7d312bf#code
  proxy_of: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  copies: 9
  family: e730056ab3bfce94d26d52a6129f852f
value:
  usd: 15787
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
  - evidence-2
- id: symbol
  call: '0xb2e934e42092be566c00ee78b07e242228bd757c'
  fn: symbol()(string)
  is: phWBTC
  says: the token's symbol is phWBTC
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover at AToken.sol:416 with no ERC-1271 selector, and a direct approve beside it (IncentivizedERC20.sol:130) fits PQ-19."
  claims: "15d222b097c273a3abb97731cdb1f7ae10c9257c5c7894302efeebe7ddf22892"
related: []
---

## What happens

The phWBTC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x850e6306c2777e1a66b66680c7999240e7d312bf#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x850e6306c2777e1a66b66680c7999240e7d312bf#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (AToken.sol, lines 387-418) builds its digest and recovers the signer on line 416; the recovered address must equal the holder before the allowance is set. approve (IncentivizedERC20.sol) sets the caller's own allowance. Neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code, and permit has no such branch.
- Ruled out: an unused copy: the supply at this address differs between blocks 25,000,000, 26,000,000 and the pinned block, so it moves.
- Ruled out: the parent card's token (phHDRN) is another deployment of the same code; this one is phWBTC with its own supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
