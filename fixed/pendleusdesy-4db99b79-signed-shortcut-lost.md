---
id: pendleusdesy-4db99b79-signed-shortcut-lost
format: 2
title: SY-USDe permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4db99b79361f98865230f5702de024c69f629fec'
  name: PendleUSDESY
  code: verified
  code_url: https://etherscan.io/address/0x4db99b79361f98865230f5702de024c69f629fec#code
  copies: 4
  family: 2507aec0ce02fd681967b8cac78c198d
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 61032
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0x4db99b79361f98865230f5702de024c69f629fec'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x4db99b79361f98865230f5702de024c69f629fec'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0x4db99b79361f98865230f5702de024c69f629fec'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x4db99b79361f98865230f5702de024c69f629fec'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0x4db99b79361f98865230f5702de024c69f629fec'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 38
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - whose
- id: yield-token
  call: '0x4db99b79361f98865230f5702de024c69f629fec'
  fn: yieldToken()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: the token's yield token is USDe
  for:
  - what
- id: supply
  call: '0x4db99b79361f98865230f5702de024c69f629fec'
  fn: totalSupply()(uint256)
  is: '61056784185128290570765'
  says: 61,056.78 shares are outstanding at the block
  for:
  - whose
- id: backing
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4db99b79361f98865230f5702de024c69f629fec'
  is: '61056785247028290570765'
  says: 'the token holds 61,056.79 USDe, at least the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0x4db99b79361f98865230f5702de024c69f629fec'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x4db99b79361f98865230f5702de024c69f629fec'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x4db99b79361f98865230f5702de024c69f629fec'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover signer == owner (PendleERC20Permit.sol:49-50) while approve (PendleERC20.sol:129-131) needs no signature; no 1271 path; fits PQ-19."
  claims: "8e5e2e34f605abdb938c4e34013475f9f2ab60620fa1ba9150d66e48ab33c971"
related: []
---

## What happens

This Pendle token wraps USDe and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x4db99b79361f98865230f5702de024c69f629fec#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol line 131) sets the caller's allowance with no signature. This copy runs the family's verified source; its runtime code differs from the first copy only in 42 bytes (immutables).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: an unused copy: this address has 61,056.78 shares outstanding, backed by USDe it holds (61,056.79).
- Ruled out: a proxy or upgrade: not a proxy and not upgradeable per the tool.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
