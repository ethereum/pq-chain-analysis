---
id: pool-38ea4522-signed-shortcut-lost
format: 2
title: Tether LP token holders whose accounts take real code lose permit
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
  address: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x38ea452219524bb87e18de1c24d3bb59510bd783#code
  copies: 13
  family: 11a7e6bbe8681cac6a0afa602401cfbd
  upgradeable: 'no'
value:
  usd: 264626
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: name()(string)
  is: Tether USD-LP
  says: this token's own name
  for:
  - what
- id: no-1271
  bytecode: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  file: contracts/LPTokenERC20.sol
  line: 113
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  file: contracts/LPTokenERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  file: contracts/LPTokenERC20.sol
  line: 81
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  file: contracts/LPTokenERC20.sol
  line: 131
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "Bridge: INVALID_SIGNATURE");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: totalSupply()(uint256)
  is: '203898423459'
  says: the token has a supply at the block
  for:
  - what
- id: supply-before
  call: '0x38ea452219524bb87e18de1c24d3bb59510bd783'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '1181819341194'
  says: the supply was different at an earlier block, so it moved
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (LPTokenERC20.sol:130-131), no isValidSignature in source, approve (line 81) is the direct twin: PQ-19 fits."
  claims: "69989cc258e9e2196750ce0f9c941bcf98faf38fd4332f4d12b057dd8b4fd18d"
related: []
---

## What happens

The Tether USD-LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has a supply that moved, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0x38ea452219524bb87e18de1c24d3bb59510bd783#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x38ea452219524bb87e18de1c24d3bb59510bd783#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/LPTokenERC20.sol, line 113) builds its digest and recovers the signer on line 130; the recovered address must equal the holder (line 131) before the allowance is set. approve (line 81) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in this address's code.
- Ruled out: the parent card's address has another code hash; this address's own source shows the same permit and approve lines, and every check ran here.
- Ruled out: an unused copy: totalSupply() is nonzero at the block and differs at block 26,000,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
