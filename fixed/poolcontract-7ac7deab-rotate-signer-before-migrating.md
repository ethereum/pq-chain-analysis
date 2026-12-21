---
id: poolcontract-7ac7deab-rotate-signer-before-migrating
format: 2
title: Pool owner must hand over ownership before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed withdrawals stop once the owner's account has real code; the owner can hand over ownership
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ac7deab2cc81f0ba66b9f091ca6fdf19ca5b442'
  name: PoolContract
  code: verified
  code_url: https://etherscan.io/address/0x7ac7deab2cc81f0ba66b9f091ca6fdf19ca5b442#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaeb405afec5a87d2e0a4eb314f4be169b9639803'
value:
  usd: 50
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new signing key before moving the owner account to real code.
evidence_level: source
checks:
- id: rec-red
  source: '0x7ac7deab2cc81f0ba66b9f091ca6fdf19ca5b442'
  file: PoolContract.sol
  lines:
  - 543
  - 549
  has: 'require(ECDSA.recover(message, sign) == owner(),"PTD: PROCEEDING");'
  says: redemption pays out only when the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: rec-wd
  source: '0x7ac7deab2cc81f0ba66b9f091ca6fdf19ca5b442'
  file: PoolContract.sol
  lines:
  - 556
  - 563
  has: 'require(ECDSA.recover(message, sign) == owner(),"PTD: PROCEEDING");'
  says: withdraw pays out only when the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x7ac7deab2cc81f0ba66b9f091ca6fdf19ca5b442'
  file: PoolContract.sol
  lines:
  - 422
  - 425
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership to a new address
  for:
  - action
  - evidence-1
  - justification
- id: deal
  source: '0x7ac7deab2cc81f0ba66b9f091ca6fdf19ca5b442'
  file: PoolContract.sol
  lines:
  - 522
  - 529
  has: function dealRedemption(uint256 random,address token,address recive,uint256 amount) external onlyOwner
  says: the owner can pay a user directly without a signature
  for:
  - what
- id: owner
  call: '0x7ac7deab2cc81f0ba66b9f091ca6fdf19ca5b442'
  fn: owner()(address)
  is: '0xaeb405afec5a87d2e0a4eb314f4be169b9639803'
  says: the owner is set at the block
  for:
  - action
  - justification
- id: owner-eoa
  code: '0xaeb405afec5a87d2e0a4eb314f4be169b9639803'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - notes
- id: unpaused
  call: '0x7ac7deab2cc81f0ba66b9f091ca6fdf19ca5b442'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ac7deab-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: redemption (lines 543-554) and withdraw (556-563) hash the contract, a tag, a random value, the
    caller''s nonce, the token, the amount and the caller, recover the signer with ECDSA and require it to equal
    owner(). The owner is a stored Ownable address, an account with no code at the block, and transferOwnership
    (line 422) replaces it. dealRedemption and dealWithdrawIncome (517, 522) let the owner pay a user directly without
    a signature. The contract is not paused at the block. INFORMATIONAL PQ-17 (was LOW), as the author found and
    the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms redemption/withdraw require ECDSA.recover == owner() with a plain ecrecover, owner is a code-less EOA that can transferOwnership; owner can also pay directly, pause or sweep, so INFORMATIONAL PQ-17 fits."
  claims: "700d9f22a407858a323a823c5a4c8bd47ab9cff7d0b8efa758ae5c89f091e53e"
related: []
---

## What happens

The pool pays out redemptions and income withdrawals to a user who presents a message signed with ECDSA by the contract's owner. If the owner's account moves to real code, these signatures stop matching; an EIP-7702 delegation keeps working. The owner can still pay users directly.

## Evidence

- [redemption and withdraw](https://etherscan.io/address/0x7ac7deab2cc81f0ba66b9f091ca6fdf19ca5b442#code) require the recovered signer to equal owner(), which transferOwnership can change.

## Reviewer notes

### Mechanism

redemption (lines 543-554) and withdraw (556-563) hash the contract, a tag, a random value, the caller's nonce, the token, the amount and the caller, recover the signer with ECDSA and require it to equal owner(). The owner is a stored Ownable address, an account with no code at the block, and transferOwnership (line 422) replaces it. dealRedemption and dealWithdrawIncome (517, 522) let the owner pay a user directly without a signature. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check compares the recovered address with owner() only (lines 546, 559).
- Ruled out: a rated voucher finding: the owner can pause the contract or sweep its funds without migrating (pause, reclaimTokenByAmount), so migrating adds nothing to what a user relies on.
- Ruled out: a fixed gas amount: recovery uses the ecrecover builtin with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
