---
id: tetherusd-a126977e-signed-shortcut-lost
format: 2
title: Token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permits of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  name: TetherUSD
  code: verified
  code_url: https://etherscan.io/address/0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a366d76a27aabfe17017db7276b9ab933923750'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: a recovery that returns zero reverts with ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: zero-branch
  source: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: tryRecover marks a zero recovery as InvalidSignature
  for:
  - notes
- id: approve
  source: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-write
  source: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 273
  - 280
  has: _allowances[owner][spender] = value;
  says: _approve writes the allowance directly, without _update
  for:
  - notes
- id: pause-guard
  source: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  file: contracts/TetherUSD.sol
  lines:
  - 109
  - 112
  has: if (paused && from != address(0) && to != address(0)) revert IsPaused();
  says: the pause and blacklist checks sit in _update, which moves balances
  for:
  - notes
- id: mint
  source: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  file: contracts/TetherUSD.sol
  lines:
  - 51
  - 53
  has: function mint(address to, uint256 amount) external onlyOwner {
  says: the owner can mint more tokens
  for:
  - notes
- id: paused
  call: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: name
  call: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  fn: name()(string)
  is: Tether USD
  says: the token's name is Tether USD
  for:
  - what
- id: symbol
  call: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol is USDT
  for:
  - what
- id: decimals
  call: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  fn: decimals()(uint8)
  is: '6'
  says: the token has 6 decimals
  for:
  - what
- id: owner
  call: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  fn: owner()(address)
  is: '0x9a366d76A27aaBfe17017dB7276b9aB933923750'
  says: the owner is 0x9a36...3750
  for:
  - what
  - whose
- id: owner-code
  code: '0x9a366d76a27aabfe17017db7276b9ab933923750'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: supply
  call: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  fn: totalSupply()(uint256)
  is: '97071876083553520'
  says: 97,071,876,083,553,520 base units exist (97,071,876,083.55352 tokens)
  for:
  - what
  - whose
- id: owner-balance
  call: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a366d76a27aabfe17017db7276b9ab933923750'
  is: '97071876063553520'
  says: the owner holds 97,071,876,063,553,520 base units, all but 20,000,000 (20 tokens)
  for:
  - what
  - whose
- id: supply-then
  call: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  fn: totalSupply()(uint256)
  is: '97071876083553520'
  at: 25150000
  says: the supply was the same 97,071,876,083,553,520 base units at block 25,150,000
  for:
  - notes
- id: owner-balance-then
  call: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a366d76a27aabfe17017db7276b9ab933923750'
  is: '97071876063553520'
  at: 25150000
  says: the owner's balance was the same 97,071,876,063,553,520 base units at block 25,150,000
  for:
  - notes
- id: code-before
  code: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  is: empty
  at: 25144717
  says: the address had no code at block 25,144,717
  for:
  - notes
- id: code-after
  code: '0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446'
  is: contract
  at: 25144718
  says: the token's code is there from block 25,144,718
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a126977e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token named ''Tether USD (USDT)'' on chain, not Tether''s contract: permit is ECDSA only, and
    a zero recovery reverts ECDSAInvalidSignature(); approve stays open; pause and blacklist do not block approvals;
    no ERC-1271. Live. The owner EOA holds all but 20 of the supply (whose = operator). LOW -> INFORMATIONAL PQ-19,
    liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; pinned checks confirm the live path, balances and deployment facts, and no duplicate is filed."
  claims: "cb95733490ce9b26f21b4161065d7051962f4972239218616a93c4b16d7c14ec"
related: []
---

## What happens

This token, named Tether USD (USDT), lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its owner holds all but 20 of its tokens.

## Evidence

- [permit](https://etherscan.io/address/0xa126977e7aab3fe78e5869aee8d82cc5b4ccd446#code) accepts a signature only when ECDSA recovery returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 42-65) checks the deadline, builds the EIP-712 digest with the owner's next nonce, recovers it with ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered address is the owner named in the call; then it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code: ECDSA.tryRecover (lines 190-192) turns a zero into InvalidSignature, and recover reverts with ECDSAInvalidSignature() (lines 276-277) before the owner comparison. approve (ERC20, lines 120-124) sets the same allowance for the caller with no signature. _approve (lines 273-280) writes the allowance without passing through _update, so the pause and blacklist checks of TetherUSD._update (lines 109-112) reach neither permit nor approve; paused is false at the block, and the signed path is live. The owner, an account with no code at the block, holds 97,071,876,063.55352 of the 97,071,876,083.55352 tokens (6 decimals), and owner-only mint (lines 51-53) can issue more. The code appeared at block 25,144,718; totalSupply and the owner's balance read the same at block 25,150,000 as at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit, lines 42-65).
- Ruled out: a rated issue: the recovery is ECDSA.recover with all gas, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: the pause and blacklist sit in _update, which permit and approve do not reach, and paused is false at the block.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the owner is an account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
