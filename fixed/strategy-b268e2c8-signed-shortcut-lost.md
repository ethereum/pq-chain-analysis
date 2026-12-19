---
id: strategy-b268e2c8-signed-shortcut-lost
format: 2
title: YSETH6MJD holders whose accounts take real code lose permit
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
  address: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  name: Strategy
  code: verified
  code_url: https://etherscan.io/address/0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb#code
  copies: 24
  family: db9214a9c5311319139df1c56a5e45a6
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  fn: name()(string)
  is: Yield Strategy ETH 6M Jun Dec
  says: the deployed token is the Yield strategy token the verified source describes
  for:
  - what
- id: symbol
  call: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  fn: symbol()(string)
  is: YSETH6MJD
  says: the token's symbol is YSETH6MJD
  for:
  - what
- id: supply
  call: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  fn: totalSupply()(uint256)
  is: 171475374776978351402
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: no-1271
  bytecode: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  line: 77
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  line: 79
  has: signer != address(0) && signer == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20.sol'
  line: 70
  has: return _setAllowance(msg.sender, spender, wad);
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-now
  call: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  fn: totalSupply()(uint256)
  is: 171475374776978351402
  says: the supply at the pinned block
  for:
  - what
- id: supply-at-17m
  call: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  fn: totalSupply()(uint256)
  at: 17000000
  is: 171475374776978351402
  says: 'the supply at block 17,000,000 is the same: no mint or burn since'
  for:
  - what
- id: state-invested
  call: '0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb'
  fn: state()(uint8)
  is: 2
  says: the strategy is INVESTED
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
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:77-79 uses ecrecover == owner, no isValidSignature selector, approve direct (ERC20.sol:70); supply live, checks pass, no duplicate."
  claims: "a64c0f640b4442e424e926159ba967ce54e57645b9f4bb656e6714bb45a96cf4"
related: []
---

## What happens

YSETH6MJD lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; a 7702 delegation keeps working. It is invested, with a supply unchanged since block 17M.

## Evidence

- [permit](https://etherscan.io/address/0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb268e2c85861b74ec75fe728ae40d9a2308ad9bb#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol, line 55) builds the EIP-712 digest and recovers the signer with ecrecover on line 77; the recovered address must be non-zero and equal the owner (line 79) before the allowance is set. approve (ERC20.sol, line 69) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 ecrecover returns no address for an account with real code, so its permit is refused; a delegated account still recovers. At the block the token has a supply and the strategy is in state 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: another signed function: the only ecrecover in the source is in permit.
- Ruled out: an unused address: totalSupply() is nonzero at the block and name() matches the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
