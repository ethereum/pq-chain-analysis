---
id: mytoken-ae00fa7d-signed-shortcut-lost
format: 2
title: MyToken permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature; a holder with real code can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265#code
  copies: 2
  family: 9ef63b80684d992d4b623387869ae29a
  upgradeable: 'no'
  admin: '0xa40d0279049f917999a9a242e0b2c8b7ec637b86'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly, as permit will reject their signatures.
evidence_level: source
checks:
- id: permit
  source: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the token owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 51
  - 64
  has: if (block.timestamp > deadline) {
  says: permit's only guards are the signer's deadline, nonce and signature before it calls _approve
  for:
  - what
- id: approve
  source: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 selector, so no signer contract is asked
  for:
  - justification
  - what
- id: pause-scope
  source: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol'
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused
  says: the pause guards only transfers, mints and burns, not approvals
  for:
  - what
- id: paused
  call: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  fn: totalSupply()(uint256)
  is: 0
  says: no MTK exists at the block
  for:
  - what
- id: mint
  source: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  file: contract.sol
  lines:
  - 191
  - 193
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint MTK to any address
  for:
  - what
- id: owner
  call: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  fn: owner()(address)
  is: '0xa40d0279049f917999a9a242e0b2c8b7ec637b86'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xa40d0279049f917999a9a242e0b2c8b7ec637b86'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-live
  nonce: '0xa40d0279049f917999a9a242e0b2c8b7ec637b86'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  is: 100000
  says: the address holds 100000 base units of USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: sweep
  source: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  file: contract.sol
  lines:
  - 210
  - 217
  has: function claimToken(address token, uint256 amount) external onlyOwner {
  says: the owner can move the contract's ETH and tokens out
  for:
  - notes
- id: ec-gas
  source: '0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with no fixed gas amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae00fa7d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path (pause does not reach approvals), direct approve remains;
    PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only by ECDSA.recover and must equal owner (ERC20Permit.sol:59-61), approve does the same act directly (ERC20.sol:120-122); pause guards only _update, paused() false"
  claims: "e8c4c211c5bc3f5b475c19e11984621897d3984321fb69eacc810071bedf747b"
related: []
---

## What happens

MyToken lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. Permit is live and no pause applies to it, but no MTK exists; the owner, a plain account, can mint.

## Evidence

- [permit](https://etherscan.io/address/0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265#code) recovers the signer with ECDSA and reverts unless it is the owner of the tokens.
- [approve](https://etherscan.io/address/0xae00fa7de0a4b1becaefc096dc7f9cbcab70a265#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) checks the deadline, consumes the owner's nonce, recovers the signer with ECDSA.recover and reverts unless it equals the owner, then calls _approve. approve (ERC20.sol, lines 120-122) sets the same allowance for msg.sender. The pause in ERC20Pausable guards only _update (line 30), not _approve, and paused() is false at the block. totalSupply is 0 at the block; mint (contract.sol, lines 191-193) is onlyOwner and owner() is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the runtime code has no PUSH4 of 0x1626ba7e, and permit calls only ECDSA.recover (ERC20Permit.sol line 59).
- Ruled out: a gas fault: ECDSA.recover calls ecrecover as a plain Solidity call with no gas amount (ECDSA.sol line 148); nothing here breaks with nobody migrating.
- Ruled out: holdings: the address holds 100000 base units of USDT and no ETH at the block; claimToken and claimBalance (contract.sol, lines 210-217) let the owner move tokens and ETH out, so the permit path is not an exit for them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
