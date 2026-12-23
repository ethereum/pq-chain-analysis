---
id: btoken-70540a31-signed-shortcut-lost
format: 2
title: bDAI holders whose accounts take real code lose permit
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
  address: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  name: BToken
  code: verified
  code_url: https://etherscan.io/address/0x70540a3178290498b0c6d843fa7ed97cae69b86c#code
  copies: 36
  family: 4a2076832f41ff9f754cb7ee738c801f
  upgradeable: 'no'
value:
  usd: 173545
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  file: BToken.sol
  line: 1460
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  file: BToken.sol
  line: 1475
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  file: BToken.sol
  line: 1476
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  file: BToken.sol
  line: 1203
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: symbol
  call: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  fn: symbol()(string)
  is: bDAI
  says: the token's symbol is bDAI
  for:
  - what
- id: supply
  call: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  fn: totalSupply()(uint256)
  is: 171356297231253036582022
  says: the supply at the pinned block
  for:
  - what
- id: supply-early
  call: '0x70540a3178290498b0c6d843fa7ed97cae69b86c'
  fn: totalSupply()(uint256)
  at: 24000000
  is: 172678938905725896614955
  says: the supply at block 24,000,000 was higher, so it moved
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (BToken.sol:1475-1476), no ERC-1271 selector; direct approve (line 1203) remains, matching PQ-19."
  claims: "597eb36939cc2ddfe7e512b731410dd5fb98fe98eb6323f3657951b195e8d27f"
related: []
---

## What happens

The bDAI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The supply moved between two blocks, so the token is in use.

## Evidence

- [permit](https://etherscan.io/address/0x70540a3178290498b0c6d843fa7ed97cae69b86c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x70540a3178290498b0c6d843fa7ed97cae69b86c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BToken.sol, line 1460) builds its digest and recovers the signer on line 1475 with ECDSA; the recovered address must equal the holder (line 1476) before the allowance is set. approve (line 1203) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() differs between block 24,000,000 and the pinned block.
- Ruled out: the parent card is another deployment (bUSDT); this one's symbol() is bDAI.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
