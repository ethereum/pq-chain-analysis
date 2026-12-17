---
id: cyber-047b9dcb-signed-shortcut-lost
format: 2
title: Cyber token holders whose accounts take real code lose permit and delegateBySig
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses only the signed shortcut; approve and delegate still work
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907'
  name: Cyber
  code: verified
  code_url: https://etherscan.io/address/0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ba0b0a1b53c8b9a00a7bd4149b54cef4a144860'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve and delegate directly from any holder account that moves to real code; an EIP-7702 delegation
  keeps both signed paths.
evidence_level: source
checks:
- id: permit
  source: '0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907'
  file: Cyber.sol
  lines:
  - 3154
  - 3155
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907'
  file: Cyber.sol
  lines:
  - 3342
  - 3349
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address recovered with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907'
  file: Cyber.sol
  lines:
  - 2827
  - 2830
  has: address owner = _msgSender();
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907'
  file: Cyber.sol
  line: 3327
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's votes without a signature
  for:
  - action
  - justification
  - what
- id: mint
  source: '0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907'
  file: Cyber.sol
  line: 3549
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint new tokens
  for:
  - evidence-3
  - what
- id: supply
  call: '0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: not-paused
  call: '0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused
  for:
  - what
- id: owner
  call: '0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907'
  fn: owner()(address)
  args: []
  is: '0x2ba0b0a1b53c8b9a00a7bd4149b54cef4a144860'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0x2ba0b0a1b53c8b9a00a7bd4149b54cef4a144860'
  is: empty
  says: the owner is an account without code, so it can still call mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-047b9dcb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Cyber: permit and delegateBySig accept only ECDSA, beside direct approve and delegate: PQ-19, INFORMATIONAL.
    Initialized at its own address, zero supply, not paused; the owner, an account without code, can still mint,
    so dormant rather than closed. Whether a proxy also runs this code needs logs. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Cyber.sol:3154-3155) and delegateBySig (3342-3349) use ECDSA only, no isValidSignature; approve (2827) and delegate (3327) stay direct; supply 0, not paused, EOA owner mints"
  claims: "c3a1bc9ba7334b7f9f9c5a36e724b3bf40b50768a9a700e1e192d427cd919a6a"
related: []
---

## What happens

This Cyber token sets allowances by an ECDSA-signed permit and moves votes by delegateBySig. A holder whose account takes real code loses both; approve and delegate by a direct call still work. Its supply is zero and it is not paused; its owner, an account without code, can mint.

## Evidence

- [permit](https://etherscan.io/address/0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907#code) recovers the signer with ECDSA and requires it to equal the owner.
- [delegateBySig](https://etherscan.io/address/0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907#code) delegates the votes of the recovered signer.
- [totalSupply](https://etherscan.io/address/0x047b9dcb10162e6c8f28188657d4fb9a0d9c7907#code) is 0 at block 26,438,999; the owner can mint.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable) hashes the EIP-712 struct, recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover, requires signer == owner and calls _approve. delegateBySig (ERC20VotesUpgradeable) recovers the signer of the delegation struct, consumes its nonce and calls _delegate(signer, delegatee). Neither path asks a signer with code through ERC-1271. Under EIP-8151 a holder whose account has real code recovers nothing, so both calls revert for it; approve(spender, amount) and delegate(delegatee) act for msg.sender without a signature and stay open. At block 26,438,999 the contract is initialized (owner set), not paused, and totalSupply is 0, so no holder has a balance yet; the owner, an account without code, can mint at any time through mint (onlyOwner), which would give the signed paths something to act on.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call; permit and delegateBySig use ECDSA recovery only.
- Ruled out: an unused implementation: owner() returns a set account, so this address was initialized itself; whether any proxy points here needs logs and is asked below.
- Ruled out: a path closed for good: supply is 0 but the owner is an account without code and mint is onlyOwner, so it can be reopened.

### Questions

- Does any proxy use this address as its implementation, or is this token used on its own? Answering needs logs (Upgraded events naming this address), which this review cannot read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
