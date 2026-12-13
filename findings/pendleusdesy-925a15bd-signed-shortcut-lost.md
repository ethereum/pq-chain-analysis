---
id: pendleusdesy-925a15bd-signed-shortcut-lost
format: 2
title: SY-USDe permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve does the same act directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e'
  name: PendleUSDESY
  code: verified
  code_url: https://etherscan.io/address/0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e#code
  copies: 7
  family: ef8804dd7a84d8b3d61629ef2a0cf397
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 132874
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner named in the call
  for:
  - evidence-1
  - what
- id: approve
  source: '0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  line: 129
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  says: approve is a plain external function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder sets its own allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e'
  fn: name()(string)
  is: SY Ethena USDe
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e'
  fn: totalSupply()(uint256)
  is: '132928060432731221340821'
  says: shares are outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PendleERC20Permit.sol:49-50 recovers with ECDSA and requires signer == owner, no ERC-1271 (selectors absent); approve (PendleERC20.sol:129) is the direct path, fitting PQ-19."
  claims: "79cd1c0f08f9bf3edfda3db0545f563c09fbe1ea18c0a3b8f751500986c460e5"
related: []
---

## What happens

SY Ethena USDe lets a holder approve a spender by a signed permit, accepted only when ECDSA recovers the holder. A holder whose account takes real code loses permit and must call approve itself. Shares are outstanding at the block.

## Evidence

- [permit](https://etherscan.io/address/0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e#code) recovers the signer with ECDSA and requires it to equal the owner; no ERC-1271 call.
- [approve](https://etherscan.io/address/0x925a15bd6a1582fa7c0ebbfc3dbd29c34f58340e#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-52) builds the EIP-712 digest, recovers the signer with OpenZeppelin 4.9 ECDSA.recover and reverts unless it equals the owner argument; then it sets the allowance. There is no SignatureChecker or ERC-1271 path. approve (PendleERC20.sol line 129) sets the caller's own allowance. Under EIP-8151 a holder whose account has real code is not recovered, so only permit is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither ERC-1271 selector is in the bytecode.
- Ruled out: a rated issue: no fixed gas amount; ECDSA.recover calls ecrecover through the standard helper.
- Ruled out: other copies of this code (7 in all) are not part of this card; their state differs, and the parent card is for another address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
