---
id: fxpool-c5815083-signed-shortcut-lost
format: 2
title: LP-GBPT-USDC holders whose accounts take real code lose permit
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
  address: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  name: FXPool
  code: verified
  code_url: https://etherscan.io/address/0xc58150838855a5605c9030398c6d22afd5bb09ee#code
  copies: 1
  admin: '0xa4d521ae4302ffcf3cd5b257b45b16dac726a057'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 36
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 53
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  line: 135
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 54
  has: _require((signer != address(0)) && (signer == owner), Errors.INVALID_SIGNATURE);
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  fn: totalSupply()(uint256)
  is: 14481182650150648656
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xc58150838855a5605c9030398c6d22afd5bb09ee'
  fn: symbol()(string)
  is: LP-GBPT-USDC
  says: the token's symbol is LP-GBPT-USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The checks show permit at ERC20Permit.sol:53-54 requires ecrecover to return the owner, approve (ERC20.sol:135) exists beside it, and no ERC-1271 selector is present."
  claims: "d3fdde465824a69dd1ddff0c2d11be91ddef0205aa4bd08cc3b3d2e5a1ddc4c0"
related: []
---

## What happens

The LP-GBPT-USDC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc58150838855a5605c9030398c6d22afd5bb09ee#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc58150838855a5605c9030398c6d22afd5bb09ee#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol, line 36) builds its digest and recovers the signer on line 53; the recovered address must equal the holder (line 54) before the allowance is set. approve (@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol, line 135) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 14,481,182,650,150,648,656 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
