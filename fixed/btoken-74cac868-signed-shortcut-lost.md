---
id: btoken-74cac868-signed-shortcut-lost
format: 2
title: bWETH holders whose accounts take real code lose permit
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
  address: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  name: BToken
  code: verified
  code_url: https://etherscan.io/address/0x74cac868f2254f1a6b7ca951f0d86eac4a65c132#code
  copies: 36
  family: 4a2076832f41ff9f754cb7ee738c801f
  upgradeable: 'no'
value:
  usd: 64881
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  file: BToken.sol
  line: 1460
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  file: BToken.sol
  line: 1475
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  file: BToken.sol
  line: 1476
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  file: BToken.sol
  line: 1203
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply-early
  call: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  fn: totalSupply()(uint256)
  at: 25800000
  is: 37319890100619294416
  says: the supply at block 25,800,000
  for:
  - what
- id: supply-mid
  call: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  fn: totalSupply()(uint256)
  at: 26200000
  is: 37049785919382881096
  says: the supply at block 26,200,000 is lower
  for:
  - what
- id: supply
  call: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  fn: totalSupply()(uint256)
  is: 36417549372246515552
  says: the supply at the pinned block is lower again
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
  note: "tools/verify_card.py, another model, from --prepare: permit (BToken.sol:1475-1476) is ECDSA-only with signer==owner, no ERC-1271 selector in code, and direct approve (line 1203) remains: fits PQ-19."
  claims: "504cbc6d84f22e97bb2460bc0f4062128494db62e33a35101113d1a6c277392a"
related: []
---

## What happens

The bWETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved since mid-2026, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0x74cac868f2254f1a6b7ca951f0d86eac4a65c132#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x74cac868f2254f1a6b7ca951f0d86eac4a65c132#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BToken.sol, line 1460) builds its digest and recovers the signer with ECDSA.recover on line 1475; the recovered address must equal the holder (line 1476) before the allowance is set. approve (line 1203) sets the caller's own allowance. Neither isValidSignature selector is in the code, so no ERC-1271 path exists. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code (checks no-1271, no-1271-legacy) and permit has none (lines 1460-1480).
- Ruled out: an unused copy: totalSupply() differs at three blocks, so it moved.
- Ruled out: the parent card is for bUSDT at another address; this one is bWETH, its code hash differs, and every check is read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
