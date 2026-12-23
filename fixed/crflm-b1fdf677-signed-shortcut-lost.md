---
id: crflm-b1fdf677-signed-shortcut-lost
format: 2
title: Crypto Films Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20'
  name: CRFLM
  code: verified
  code_url: https://etherscan.io/address/0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20#code
  copies: 2
  family: cd66c738809fd477c7cff1e0b001083b
  upgradeable: 'no'
  admin: '0x3c6245b28792b1bf2039617a27a0b175aa09eac2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder account has moved to real code.
evidence_level: source
checks:
- id: permit
  source: '0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal the holder and then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
- id: approve
  source: '0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20'
  fn: name()(string)
  is: Crypto Films Token
  says: the token's name on chain
  for:
  - what
- id: owner
  call: '0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20'
  fn: owner()(address)
  is: '0x3c6245b28792b1bf2039617a27a0b175aa09eac2'
  says: the owner at the block
  for:
  - what
- id: supply
  call: '0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20'
  fn: totalSupply()(uint256)
  is: '1900000000000000000000000000'
  says: the total supply
  for:
  - what
- id: owner-bal
  call: '0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3c6245b28792b1bf2039617a27a0b175aa09eac2'
  is: '1900000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
- id: not-paused
  call: '0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: owner-eoa
  code: '0x3c6245b28792b1bf2039617a27a0b175aa09eac2'
  is: empty
  says: the owner's account has no code at the block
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
- who: r-b1fdf677, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "953e3151edbb613b53ff7eef0ab92d74c1d9b37ca21659b0e0b5ff0a16518c9a"
related: []
---

## What happens

Crypto Films Token lets a holder approve a spender with an ECDSA-signed permit, or with a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working. Its owner holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20#code) recovers the signer with ECDSA and requires it to equal the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0xb1fdf677de6c3d2967f0aab8f4eeddaf87b39f20#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67, OpenZeppelin v5) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner, then calls _approve. approve (ERC20.sol, lines 132-136) calls _approve for msg.sender with no signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve stays open. Guards on the signed path: the deadline and the nonce only. The owner's pause (CRFLM.sol lines 30-36) acts through _update, which approvals do not touch, and paused() is false at the block. At the block the owner, an account with no code and nonce 3, holds the whole supply of 1.9 billion tokens (18 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither ERC20Permit nor ECDSA.sol in the verified source calls isValidSignature.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile (no fixed gas amount), and no signature held by another party is rechecked later.
- Ruled out: a closed path: paused() is false, and pausing does not block permit or approve.
- Ruled out: copies: the dossier lists none; the row's count of 2 was not checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
