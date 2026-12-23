---
id: mytoken-6a93657c-signed-shortcut-lost
format: 2
title: MyToken holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a93657c641a693a6aaf91a964d06057cfa51dbb'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x6a93657c641a693a6aaf91a964d06057cfa51dbb#code
  copies: 89
  family: c0f5de12b3eff8b4e400c5772953c176
  upgradeable: 'no'
  admin: '0x2c09119eefdc616b6c391349f6a1a31b5f1172a8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by a direct approve call, not permit, before moving a holder account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x6a93657c641a693a6aaf91a964d06057cfa51dbb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 60
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x6a93657c641a693a6aaf91a964d06057cfa51dbb'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6a93657c641a693a6aaf91a964d06057cfa51dbb'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: mint
  source: '0x6a93657c641a693a6aaf91a964d06057cfa51dbb'
  file: contracts/MyToken.sol
  line: 25
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint tokens
  for:
  - what
- id: owner
  call: '0x6a93657c641a693a6aaf91a964d06057cfa51dbb'
  fn: owner()(address)
  args: []
  is: '0x2c09119eefdc616b6c391349f6a1a31b5f1172a8'
  says: the owner is set at the block
  for:
  - what
- id: owner-eoa
  code: '0x2c09119eefdc616b6c391349f6a1a31b5f1172a8'
  is: empty
  says: the owner account has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a93657c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MyToken (OZ ERC20Permit): permit recovers only the holder, approve stays open; INFORMATIONAL PQ-19.
    No supply at the block, owner can mint. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.permit recovers with ECDSA and reverts unless signer == owner (lines 59-60); ERC20.approve sets the caller's allowance with no signature (120-122)"
  claims: "1f365c1310a5300463466044c094a29569e2c8283f780eecf92ebb6cf4f85b9d"
related: []
---

## What happens

MyToken lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open. No tokens exist at this block; the owner can mint them.

## Evidence

- [permit](https://etherscan.io/address/0x6a93657c641a693a6aaf91a964d06057cfa51dbb#code) recovers the signer with ECDSA and requires it to equal the holder.
- [approve](https://etherscan.io/address/0x6a93657c641a693a6aaf91a964d06057cfa51dbb#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

ERC20Permit.permit (lines 42-65) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 59) and reverts unless it equals the owner argument (line 60), then calls _approve. There is no ERC-1271 branch. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits revert. ERC20.approve (lines 120-124) sets the caller's allowance without a signature, so the same act stays open. At the block totalSupply is 0, paused() is false, and owner() is 0x2c09119eefdc616b6c391349f6a1a31b5f1172a8, an account without code that can mint (MyToken.sol line 25).

### Checks

- Header facts: this address alone, at block 26,438,999; 89 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the verified source has no isValidSignature call.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a rated issue: no other party holds a permit it already acted on; an unused permit gives the spender nothing until it is submitted, and the holder can approve directly.
- Ruled out: proxy or implementation: the address runs its own code (no proxy facts), with 88 other addresses running the same code, which are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
