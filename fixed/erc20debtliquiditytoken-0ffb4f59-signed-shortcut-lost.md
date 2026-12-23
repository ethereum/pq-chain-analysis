---
id: erc20debtliquiditytoken-0ffb4f59-signed-shortcut-lost
format: 2
title: Ammalgam debt token permit stops working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to accept debt is lost for accounts that take real code; approveDebt still sets
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  name: ERC20DebtLiquidityToken
  project: ammalgam
  code: verified
  code_url: https://etherscan.io/address/0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173#code
  copies: 10
  family: 649adfef5fab449658fcde7008a65252
  upgradeable: 'no'
  admin: '0xf53d16bc876212ae501cccc1949d73bb55be4b0e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 85
impact: liveness
action: Use approveDebt instead of permit for accounts that take real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: recover
  source: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  file: lib/core-v1/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  file: lib/core-v1/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: the recovered signer must equal owner, then the owner's allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  file: lib/core-v1/contracts/tokens/ERC20DebtBase.sol
  lines:
  - 55
  - 58
  has: _approve(receiver, spender, amount);
  says: approveDebt sets the caller's allowance by direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spend
  source: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  file: lib/core-v1/contracts/tokens/ERC20DebtBase.sol
  line: 74
  has: _spendAllowance(receiver, spender, amount);
  says: a debt transfer spends the receiver's allowance
  for:
  - what
- id: permitsel
  selector: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - what
- id: inuse
  call: '0xf53d16bc876212ae501cccc1949d73bb55be4b0e'
  fn: tokens(uint256)(address)
  args:
  - 3
  is: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  says: the pair uses this address as its token 3
  for:
  - what
- id: slot
  source: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  file: lib/core-v1/contracts/interfaces/tokens/ITokenController.sol
  line: 12
  has: uint256 constant BORROW_L = 3;
  says: token 3 of a pair is the borrowed-liquidity token
  for:
  - what
- id: supply
  call: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  fn: totalSupply()(uint256)
  is: '0'
  says: no liquidity debt is outstanding at the block
  for:
  - what
- id: team
  source: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  file: lib/core-v1/contracts/interfaces/tokens/IERC20DebtToken.sol
  line: 9
  has: Ammalgam protocol
  says: the verified source names the Ammalgam protocol
  for:
  - project
  - what
- id: name
  call: '0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173'
  fn: name()(string)
  is: Ammalgam Borrowed Liquidity USDC-USDT
  says: the token's name names the pair
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ffb4f59, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: debt does not move ''only within an allowance'': ownerTransfer lets the pair move debt
    between any accounts and claimDebt lets a caller take debt without one; say ''a transfer of debt to an account
    spends an allowance that account gives''. (the card was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ammalgam USDC-USDT borrowed-liquidity debt token: OpenZeppelin ECDSA-only permit for debt allowances;
    approveDebt sets the same allowance directly. INFORMATIONAL PQ-19. The refuter objected that what-1 overstated
    the allowance rule (the owner pair can ownerTransfer and a caller can claimDebt without one); the reader corrected
    it to say a transfer of debt to an account spends an allowance that account gives.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is unmodified OZ ERC20Permit (ECDSA.recover, signer==owner, line 61-66); approveDebt (ERC20DebtBase.sol:55-58) sets the same debt allowance directly; node checks all ok"
  claims: "067279d658817986c8e75c327c8e1b8d08d2ac390c0d795ca42151763e847c3f"
related: []
---

## What happens

This token records the liquidity debt of an Ammalgam USDC-USDT pair; a transfer of debt to an account spends an allowance that account gives. Permit grants it by an ECDSA signature, approveDebt by a direct call. Accounts that take real code lose permit only. No debt is outstanding at the block.

## Evidence

- [permit](https://etherscan.io/address/0x0ffb4f59d6c04bc44b477271ee5997cdebf5e173#code) recovers the signer with ECDSA and needs it to equal the owner; approveDebt sets the same allowance directly.

## Reviewer notes

### Mechanism

The token inherits OpenZeppelin ERC20Permit unchanged: permit (ERC20Permit.sol lines 44-67) recovers the signer of the EIP-712 permit with ECDSA.recover, requires it to equal owner, and calls _approve(owner, spender, value). ERC20DebtBase does not override permit. In this debt token the allowance is a debt allowance: transferFrom calls _spendAllowance(receiver, spender, amount), so debt reaches an account only within the allowance that account gave. approveDebt (ERC20DebtBase.sol lines 55-58) sets the same allowance for msg.sender by a direct call; approve accepts only a zero amount. The owner of the token is the pair 0xf53d16bc876212ae501cccc1949d73bb55be4b0e, which lists this address as token 3 (BORROW_L). totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none, it compares the ECDSA result with owner (ERC20Permit.sol lines 61-62).
- Ruled out: a lost right: approveDebt gives the same allowance by direct call (ERC20DebtBase.sol lines 55-58).
- Ruled out: unused address: the pair's tokens(3) returns this address at the block.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, a plain staticcall with all gas; no replay is listed for this family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
