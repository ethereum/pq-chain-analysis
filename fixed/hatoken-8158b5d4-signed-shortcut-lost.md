---
id: hatoken-8158b5d4-signed-shortcut-lost
format: 2
title: BURN token holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed permit; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8158b5d4380dae12d5f83408204f4678997d68d9'
  name: HaToken
  code: verified
  code_url: https://etherscan.io/address/0x8158b5d4380dae12d5f83408204f4678997d68d9#code
  copies: 2
  family: 9bf6b5db7e239cc2bcf1c8f3f897e4b5
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, not by signed permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x8158b5d4380dae12d5f83408204f4678997d68d9'
  fn: symbol()(string)
  is: BURN
  says: the clone is initialized as the BURN token
  for:
  - what
- id: permit-ecdsa
  source: '0x8158b5d4380dae12d5f83408204f4678997d68d9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 444
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x8158b5d4380dae12d5f83408204f4678997d68d9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 450
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-direct
  source: '0x8158b5d4380dae12d5f83408204f4678997d68d9'
  file: src/token/HaToken.sol
  lines:
  - 143
  - 148
  has: return ERC20.approve(spender, amount);
  says: the token exposes a plain approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-caller
  source: '0x8158b5d4380dae12d5f83408204f4678997d68d9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 198
  has: mstore(0x00, caller())
  says: approve sets the allowance of the caller, with no signature
  for:
  - action
  - evidence-1
  - what
- id: pool-balance
  call: '0x8158b5d4380dae12d5f83408204f4678997d68d9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '9988954602236982163064'
  says: the tokens are held by others, most in the Uniswap V4 PoolManager
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8158b5d4, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BURN, an HaToken clone: permit is ecrecover-only, approve stays open. PQ-19, INFORMATIONAL. The refuter
    agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone's permit needs ecrecover to equal the owner; approve sets the same allowance with no signature: PQ-19, INFORMATIONAL."
  claims: "9787825a2395e459b1372950661b53df65a265c238cdec320d4e81f63ba07d5d"
related: []
---

## What happens

The Burn (BURN) token lets a holder approve a spender either with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer sign a permit; approve keeps working, and so does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x8158b5d4380dae12d5f83408204f4678997d68d9#code) recovers the signer with ecrecover and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 44-byte clone that delegates every call to the HaToken implementation at 0x86fc938b5bd3f0b0d74213984767289b9b2413fa. HaToken.permit (lines 151-161) calls Solady ERC20.permit, which builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 444) and reverts with InvalidPermit unless the recovered address equals owner (line 450). There is no ERC-1271 branch. HaToken.approve (lines 143-148) calls Solady ERC20.approve, which stores the allowance of caller() (line 198) without any signature. At the block the clone is initialized (name Burn, symbol BURN, supply 10,000 tokens) and launched: its pool is the Uniswap V4 PoolManager, which holds about 9,989 of the 10,000 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery is a staticcall with gas() (line 444), so the new price breaks nothing with nobody migrating.
- Ruled out: an ERC-1271 path for owners with real code: permit has none, so such an owner loses the signed path; approve remains open to it.
- Ruled out: a signature held by another party and checked later: a permit is used once when sent, and the holder can reset any allowance by approve, so nothing is rechecked against a party that relied on it.
- Ruled out: an uninitialized or unused clone: name(), totalSupply() and pool() answer set values at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
