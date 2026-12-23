---
id: contract-0d94e8d0-signed-shortcut-lost
format: 2
title: BV20 holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  code: decompiled
  code_url: code/0x251e6f6776d18029bff38769a86bc1a2e9a5f2f6bfaeac180df333cc5a5b40cc.sol
  copies: 6
  family: 9de253ed29de90214161bc71ddc8e7f4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  fn: symbol()(string)
  is: BV20
  says: the token's symbol is BV20
  for:
  - what
- id: supply
  call: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-fn
  selector: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 0x01 (ecrecover) by STATICCALL with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c13424fc1a6383e2cf92f2bfe5d1674bcadde20e2d0fcabed5c26889255cab37857f4f4fcdf02278b3ce455d88c9d7458911f75dba9eed0b379c308d35643ee37'
  is: 0x
  says: permit accepts a valid ECDSA signature of the holder 0x7e5f...5bdf (the key 0x...01) at the block
  for:
  - justification
  - what
- id: permit-wrong
  call: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c13424fc1a6383e2cf92f2bfe5d1674bcadde20e2d0fcabed5c26889255cab37857f4f4fcdf02278b3ce455d88c9d7458911f75dba9eed0b379c308d35643ee37'
  reverts_with: '0x4b800e46'
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not the named holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x0d94e8d037f9feb2bee01f3bb23fc095398ae742'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d94e8d0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This unverified BV20 token sends all remaining gas
    to ecrecover for permit and accepts only the holder''s ECDSA signature, with no ERC-1271 route and no owner
    or upgrade function, while approve works directly; it breaks only if a holder moves its own account to code,
    so the old LOW becomes an INFORMATIONAL migration notice. It stays a candidate: the evidence is bytecode and
    calls, and whether this copy is still used (no calls in 90 days, six addresses run this code) is left as a question.
    The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: Checks settle every claim: permit recovers via precompile 0x01, holds no 1271 selector, reverts on a wrong signer, and direct approve succeeds \u2014 the PQ-19 permit-beside-approve shape."
  claims: "948b06412418557bf3f34d38e599f747bd14d0e741d8c5e8d294c7d8697190a1"
related: []
---

## What happens

The BV20 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit accepts only a signature that recovers to the holder; a holder whose account takes real code can no longer use it, while an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0d94e8d037f9feb2bee01f3bb23fc095398ae742#code) calls the ecrecover precompile and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x0d94e8d037f9feb2bee01f3bb23fc095398ae742#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code (3,566 bytes) of an ERC-20 with EIP-2612 permit; its error selectors match OpenZeppelin 5's ERC20Permit. permit (selector 0xd505accf) builds the EIP-712 digest and makes the only STATICCALL in the code, to precompile 0x01 with all remaining gas; if the recovered address differs from the owner argument it reverts with ERC2612InvalidSigner (0x4b800e46). A call with a valid signature from the key 0x...01 for owner 0x7e5f...5bdf succeeds at the block; the same signature with owner 0x...dead reverts with ERC2612InvalidSigner naming the recovered address and the owner. approve (0x095ea7b3) sets the caller's allowance with no signature; a call from 0x...dead returns true. Under EIP-8151 the precompile returns nothing for an account with real code, so permit reverts for that holder; approve still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount to the precompile: the only STATICCALL passes GAS (all remaining gas).
- Ruled out: another signed function: the code has one STATICCALL to the precompile, reached from permit; the dispatcher lists only ERC-20, permit, nonces, DOMAIN_SEPARATOR and eip712Domain.
- Ruled out: an owner or admin: owner() reverts; the code has no proxy slot and is not upgradeable.

### Questions

- The study's use data shows no transaction calling this address in the 90 days to the block, while the old row claimed 23,721; six addresses run this code. Is this token in use, or a retired copy? Its holders and transfers need logs, which the gateway does not serve.
- The code is not verified; the reading rests on the bytecode, a decompile and calls at the block, so a second check is needed before it is confirmed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
