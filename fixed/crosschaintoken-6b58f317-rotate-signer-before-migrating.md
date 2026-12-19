---
id: crosschaintoken-6b58f317-rotate-signer-before-migrating
format: 2
title: Hashnote wrapped ADA owner must hand over its key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can transfer ownership first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b58f317fe6aa7279b4b736f9080d657e5bfd5fe'
  name: CrossChainToken
  project: hashnote
  code: verified
  code_url: https://etherscan.io/address/0x93a9f386226ca86f15084f0149f4fc5d7edd0230#code
  proxy_of: '0x93a9f386226ca86f15084f0149f4fc5d7edd0230'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0e4e519691021d930072ff13c503a50626e31a8e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a key that stays a plain account before moving the owner's account to real code.
evidence_level: source
checks:
- id: withdraw
  source: '0x93a9f386226ca86f15084f0149f4fc5d7edd0230'
  file: src/core/coins/DepositWithdrawToken.sol
  lines:
  - 154
  - 160
  has: _assertWithdrawSignature(msg.sender, _amount, _v, _r, _s);
  says: withdraw requires the withdraw signature check before releasing underlying
  for:
  - what
- id: recover
  source: '0x93a9f386226ca86f15084f0149f4fc5d7edd0230'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 226
  has: address recoveredAddress = ecrecover(
  says: the withdraw signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x93a9f386226ca86f15084f0149f4fc5d7edd0230'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 243
  has: if (recoveredAddress == address(0) || recoveredAddress != owner()) revert InvalidSignature();
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: fundadmin
  source: '0x93a9f386226ca86f15084f0149f4fc5d7edd0230'
  file: src/core/coins/DepositWithdrawToken.sol
  lines:
  - 191
  - 201
  has: return _withdrawTo(_from, _recipient, _amount);
  says: a System_FundAdmin can withdraw for a holder without a signature
  for:
  - what
- id: nounderlying
  source: '0x93a9f386226ca86f15084f0149f4fc5d7edd0230'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 136
  has: if (address(underlying) == address(0)) revert NoUnderlying();
  says: withdrawals revert while no underlying token is set
  for:
  - what
- id: migrate
  source: '0x93a9f386226ca86f15084f0149f4fc5d7edd0230'
  file: src/core/coins/DepositWithdrawToken.sol
  lines:
  - 207
  - 213
  has: underlying = IERC20Metadata(_underlying);
  says: the owner can set the underlying token with migrate
  for:
  - what
- id: transfer
  source: '0x93a9f386226ca86f15084f0149f4fc5d7edd0230'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can name a new owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x6b58f317fe6aa7279b4b736f9080d657e5bfd5fe'
  fn: owner()(address)
  is: '0x0e4e519691021d930072ff13c503a50626e31a8e'
  says: the owner whose signature withdrawals need
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x0e4e519691021d930072ff13c503a50626e31a8e'
  is: empty
  says: the owner is a plain account at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x0e4e519691021d930072ff13c503a50626e31a8e'
  is: 123
  says: the owner has sent transactions and is live
  for:
  - notes
- id: supply
  call: '0x6b58f317fe6aa7279b4b736f9080d657e5bfd5fe'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wrapped tokens exist at the block
  for:
  - what
- id: underlying
  call: '0x6b58f317fe6aa7279b4b736f9080d657e5bfd5fe'
  fn: underlying()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no underlying token is set at the block
  for:
  - what
- id: name
  call: '0x6b58f317fe6aa7279b4b736f9080d657e5bfd5fe'
  fn: name()(string)
  is: Hashnote Wrapped ADA
  says: the token names Hashnote on chain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6b58f317, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hashnote Wrapped ADA proxy: withdraw and withdrawTo go through only with the owner''s ECDSA signature;
    no ERC-1271 path. The owner (a live account) can hand the key on with transferOwnership, so it breaks only if
    the owner migrates unprepared: a migration notice, PQ-17 INFORMATIONAL (was LOW). Dormant at the block (no underlying
    set, supply 0); the owner can reopen it with migrate, which the card says. Holder-signed permit and burnFor
    are left to their own notice. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw/withdrawTo require an ecrecover signature equal to owner() (DepositWithdrawToken.sol:226,243); owner is a codeless live key and transferOwnership (Ownable:74) lets it rotate first"
  claims: "fbcc6a93e818b04b14ea1e718c11b8b0d57734e63eccd514911d4f91d6985523"
related: []
---

## What happens

Holders withdraw from this wrapped token with the owner's signature, recovered with ECDSA. If the owner's account takes real code, these fail; an EIP-7702 delegation still works, and a fund admin can withdraw for holders. No underlying token is set and the supply is zero; the owner can set one.

## Evidence

- [_assertWithdrawSignature](https://etherscan.io/address/0x93a9f386226ca86f15084f0149f4fc5d7edd0230#code) recovers the signer and reverts unless it is owner().
- [transferOwnership](https://etherscan.io/address/0x93a9f386226ca86f15084f0149f4fc5d7edd0230#code) lets the owner, a plain account, name a new owner.

## Reviewer notes

### Mechanism

The proxy runs CrossChainToken (DepositWithdrawToken). withdraw and withdrawTo (lines 154-182) call _assertWithdrawSignature, which recovers an EIP-712 Withdraw(to, amount, nonce) signature with ecrecover (line 226) and reverts unless the recovered address equals owner() (line 243). No ERC-1271 branch. _withdrawTo reverts with NoUnderlying while underlying is the zero address (line 136), which it is at the block, and totalSupply is 0: the path is dormant. The owner can set an underlying with migrate (lines 207-216) and reopen it. The owner, an account with no code and nonce 123 at the block, can call transferOwnership (OwnableUpgradeable line 74). withdrawToFundAdminOnly (lines 191-201) lets a System_FundAdmin burn and release without the owner's signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _assertWithdrawSignature has none (lines 222-245), and the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: the owner is already a contract: owner() has no code at the block and has sent 123 transactions.
- Ruled out: the path closed for good: underlying is unset, but migrate (owner only) sets it again, and the owner is a live plain account.
- Ruled out: the EIP-2612 permit (ERC20.sol lines 124-161) and burnFor (CrossChainToken.sol lines 84-126) check the holder's own signature; those are a holder's signed shortcut, a separate notice, not folded here.
- Ruled out: a rated issue: ecrecover is a plain Solidity call that forwards all gas; no fixed gas amount.
- Ruled out: who holds System_FundAdmin in the authority was not read (it needs logs); the card says only that the path exists in code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
