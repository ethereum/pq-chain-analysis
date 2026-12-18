---
id: vyper-contract-bfedbcbe-signed-shortcut-lost
format: 2
title: Curve rETH yVault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working only for a holder who moves to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfedbcbe27171c418cdabc2477042554b1904857'
  name: Vyper_contract
  project: yearn-finance
  label: 'Yearn: yvCurve-rETH Token'
  code: verified
  code_url: https://etherscan.io/address/0xa696a63cc78dffa1a63e9e50587c197387ff6c7e#code
  proxy_of: '0xa696a63cc78dffa1a63e9e50587c197387ff6c7e'
  copies: 52
  family: 95f12beed44a42ebf4d8d229ac8b9b8d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell share holders whose accounts take real code to call approve instead of signing a permit.
evidence_level: source
checks:
- id: clone
  code: '0xbfedbcbe27171c418cdabc2477042554b1904857'
  is: contract
  bytes: 45
  says: the address is a 45-byte clone that delegates to the vault implementation
  for:
  - evidence-1
- id: permit-ec
  source: '0xa696a63cc78dffa1a63e9e50587c197387ff6c7e'
  file: Vyper_contract.vy
  line: 761
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only an ECDSA signature that recovers the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xa696a63cc78dffa1a63e9e50587c197387ff6c7e'
  file: Vyper_contract.vy
  line: 762
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xa696a63cc78dffa1a63e9e50587c197387ff6c7e'
  file: Vyper_contract.vy
  lines:
  - 680
  - 692
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shares
  source: '0xa696a63cc78dffa1a63e9e50587c197387ff6c7e'
  file: Vyper_contract.vy
  line: 873
  has: 'shares: uint256 = self._issueSharesForAmount(recipient, amount)'
  says: deposits issue shares to the depositor, so the vault's assets belong to its users
  for:
  - what
  - whose
- id: team
  source: '0xa696a63cc78dffa1a63e9e50587c197387ff6c7e'
  file: Vyper_contract.vy
  line: 5
  has: '@author yearn.finance'
  says: the verified source names yearn.finance as its author
  for:
  - project
- id: token
  call: '0xbfedbcbe27171c418cdabc2477042554b1904857'
  fn: token()(address)
  is: '0x53a901d48795c58f485cbb38df08fa96a24669d5'
  says: the vault's token is the Curve.fi ETH/rETH LP token
  for:
  - what
- id: supply
  call: '0xbfedbcbe27171c418cdabc2477042554b1904857'
  fn: totalSupply()(uint256)
  is: '11052602615927304967'
  says: 11.05 vault shares are outstanding at the block
  for:
  - what
  - whose
- id: debt
  call: '0xbfedbcbe27171c418cdabc2477042554b1904857'
  fn: totalDebt()(uint256)
  is: '12922535376261220211'
  says: 12.92 LP tokens are lent to strategies, equal to totalAssets
  for:
  - what
- id: idle
  call: '0x53a901d48795c58f485cbb38df08fa96a24669d5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbfedbcbe27171c418cdabc2477042554b1904857'
  is: '0'
  says: the vault itself holds no LP tokens at the block
  for:
  - what
- id: shutdown
  call: '0xbfedbcbe27171c418cdabc2477042554b1904857'
  fn: emergencyShutdown()(bool)
  is: 'false'
  says: the vault is not in emergency shutdown
  for:
  - notes
- id: full-gas
  bytecode: '0xa696a63cc78dffa1a63e9e50587c197387ff6c7e'
  has: 60015afa
  says: the precompile is called with all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bfedbcbe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). A clone of Yearn''s Curve rETH vault (0xa696...6c7e):
    permit checks only ecrecover == owner (line 761), with no ERC-1271 path, while approve (lines 680-692) sets
    the same allowance directly. The vault itself holds 0 LP (all lent to its strategy), so its value is 0; 11.05
    shares are outstanding. Project yearn-finance rests on @author yearn.finance (line 5). The refuter agreed, with
    no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (Vyper_contract.vy:761) then sets allowance (762); approve (680-692) sets it directly; node confirms clone, token, name and supply"
  claims: "670ea2d90a86c965b4e68ed54a5f068ef7ee345627b022ba96ad0aa5ef4d8a3d"
related: []
---

## What happens

This Yearn vault issues shares for deposits of Curve ETH/rETH LP tokens, all lent to its strategy at the block. A share holder approves a spender by calling approve or by signing a permit. A holder whose account takes real code loses permit; approve still works, and so does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xa696a63cc78dffa1a63e9e50587c197387ff6c7e#code), run by this address, requires `ecrecover(digest, v, r, s) == owner`, with no other check for the owner.
- [approve](https://etherscan.io/address/0xa696a63cc78dffa1a63e9e50587c197387ff6c7e#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of 0xa696a63c…6c7e, the Yearn Token Vault (API 0.3.5, Vyper 0.2.11), named Curve rETH Pool yVault, symbol yvCurve-rETH, token Curve.fi ETH/rETH LP. permit (lines 724-767) builds the EIP-712 Permit digest with the owner's nonce, unpacks r, s, v and asserts ecrecover(digest, v, r, s) == owner (line 761), then sets allowance[owner][spender] (line 762) and bumps the nonce. approve (lines 680-692), increaseAllowance and decreaseAllowance set allowance[msg.sender][spender] with no signature, so a holder with real code keeps the same act by a direct call. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. At the block the vault has 11.05 shares outstanding; totalDebt equals totalAssets, 12.92 LP tokens, all lent to the strategy; the vault itself holds 0 LP; emergencyShutdown is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 52 addresses run this code.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, and permit's only owner check is line 761.
- Ruled out: a break with nobody migrating: the implementation calls the precompile with all remaining gas (bytecode has PUSH1 1, GAS, STATICCALL), and the clone forwards all gas.
- Ruled out: a signature checked again later: a permit only sets an allowance in the same call; nobody relies on it afterwards.
- Ruled out: an unused address: the clone is initialized (activation 1621694504) and has 11.05 shares outstanding; the other 51 copies of this code are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
