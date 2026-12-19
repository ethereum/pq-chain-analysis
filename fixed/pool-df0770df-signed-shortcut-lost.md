---
id: pool-df0770df-signed-shortcut-lost
format: 2
title: Stargate USDC pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0xdf0770df86a8034b3efef0a1bb3c889b8332ff56#code
  copies: 13
  family: 11a7e6bbe8681cac6a0afa602401cfbd
  upgradeable: 'no'
value:
  usd: 19540
  basis: held
activity: {}
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: symbol()(string)
  is: S*USDC
  says: this pool's LP token is S*USDC
  for:
  - what
- id: no-1271
  bytecode: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  file: contracts/LPTokenERC20.sol
  line: 81
  has: function approve(address spender, uint256 value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: recover
  source: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  file: contracts/LPTokenERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  file: contracts/LPTokenERC20.sol
  line: 131
  has: recoveredAddress == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: totalSupply()(uint256)
  is: '253939255391'
  says: the token has a supply at the block
  for:
  - what
- id: supply-before
  call: '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  fn: totalSupply()(uint256)
  at: 25000000
  is: '269828280118'
  says: the supply was different at an earlier block
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf0770df86a8034b3efef0a1bb3c889b8332ff56'
  is: '19544524678'
  says: the pool holds USDC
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (LPTokenERC20.sol:130-131), no 1271 selector, direct approve at line 81 remains; PQ-19 fits; no other card."
  claims: "b6167feed28a8c1605d48ec04124c7e83af203b0c974251bf1301a1a3437b00d"
related: []
---

## What happens

The Stargate USDC pool's LP token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool is in use: it holds USDC.

## Evidence

- [permit](https://etherscan.io/address/0xdf0770df86a8034b3efef0a1bb3c889b8332ff56#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xdf0770df86a8034b3efef0a1bb3c889b8332ff56#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/LPTokenERC20.sol, line 113) builds its digest and recovers the signer on line 130 with ecrecover; the recovered address must equal the holder (line 131) before the allowance is set. approve (line 81) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address is a Stargate USDC pool (name Pool, token S*USDC), its own deployment, with its own supply and USDC balance; the parent card is the Metis pool of the same code.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: another signed function: the only ecrecover in the source is line 130 (permit).
- Ruled out: an unused copy: totalSupply is 269828280118 at block 25000000 and 253939255391 at the pinned block, and the pool holds USDC.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
