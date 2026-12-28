---
id: configurableghotoken-2d897320-signed-shortcut-lost
format: 2
title: HARD token holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder who moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d8973209fdbca011b165b93824d0557f7739244'
  name: ConfigurableGhoToken
  code: verified
  code_url: https://etherscan.io/address/0x2d8973209fdbca011b165b93824d0557f7739244#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2d8973209fdbca011b165b93824d0557f7739244'
  file: src/contracts/gho/ERC20.sol
  line: 129
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer of the EIP-2612 digest with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2d8973209fdbca011b165b93824d0557f7739244'
  file: src/contracts/gho/ERC20.sol
  line: 131
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, 'INVALID_SIGNER');
  says: the recovered address must equal the owner; there is no other way to vouch
  for:
  - evidence-1
- id: approve
  source: '0x2d8973209fdbca011b165b93824d0557f7739244'
  file: src/contracts/gho/ERC20.sol
  lines:
  - 63
  - 64
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: mint
  source: '0x2d8973209fdbca011b165b93824d0557f7739244'
  file: '@aave-dao/gho-origin/src/contracts/gho/GhoToken.sol'
  line: 43
  has: _mint(account, amount);
  says: facilitators mint tokens to the accounts that hold them
  for:
  - whose
- id: name
  call: '0x2d8973209fdbca011b165b93824d0557f7739244'
  fn: name()(string)
  is: Hard USD
  says: the token's name is Hard USD
  for:
  - what
- id: supply
  call: '0x2d8973209fdbca011b165b93824d0557f7739244'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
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
- who: r-2d897320, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HARD (ConfigurableGhoToken): permit is ecrecover-only, approve stays open. Supply 0. PQ-19, INFORMATIONAL.
    The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover to equal the owner; approve sets the same allowance; total supply is zero at the block: PQ-19, INFORMATIONAL."
  claims: "b0892f3b209d96bb8dc847e2c728b2774090c0d23ccf9a12e1328ed15fb5e4cd"
related: []
---

## What happens

The Hard USD token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x2d8973209fdbca011b165b93824d0557f7739244#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x2d8973209fdbca011b165b93824d0557f7739244#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

ConfigurableGhoToken is Aave's GhoToken with its own name and symbol. permit (ERC20.sol, lines 107-137) builds the EIP-2612 digest, recovers the signer with ecrecover (line 129) and requires it to be non-zero and equal to owner (line 131) before setting the allowance. There is no ERC-1271 branch. approve (lines 63-69) sets allowance[msg.sender][spender] with no signature, so a holder whose account has real code keeps the same right by a direct call. Tokens come only from facilitators through mint (GhoToken.sol, line 43); two facilitators are listed at the block, each with bucket level 0, and totalSupply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (line 131 compares the recovered address with owner only).
- Ruled out: a rated issue: no gas amount is fixed for the recovery (ecrecover is the Solidity builtin) and no signature another party holds is checked later; a permit is consumed when submitted.
- Ruled out: a lost right: approve (line 64) gives the same allowance by a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
