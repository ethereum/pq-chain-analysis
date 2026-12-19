---
id: cellarinitializablev2-1-97e6e0a4-signed-shortcut-lost
format: 2
title: YieldUSD token holders whose accounts take real code lose permit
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
  address: '0x97e6e0a40a3d02f12d1cec30ebfbae04e37c119e'
  name: CellarInitializableV2_1
  code: verified
  code_url: https://etherscan.io/address/0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6#code
  proxy_of: '0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6'
  copies: 8
  family: a588dfa7bf2f99229fc5733a3104301b
  admin: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6'
  file: src/base/ERC20.sol
  line: 68
  has: function approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: recover
  source: '0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6'
  file: src/base/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6'
  file: src/base/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x97e6e0a40a3d02f12d1cec30ebfbae04e37c119e'
  fn: totalSupply()(uint256)
  is: '377134665626032470447647'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: name
  call: '0x97e6e0a40a3d02f12d1cec30ebfbae04e37c119e'
  fn: name()(string)
  is: Real Yield USD
  says: the token's name is Real Yield USD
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (ERC20.sol:130) and requires owner match (:154), no isValidSignature in the source; direct approve (:68) remains, which fits PQ-19."
  claims: "9ba52179f5b20a539d14b58c3068f6c205fdd6d0ed9342c6dd6a53525972cfb6"
related: []
---

## What happens

The Real Yield token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x99ba1ef93a5ef0596bb14b45e9d313ed5969bfe6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of 0x99ba1ef9..., a different implementation from the parent card's. permit (src/base/ERC20.sol line 116) recovers the signer on line 130; the recovered address must equal the holder (line 154) before the allowance is set. approve (line 68) sets the caller's own allowance. Neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in the implementation code.
- Ruled out: an unused copy: totalSupply() is nonzero at this address.
- Ruled out: another signed function: ERC20 permit is the only ecrecover in ERC20.sol.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
