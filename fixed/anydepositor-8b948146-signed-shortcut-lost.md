---
id: anydepositor-8b948146-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses only permit; a direct approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  name: AnyDepositor
  code: verified
  code_url: https://etherscan.io/address/0x8b9481468b7ea2abe4ac6db15567e00a215a2603#code
  copies: 3
  family: 84e5a080347539ca118dd59a34d38437
  admin: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts will take real code to approve spenders with approve instead of permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  file: src/strategies/BaseStrategy.sol
  line: 318
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  file: src/strategies/BaseStrategy.sol
  lines:
  - 342
  - 346
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: the recovered address must equal the owner named in the call, then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  file: src/strategies/BaseStrategy.sol
  lines:
  - 304
  - 313
  has: if (deadline < block.timestamp) revert PermitDeadlineExpired(deadline);
  says: permit is a public function whose guard before the recovery is the deadline
  for:
  - what
- id: approve-direct
  source: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - what
- id: maxdeposit
  source: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  file: src/strategies/BaseStrategy.sol
  line: 200
  has: 'return paused() ? 0 : type(uint256).max;'
  says: deposits are open unless the vault is paused
  for:
  - what
- id: pause-owner
  source: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  file: src/strategies/BaseStrategy.sol
  line: 283
  has: function pause() external virtual onlyOwner {
  says: only the owner can pause deposits
  for:
  - notes
- id: supply
  call: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares exist at the block
  for:
  - what
- id: owner
  call: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  fn: owner()(address)
  is: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
  says: the owner is set
  for:
  - notes
- id: owner-nonce
  nonce: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
  min: 758
  says: the owner account has sent at least 758 transactions
  for:
  - notes
- id: no-1271
  bytecode: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: permit-sel
  selector: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - notes
- id: no-proxy
  storage: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - notes
- id: no-upgrade2
  selector: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall
  for:
  - notes
- id: asset
  call: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  fn: asset()(address)
  is: '0x8236a87084f8b84306f72007f36f2618a5634494'
  says: the vault's asset token
  for:
  - notes
- id: yield
  call: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  fn: yieldToken()(address)
  is: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  says: the vault's yield token
  for:
  - notes
- id: bal-asset
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  is: 1
  says: the vault holds 1 unit of its asset token
  for:
  - notes
- id: bal-yield
  call: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  is: 5200
  says: the vault holds 5,200 units of its yield token
  for:
  - notes
- id: last-call
  tx: '0x4ee9ae30c1c80ab9bad02553f210a740f9549a9b9ca180cb247a1549dcf676ae'
  to: '0x8b9481468b7ea2abe4ac6db15567e00a215a2603'
  ok: true
  says: a call to the vault (the owner's pullFunds) succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8b948146, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AnyDepositor vault (LBTC/eBTC): the share permit accepts only ECDSA, no ERC-1271; a holder whose
    account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live (deposits open, no shares
    yet; the pause does not gate permit). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (BaseStrategy.sol:304-346) is gated only by its deadline and requires ecrecover == owner with no 1271 path; approve (ERC20Upgradeable:155) remains; not paused, live at block"
  claims: "c62f23a9152ed19d9cef39fbf4ede4a2fc2a304ffc936ec489ae8c2fffcb1da7"
related: []
---

## What happens

This vault lets a share holder approve a spender by an ECDSA-signed permit or by calling approve. At the block permit is live and deposits are open, but no shares exist. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8b9481468b7ea2abe4ac6db15567e00a215a2603#code) recovers the signer with ECDSA and requires it to equal the owner; it has no ERC-1271 path.

## Reviewer notes

### Mechanism

permit (BaseStrategy.sol, lines 304-348) reverts past the deadline, recovers the EIP-712 Permit digest with ecrecover and requires the result to equal the named owner, then sets the allowance. Its only guard is the deadline; it does not check the pause. approve (ERC20Upgradeable, line 155) sets the same allowance for the caller with no signature. Deposits close only when the owner pauses (maxDeposit returns 0 when paused, line 200); pause and unpause are owner-only (lines 283-290). At the block: paused is false, totalSupply is 0, the owner is 0x2c3b…4278 with a nonce of at least 758, the EIP-1967 implementation slot is empty and the code has no upgradeTo or upgradeToAndCall. The address holds 1 unit of its asset token and 5,200 units of its yield token; a pullFunds call to it succeeded in tx 0x4ee9ae30…76ae.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the runtime code has no isValidSignature selector, and permit uses ecrecover only.
- Ruled out: a closed path: permit is not gated by the pause, and the owner can only pause deposits, which are open at the block.
- Ruled out: an implementation behind proxies: the address was initialized and is used on its own (owner set, its own pullFunds call), and it is not a proxy itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
