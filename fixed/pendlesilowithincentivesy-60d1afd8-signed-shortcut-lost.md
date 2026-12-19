---
id: pendlesilowithincentivesy-60d1afd8-signed-shortcut-lost
format: 2
title: Pendle SY-Silo-crvUSD holders lose permit when accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; a holder can still call approve directly, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  name: PendleSiloWithIncentiveSY
  project: pendle
  label: 'Pendle: SY-Silo-crvUSD Token'
  code: verified
  code_url: https://etherscan.io/address/0x60d1afd87c5ab1a13e27638f1e75277febf4908c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 332
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders with approve instead of a signed permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 50
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner before the allowance is set
  for:
  - evidence-1
  - what
- id: approve
  source: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  fn: totalSupply()(uint256)
  is: '2529046339346397879877'
  says: the token has holders at the block
  for:
  - notes
- id: not-paused
  call: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: team
  source: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: the verified source names Pendle as the team whose token code this is
  for:
  - project
- id: reward-token
  call: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  fn: defaultRewardToken()(address)
  is: '0xD533a949740bb3306d119CC777fa900bA034cd52'
  says: CRV is the SY reward token
  for:
  - whose
- id: crv-held
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  is: '1612607611851559584930'
  says: the value held is CRV rewards
  for:
  - whose
- id: rewards-to-user
  source: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseWithRewards.sol
  line: 31
  has: rewardAmounts = _doTransferOutRewards(user, user);
  says: rewards are paid out to SY holders
  for:
  - whose
- id: collateral-held
  call: '0xb27d1729489d04473631f0afaca3c3a7389ac9f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  is: '2529046339346397879878'
  says: the address holds collateral matching the SY supply
  for:
  - whose
- id: redeem-collateral
  source: '0x60d1afd87c5ab1a13e27638f1e75277febf4908c'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Silo/PendleSiloWithIncentiveSY.sol
  line: 63
  has: _transferOut(collateralToken, receiver, amountSharesToRedeem);
  says: SY redeems 1:1 into collateral for the holder
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60d1afd8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says whose funds are not established; the CRV it holds is SY holders'' accrued
    rewards and the collateral backs their SY 1:1, so value.whose should be users (the card was edited after this
    answer)'
- who: reader-36, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle''s Silo SY token: permit accepts only an ECDSA signature from the holder, beside a direct
    approve: INFORMATIONAL under PQ-19 (was LOW). Correction after the refuter: whose is users (the CRV it holds
    is reward owed to SY holders, and its collateral backs their SY 1:1), with the refuter''s checks added.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20Permit.sol:49-52) is ECDSA-only with signer == owner and no ERC-1271 branch; approve (PendleERC20.sol:129-133) stays as the direct path; node reads match"
  claims: "519355305e14fb16ddb8ebfc84f108657f5329ec50eff3a9b87032d29ffbc4b5"
related: []
---

## What happens

This Pendle token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x60d1afd87c5ab1a13e27638f1e75277febf4908c#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile, all gas forwarded) and requires signer == owner before _approve. There is no ERC-1271 branch. approve (PendleERC20.sol, lines 129-133) sets the allowance of msg.sender without a signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; approve is unaffected. At the block the token has supply (totalSupply 2,529 SY), is not paused, and its owner is 0x2ad6...f31e.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 34-53).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, forwarding all gas (ECDSA.sol line 139).
- Ruled out: other recoveries: the verified source recovers only in permit; the scanner counts one recovery in the code.
- Ruled out: a closed path: paused() is false and permit is not gated by pause; the token has supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
