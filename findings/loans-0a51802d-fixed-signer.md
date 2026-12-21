---
id: loans-0a51802d-fixed-signer
format: 2
title: Dormant Zharta loans contract would stay shut if its admin took real code
status: confirmed
severity: INFORMATIONAL
justification: Loans need the admin's ECDSA signature and no function replaces the admin; only its migration breaks
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  name: Loans
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x314ba3811129ae06fc35894a3bb62157028a9fd9'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Give the replacement Loans contract an admin key other than this one, which it shares, before that key's
  account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  file: Loans.vy
  line: 378
  has: 'signer: address = ecrecover(sig_hash, _v, _r, _s)'
  says: the loan quote's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  file: Loans.vy
  lines:
  - 418
  - 419
  has: assert signer == self.admin, "invalid message signature"
  says: a loan is created only when the recovered signer equals the stored admin
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: init
  source: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  file: Loans.vy
  lines:
  - 234
  - 266
  has: self.admin = msg.sender
  says: the constructor sets the admin to the deployer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payout
  source: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  file: Loans.vy
  lines:
  - 677
  - 682
  has: ILendingPoolPeripheral(self.lendingPoolPeripheralContract).sendFunds(
  says: after the signature check the lending pool pays the loan to the borrower
  for:
  - whose
- id: team
  source: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  file: Loans.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as its author
  for:
  - project
  - what
- id: admin
  call: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  fn: admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the admin whose signature opens loans at the block
  for:
  - action
  - evidence-2
  - what
- id: admin-code
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the admin account has no code at the block, so an ECDSA key controls it
  for:
  - evidence-2
- id: deprecated
  call: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  fn: isDeprecated()(bool)
  is: false
  says: the contract is not deprecated at the block
  for:
  - notes
- id: accepting
  call: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  fn: isAcceptingLoans()(bool)
  is: true
  says: the contract accepts loans at the block
  for:
  - notes
- id: pool
  call: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  fn: lendingPoolPeripheralContract()(address)
  is: '0x1f88e85ffd826081d59f295a7335cf7de92a7c41'
  says: the lending pool that pays this contract's loans
  for:
  - notes
- id: pool-inactive
  call: '0x1f88e85ffd826081d59f295a7335cf7de92a7c41'
  data: '0x6f64234e0000000000000000000000000a51802d25620ffe869430861a7d0e2dd5e1d0ab0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  reverts_with: pool is inactive
  says: sendFunds called by this Loans contract reverts because the pool is inactive
  for:
  - notes
- id: pool-loans
  call: '0x1f88e85ffd826081d59f295a7335cf7de92a7c41'
  data: '0x99c91fc4'
  is: '0x000000000000000000000000b9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  says: the pool names another loans contract
  for:
  - evidence-3
  - what
- id: setpool
  source: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  file: Loans.vy
  lines:
  - 516
  - 530
  has: self.lendingPoolPeripheralContract = _address
  says: the owner can set a new lending pool
  for:
  - notes
- id: owner
  call: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  fn: owner()(address)
  is: '0x314ba3811129ae06fc35894a3bb62157028a9fd9'
  says: the owner that can set a new pool
  for:
  - notes
- id: owner-code
  code: '0x314ba3811129ae06fc35894a3bb62157028a9fd9'
  is: contract
  says: the owner is an account with code, not a zero or dead address
  for:
  - notes
- id: core-loans
  call: '0x5bb5f52d11aba5d08d6cf715b64142e91cac8c7b'
  fn: loansPeripheral()(address)
  is: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  says: LoansCore names another Loans contract
  for:
  - evidence-3
  - what
- id: core-refuses
  call: '0x5bb5f52d11aba5d08d6cf715b64142e91cac8c7b'
  from: '0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab'
  data: '0x26b7f59600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: msg.sender is not the loans addr
  says: LoansCore refuses addLoan from this Loans contract
  for:
  - evidence-3
  - what
- id: core-setter
  selector: '0x5bb5f52d11aba5d08d6cf715b64142e91cac8c7b'
  fn: setLoansPeripheral(address)
  says: LoansCore has a setter for its loans contract
  for:
  - notes
- id: core-owner
  call: '0x5bb5f52d11aba5d08d6cf715b64142e91cac8c7b'
  fn: owner()(address)
  is: '0x314ba3811129ae06fc35894a3bb62157028a9fd9'
  says: LoansCore's owner is the same Safe that owns Loans
  for:
  - notes
- id: b9-admin
  call: '0xb9fbd12fa931c2071c45d203dc3c557c72bb1b29'
  fn: admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the replacement Loans contract kept the same admin
  for:
  - action
- id: safe-threshold
  call: '0x314ba3811129ae06fc35894a3bb62157028a9fd9'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe with threshold 2
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a51802d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-3: LoansCore 0x5bb5f52d… refuses addLoan from this contract and names 0xb9fbd12f…
    as its loans contract (as does the pool); the card should say this address is a replaced, dormant copy that
    the owner Safe can restart only by re-pointing LoansCore (setLoansPeripheral) and setting an active pool, not
    ''accepts loans'' with only an inactive pool; title: loans through this address have already stopped at the
    block; the title should state the dormancy; action (note): the team''s replacem (the card was edited after this
    answer)'
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zharta Loans: a loan opens only on the admin''s ECDSA-signed terms; the admin is set once in the
    constructor; no ERC-1271. Borrowers lose if the admin takes real code and cannot make it vouch (unfixed: third-party).
    PQ-17, INFORMATIONAL, liveness. Refuter objected that this is a replaced, dormant copy (LoansCore and the pool
    name 0xb9fbd12f and refuse this one) and that the replacement kept the same admin; the reader agreed and corrected
    title, what, evidence-3 and action. The card check then rejected an unchecked ''re-point'' claim and an action
    this copy cannot do; both corrected.'
- who: "reader-190"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: admin set only in __init__ (Loans.vy:249) and checked at 419; borrowers send the quote (msg.sender, 418); dormant per pool-inactive, pool-loans, core-loans, core-refuses"
  claims: "9da8dfba726d25ab5b825b23c9c1257d98ba95c6b46b1c98f4956de351b3a140"
related: []
---

## What happens

Zharta's Loans contract opens an NFT-backed loan only on the admin's ECDSA-signed terms. It is a dormant copy: its core and pool name another Loans contract. Only deployment sets the admin. If its account takes real code, a restarted copy could open no loans, and borrowers cannot make it vouch.

## Evidence

- [_reserve](https://etherscan.io/address/0x0a51802d25620ffe869430861a7d0e2dd5e1d0ab#code) recovers the quote's signer with ecrecover and requires it to equal the admin.
- [The admin](https://etherscan.io/address/0x5723759d679662cf931d686f129e3296d9545190) has no code at the block; only the constructor sets it.
- The [loans core](https://etherscan.io/address/0x5bb5f52d11aba5d08d6cf715b64142e91cac8c7b) and the pool name another Loans contract and refuse this one.

## Reviewer notes

### Mechanism

reserve and reserveEth (Loans.vy lines 647-724) call _reserve, which after its guards (not deprecated, accepting loans, maturity, deadline, NFTs owned and approved, liquidity limits, sequential nonce) calls _recoverReserveSigner with msg.sender as borrower (line 418). That builds the EIP-712 hash of the loan terms and recovers it with ecrecover (line 378); _reserve then requires signer == self.admin (line 419), creates the loan and stores the collateral, and the caller pays out through the lending pool's sendFunds or sendFundsEth (lines 679-682, 719-722). self.admin is written only in __init__ (line 249, admin = deployer); no other line assigns it, and the owner's functions (proposeOwner, claimOwnership, setters, changeContractStatus, deprecate) cannot change it. Under EIP-8151 the recovery returns nothing once the admin's account has real code, so every new loan is refused until a new deployment. The borrower sends the admin's signed quote and cannot make the admin's account vouch, so the amended text does not cover it. At block 26,438,999 the lending pool peripheral 0x1f88…7c41 reverts sendFunds from this contract with 'pool is inactive' and names 0xb9fb…1b29 as its loans contract, so reserve cannot pay out today; the owner (0x314b…9fd9, an account with code) can point Loans at another pool with setLendingPoolPeripheralAddress (lines 516-530), so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the admin: _reserve has none (lines 418-419).
- Ruled out: a second way to open a loan: reserve and reserveEth both go through _reserve (lines 677, 717).
- Ruled out: a setter for admin: grep of the verified source finds self.admin assigned only at line 249; lines 419 and 830 only read it.
- Ruled out: a path closed for good: isDeprecated() is false and isAcceptingLoans() true; the pool is inactive and serves another loans contract, but the owner can set a new pool (lines 516-530).
- Ruled out: settleDefault (line 830) checks msg.sender == admin by a direct call, not a signature; EIP-8151 does not touch it.
- Ruled out: repaying a loan with pay (line 729) needs no signature, so existing borrowers can still repay and recover their NFTs.
- Ruled out: the pool also names 0xb9fb…1b29 as its loans contract (pool-loans), which looks like a newer deployment; this card is about 0x0a51…d0ab only.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
