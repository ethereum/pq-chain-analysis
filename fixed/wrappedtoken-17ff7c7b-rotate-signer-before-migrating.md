---
id: wrappedtoken-17ff7c7b-rotate-signer-before-migrating
format: 2
title: Hashnote wrapped USDC owner must hand over its key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can transfer ownership first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17ff7c7b0ba791653f334b9866264bfb58b94aa3'
  name: WrappedToken
  project: hashnote
  code: verified
  code_url: https://etherscan.io/address/0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530#code
  proxy_of: '0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530'
  copies: 2
  family: 6eb31557c1e099ed59216f4340366b2d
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
  source: '0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530'
  file: src/core/coins/DepositWithdrawToken.sol
  lines:
  - 154
  - 160
  has: _assertWithdrawSignature(msg.sender, _amount, _v, _r, _s);
  says: withdraw requires the withdraw signature check before releasing underlying
  for:
  - what
- id: recover
  source: '0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 226
  has: address recoveredAddress = ecrecover(
  says: the withdraw signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 243
  has: if (recoveredAddress == address(0) || recoveredAddress != owner()) revert InvalidSignature();
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: fundadmin
  source: '0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530'
  file: src/core/coins/DepositWithdrawToken.sol
  lines:
  - 191
  - 201
  has: return _withdrawTo(_from, _recipient, _amount);
  says: a System_FundAdmin can withdraw for a holder without a signature
  for:
  - what
- id: transfer
  source: '0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can name a new owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x17ff7c7b0ba791653f334b9866264bfb58b94aa3'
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
- id: supply
  call: '0x17ff7c7b0ba791653f334b9866264bfb58b94aa3'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wrapped tokens exist at the block
  for:
  - what
- id: underlying
  call: '0x17ff7c7b0ba791653f334b9866264bfb58b94aa3'
  fn: underlying()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the underlying token is USDC
  for:
  - what
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x17ff7c7b0ba791653f334b9866264bfb58b94aa3'
  is: '0'
  says: the token holds no USDC at the block
  for:
  - notes
- id: name
  call: '0x17ff7c7b0ba791653f334b9866264bfb58b94aa3'
  fn: name()(string)
  is: Hashnote Wrapped USD Coin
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
- who: r-17ff7c7b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hashnote Wrapped USD Coin (behind a proxy): a holder''s withdrawal needs a signature from owner(),
    checked with ECDSA and no ERC-1271 path; the owner is an account with no code (nonce 123). Withdrawals stop
    only if the owner''s account moves to real code: a migration notice, INFORMATIONAL, PQ-17 (was LOW). The owner
    hands the key on with transferOwnership first; a fund admin can also withdraw for holders through withdrawToFundAdminOnly,
    a role the authority can grant. Total supply is 0 and the proxy holds no USDC or ETH at block 26,438,999; whose
    stays empty. Project from the on-chain name(); I ask the lead to confirm it. Holders'' EIP-2612 permits are
    a separate notice, ruled out here. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw/withdrawTo need an ecrecover signature equal to owner() (DepositWithdrawToken.sol:226,243), no ERC-1271; owner is a codeless key that can call transferOwnership"
  claims: "f77bc2454be6c980b42c68744de4910d710a04bf09b7b884c0f369b8cf15ebd2"
related: []
---

## What happens

A holder withdraws USDC from this wrapped token with the token owner's signature, recovered with ECDSA. If the owner's account takes real code, those withdrawals fail; an EIP-7702 delegation keeps working, and a fund admin can still withdraw for holders. Its supply is zero at this block.

## Evidence

- [_assertWithdrawSignature](https://etherscan.io/address/0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530#code) recovers the signer and reverts unless it is owner().
- [transferOwnership](https://etherscan.io/address/0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530#code) lets the owner, a plain account, name a new owner.

## Reviewer notes

### Mechanism

The proxy runs WrappedToken (DepositWithdrawToken). withdraw and withdrawTo (lines 154-182) call _assertWithdrawSignature, which recovers an EIP-712 Withdraw(to, amount, nonce) signature with ecrecover (line 226) and reverts unless the recovered address equals owner() (line 243). There is no ERC-1271 branch. The owner, an account with no code and nonce 123 at the block, can call transferOwnership (OwnableUpgradeable line 74) to install a new owner. withdrawToFundAdminOnly (lines 191-201) lets an address holding the System_FundAdmin role in the authority burn and release without the owner's signature. totalSupply is 0 and the proxy holds no USDC or ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _assertWithdrawSignature has none (lines 222-245).
- Ruled out: the owner is already a contract: owner() has no code at the block.
- Ruled out: the EIP-2612 permit (ERC20.sol lines 124-157) checks the holder's own signature; that is a holder's signed shortcut, a separate notice, not folded here.
- Ruled out: a rated issue: no fixed gas amount is given to ecrecover; it is a plain Solidity ecrecover call.
- Ruled out: who holds System_FundAdmin in the authority was not read (it needs the authority's logs); the card says only that the role's path exists in code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
