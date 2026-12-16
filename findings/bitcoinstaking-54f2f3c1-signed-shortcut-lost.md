---
id: bitcoinstaking-54f2f3c1-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder who moves to real code; approve by a direct call still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  name: BitcoinStaking
  code: verified
  code_url: https://etherscan.io/address/0x54f2f3c1a8d68466606dc20894b2e6913a34af59#code
  copies: 2
  family: 2aeea258776766b94fe55064b49bd0cf
  upgradeable: 'no'
  admin: '0xc701e3d2dccf4115d87a92f2a6e0eeef2f0d0f25'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: symbol
  call: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  fn: symbol()(string)
  is: xWBTC
  says: the vault's share token symbol is xWBTC
  for:
  - what
- id: supply
  call: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block
  for:
  - what
- id: permit-fn
  selector: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  file: lib/ERC4626-revenue-distribution-token/src/ERC20.sol
  line: 303
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  file: lib/ERC4626-revenue-distribution-token/src/ERC20.sol
  line: 318
  has: if gt(timestamp(), deadline) {
  says: permit's only guard before the recovery is its deadline
  for:
  - notes
- id: recover
  source: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  file: lib/ERC4626-revenue-distribution-token/src/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  file: lib/ERC4626-revenue-distribution-token/src/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  file: lib/ERC4626-revenue-distribution-token/src/ERC20.sol
  lines:
  - 172
  - 179
  has: mstore(0x00, caller())
  says: approve stores the allowance of the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  fn: owner()(address)
  is: '0xc701e3d2dccf4115d87a92f2a6e0eeef2f0d0f25'
  says: the vault's owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xc701e3d2dccf4115d87a92f2a6e0eeef2f0d0f25'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xc701e3d2dccf4115d87a92f2a6e0eeef2f0d0f25'
  is: 255
  says: the owner has sent 255 transactions
  for:
  - notes
- id: no-1271
  bytecode: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x54f2f3c1a8d68466606dc20894b2e6913a34af59'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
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
- who: r-54f2f3c1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: xWBTC vault share permit ECDSA-only (ERC20.sol 351, 357), approve open; supply
    0, deposits open. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bitcoinstaking-54f2f3c1-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "5465175a44077f86711daf56b80231de16286b893e768b12f6b2a134c11e12bf"
related: []
---

## What happens

This staking vault issues xWBTC shares whose permit sets an allowance from the holder's ECDSA signature. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open. No shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x54f2f3c1a8d68466606dc20894b2e6913a34af59#code) calls the ecrecover precompile and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x54f2f3c1a8d68466606dc20894b2e6913a34af59#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20.sol, lines 303-371) reverts with PermitExpired when the block time is past the deadline (line 318), reads the holder's nonce, builds the EIP-712 digest and calls the ecrecover precompile with all the gas (line 351); it reverts with InvalidPermit unless the returned address equals the holder (line 357), then bumps the nonce and stores the allowance. No pause, role or other guard sits on the path. approve (line 172) stores the allowance of the caller itself. redeem and withdraw spend that allowance when a third party acts for the holder; the holder can always redeem its own shares by a direct call. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts; approve still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a rated issue: the precompile gets all the gas (line 351), so no fixed gas amount breaks under the new price; nothing here rechecks a signature another party already acted on.
- Ruled out: depositWithPermit and mintWithPermit call permit on the vault's asset token 0x476908d9f75687684ce3dbf6990e722129cdbcc6, whose own recovery belongs to that token's row; deposit and mint after a direct approve on the asset do the same without a signature.
- Ruled out: the address not in use: it is a standalone contract (no proxy), its owner 0xc701e3d2dccf4115d87a92f2a6e0eeef2f0d0f25 is an account with no code and nonce 255 at the block, and deposits are open, so it can take shares again although its supply is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
