---
id: btoken-c0239233-signed-shortcut-lost
format: 2
title: bUSDC holders whose accounts take real code lose permit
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
  address: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  name: BToken
  code: verified
  code_url: https://etherscan.io/address/0xc02392336420bb54ce2da8a8aa4b118f2dceeb04#code
  copies: 36
  family: 4a2076832f41ff9f754cb7ee738c801f
  upgradeable: 'no'
value:
  usd: 140779
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  file: BToken.sol
  line: 1460
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  file: BToken.sol
  line: 1475
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  file: BToken.sol
  line: 1203
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  file: BToken.sol
  line: 1476
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  fn: totalSupply()(uint256)
  is: 136141074110
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-early
  call: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  fn: totalSupply()(uint256)
  at: 25000000
  is: 140984111095
  says: 'the supply at block 25,000,000 differs, so it moved: the token is in use'
  for:
  - what
- id: symbol
  call: '0xc02392336420bb54ce2da8a8aa4b118f2dceeb04'
  fn: symbol()(string)
  is: bUSDC
  says: the token's symbol is bUSDC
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
  note: "tools/verify_card.py, another model, from --prepare: permit (BToken.sol:1475-1476) uses ECDSA.recover with require(signer == owner), no ERC-1271 anywhere in the source, and approve (line 1203) is the direct twin: PQ-19."
  claims: "522dce47f25d2dbf33aa33d2aa1c2885fe37e136c67ee051ff3c190998916f6d"
related: []
---

## What happens

The bUSDC token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved between blocks 25,000,000 and 26,438,999.

## Evidence

- [permit](https://etherscan.io/address/0xc02392336420bb54ce2da8a8aa4b118f2dceeb04#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc02392336420bb54ce2da8a8aa4b118f2dceeb04#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BToken.sol, line 1460) builds its digest and recovers the signer on line 1475; the recovered address must equal the holder (line 1476) before the allowance is set. approve (line 1203) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: Same code as the parent card (bUSDT, a different token): name, symbol and supply here are this token's own.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: the supply differs between blocks 25,000,000 and 26,438,999, so it is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
