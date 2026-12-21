---
id: atoken-42c5e5a3-signed-shortcut-lost
format: 2
title: phWETH holders whose accounts take real code lose permit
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
  address: '0x42c5e5a33424ad777abb82a810bf6ac30c5daffe'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x850e6306c2777e1a66b66680c7999240e7d312bf#code
  proxy_of: '0x850e6306c2777e1a66b66680c7999240e7d312bf'
  copies: 9
  family: e730056ab3bfce94d26d52a6129f852f
value:
  usd: 154755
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
- id: supply
  call: '0x42c5e5a33424ad777abb82a810bf6ac30c5daffe'
  fn: totalSupply()(uint256)
  is: '91860137684286705267'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x42c5e5a33424ad777abb82a810bf6ac30c5daffe'
  fn: symbol()(string)
  is: phWETH
  says: the token's symbol is phWETH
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover at AToken.sol:416 with no ERC-1271 selector in the code; direct approve remains; supply is non-zero, so PQ-19 fits."
  claims: "f904d7286d5c70b3749ffb8ec82a880d56926dd713985e5c90f1ce3e06eb4bc7"
related: []
---

## What happens

The phWETH token, with a supply in use, lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x850e6306c2777e1a66b66680c7999240e7d312bf#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x850e6306c2777e1a66b66680c7999240e7d312bf#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (AToken.sol, line 387) builds its digest and recovers the signer on line 416; the recovered address must equal the holder before the allowance is set. approve (IncentivizedERC20.sol, line 130) sets the caller's own allowance. Neither isValidSignature selector is in the code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address is a proxy to the same AToken implementation as the parent card's token; its own name, symbol and supply differ.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() at this address is read at the block and is not zero.
- Ruled out: another signed function: the source recovers a signature only in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
