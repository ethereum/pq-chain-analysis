---
id: pool-79400a2c-signed-shortcut-lost
format: 2
title: MPL-ocUSDC1 holders whose accounts take real code lose permit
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
  address: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x79400a2c9a5e2431419cac98bf46893c86e8bdd7#code
  copies: 20
  family: 956de3faef86e1921d332291583ec9ad
  upgradeable: 'no'
value:
  usd: 324879
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  file: modules/erc20/contracts/ERC20.sol
  line: 75
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  file: modules/erc20/contracts/ERC20.sol
  line: 96
  has: address recoveredAddress = ecrecover(digest, v_, r_, s_);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  file: modules/erc20/contracts/ERC20.sol
  line: 60
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  file: modules/erc20/contracts/ERC20.sol
  line: 98
  has: require(recoveredAddress == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  fn: totalSupply()(uint256)
  is: 321729557965
  says: the supply at the pinned block
  for:
  - what
- id: supply-earlier
  call: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  fn: totalSupply()(uint256)
  at: 26000000
  is: 344288698264
  says: 'the supply at an earlier block differs: the token moves'
  for:
  - what
- id: symbol
  call: '0x79400a2c9a5e2431419cac98bf46893c86e8bdd7'
  fn: symbol()(string)
  is: MPL-ocUSDC1
  says: the token's symbol is MPL-ocUSDC1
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner (ERC20.sol:96,98), no ERC-1271 selector in code, direct approve (ERC20.sol:60) remains; PQ-19 fits."
  claims: "49a64bf9966d4c34d15165a50e6b0069eb13800fe914b121bd5e2d367e8751b4"
related: []
---

## What happens

The MPL-ocUSDC1 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: its supply changed between two blocks.

## Evidence

- [permit](https://etherscan.io/address/0x79400a2c9a5e2431419cac98bf46893c86e8bdd7#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x79400a2c9a5e2431419cac98bf46893c86e8bdd7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (modules/erc20/contracts/ERC20.sol, line 75) builds its digest and recovers the signer on line 96; the recovered address must equal the holder (line 98) before the allowance is set. approve (line 60) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: another signed function: the only ecrecover in Pool.sol and ERC20.sol is the one in permit (line 96).
- Ruled out: an unused copy: the supply is 321,729,557,965 base units at the block and 344,288,698,264 at block 26,000,000, so it moves.
- Ruled out: this address differs from the parent card's contract (name Orthogonal Credit Maple Pool USDC1, symbol MPL-ocUSDC1): a different deployment of the same code; the parent's facts are not reused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
