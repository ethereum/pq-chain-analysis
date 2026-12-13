---
id: collateral-2a384bae-signed-shortcut-lost
format: 2
title: Collateral vault permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still call approve or withdraw directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a384bae82f72e225a55b025e60f2a797530d7eb'
  name: Collateral
  code: verified
  code_url: https://etherscan.io/address/0x2a384bae82f72e225a55b025e60f2a797530d7eb#code
  copies: 8
  family: edb9ca37a3b096fe85d44e6c4b7b456c
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve spenders with approve, not permit.
evidence_level: source
checks:
- id: permit
  source: '0x2a384bae82f72e225a55b025e60f2a797530d7eb'
  file: src/Collateral.sol
  lines:
  - 351
  - 352
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "Collateral: INVALID_SIGNATURE");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2a384bae82f72e225a55b025e60f2a797530d7eb'
  file: src/Collateral.sol
  lines:
  - 336
  - 338
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-withdraw
  source: '0x2a384bae82f72e225a55b025e60f2a797530d7eb'
  file: src/Collateral.sol
  lines:
  - 242
  - 246
  has: if (msg.sender != owner) {
  says: withdraw spends the allowance only when the caller is not the owner; the owner withdraws directly
  for:
  - justification
  - what
- id: deposit
  source: '0x2a384bae82f72e225a55b025e60f2a797530d7eb'
  file: src/Collateral.sol
  lines:
  - 181
  - 183
  has: balanceOf[recipient] += shares;
  says: deposits are credited as shares to the depositors
  for:
  - what
  - whose
- id: asset
  call: '0x2a384bae82f72e225a55b025e60f2a797530d7eb'
  fn: asset()(address)
  is: '0xba100000625a3754423978a60c9317c58a424e3D'
  says: the vault's asset is the BAL token
  for:
  - what
- id: listed
  call: '0x164dd1f4174020642967bea521e56fc776742b49'
  fn: collateralList(uint256)(address)
  args:
  - 3
  is: '0x2a384bAE82f72E225A55b025e60F2A797530d7eb'
  says: the core contract lists this vault as a collateral
  for:
  - what
- id: supply
  call: '0x2a384bae82f72e225a55b025e60f2a797530d7eb'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: accrued
  call: '0x2a384bae82f72e225a55b025e60f2a797530d7eb'
  fn: lastAccrued()(uint256)
  is: '0'
  says: 'no deposit was ever made: any deposit sets lastAccrued'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a384bae, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Grace Collateral vault: permit checks the holder''s ECDSA signature, no ERC-1271 path; approve
    and direct withdraw need no signature. INFORMATIONAL PQ-19 notice, not LOW; nobody has deposited yet but the
    core contract lists it as collateral, so deposits are open. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Collateral.sol:351-352) requires recover == owner, approve (336-338) sets it directly, owner withdraws without allowance (242); lastAccrued 0 shows no deposit"
  claims: "fa2b2ce3fd848a77a4abdbca2ef56af738e43c0cd75228d3179c0d6bbb54c612"
related: []
---

## What happens

This vault takes BAL deposits for a core contract that lists it as collateral. A holder lets a spender withdraw by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses the permit; approve still works, as does an EIP-7702 delegation. Nobody has deposited yet.

## Evidence

- [permit](https://etherscan.io/address/0x2a384bae82f72e225a55b025e60f2a797530d7eb#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

permit (Collateral.sol, lines 342-355) builds an EIP-712 digest, recovers it with OpenZeppelin ECDSA.recover and requires the result to be nonzero and equal to owner, then sets allowance[owner][spender]. approve (lines 336-340) sets allowance[msg.sender][spender] with no signature. withdraw, withdrawETH, redeem and redeemETH spend that allowance when the caller is not the owner, and an owner calls them directly with no allowance (line 242). There is no ERC-1271 path. Shares have no transfer function, so the allowance only lets a spender withdraw or redeem for the owner. The code has no proxy slot and no upgrade function; asset and core are immutables. At block 26,438,999 the core 0x164d…2b49 lists this address at collateralList(3), totalSupply and lastAccrued are 0 (no deposit was ever made: any deposit sets lastAccrued), and the vault holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 351-352).
- Ruled out: a rated issue: OpenZeppelin ECDSA.recover forwards all gas to the precompile; no gas constant, and no signature that another party holds is rechecked later.
- Ruled out: the address not in use: it is not a proxy implementation; the core lists it as collateral at index 3, so deposits are open even though none has been made.
- Ruled out: seven other addresses run the same code (family edb9ca37); they are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
