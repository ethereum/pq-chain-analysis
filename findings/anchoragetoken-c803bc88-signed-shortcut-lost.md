---
id: anchoragetoken-c803bc88-signed-shortcut-lost
format: 2
title: Anchorage BTC permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature of the holder; approve by a direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc803bc88957b86e289ebef6bd647c73f3905cc72'
  name: AnchorageToken
  code: verified
  code_url: https://etherscan.io/address/0x49b6d97180685b2da2596b42126c160c827ad125#code
  proxy_of: '0x49b6d97180685b2da2596b42126c160c827ad125'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd93826bb299765c87d13aeba2a7e5d9b27a03956'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell aBTC holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0xc803bc88957b86e289ebef6bd647c73f3905cc72'
  fn: name()(string)
  is: Anchorage BTC
  says: the proxy is initialized as the Anchorage BTC token
  for:
  - what
- id: supply
  call: '0xc803bc88957b86e289ebef6bd647c73f3905cc72'
  fn: totalSupply()(uint256)
  is: '10000000000000'
  says: the token has a supply at the block
  for:
  - notes
- id: paused
  call: '0xc803bc88957b86e289ebef6bd647c73f3905cc72'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: permit-recover
  source: '0x49b6d97180685b2da2596b42126c160c827ad125'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x49b6d97180685b2da2596b42126c160c827ad125'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x49b6d97180685b2da2596b42126c160c827ad125'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: permit sets an allowance over the holder's own tokens
  for:
  - whose
- id: approve
  source: '0x49b6d97180685b2da2596b42126c160c827ad125'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x49b6d97180685b2da2596b42126c160c827ad125'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x49b6d97180685b2da2596b42126c160c827ad125'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of that selector
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c803bc88, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Anchorage BTC (aBTC) proxy: permit checks only an ECDSA recovery against the holder (OpenZeppelin,
    no ERC-1271); a holder whose account takes real code loses permit but can still approve directly. Nobody holds
    UPGRADER_ROLE (the default admin, a live account, could grant it), so the action addresses holders only. PQ-19,
    INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless ECDSA.recover == owner (ERC20PermitUpgradeable.sol:64-67); approve (ERC20Upgradeable.sol:143-147) is direct and not overridden; not paused."
  claims: "d068d69cd66fb912b5d9c70371f8a0b9cdfc27150af7909c2c7b07fe2c8e08f0"
related: []
---

## What happens

The Anchorage BTC token lets a holder approve a spender with a signed permit, checked only by ECDSA recovery. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x49b6d97180685b2da2596b42126c160c827ad125#code) recovers the signer with ECDSA and reverts unless it equals the holder.
- [approve](https://etherscan.io/address/0x49b6d97180685b2da2596b42126c160c827ad125#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running AnchorageToken (UUPS, OpenZeppelin upgradeable). permit (ERC20PermitUpgradeable.sol, lines 47-70) hashes the EIP-712 permit, calls ECDSA.recover (the ecrecover precompile), reverts with ERC2612InvalidSigner unless the recovered address equals owner, then sets the allowance. Under EIP-8151 recovery fails for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's allowance with no signature, so the same act stays open by a direct call. At the block the token is initialized (name Anchorage BTC, symbol aBTC), not paused, and has a total supply of 1e13 base units (18 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither the selector 1626ba7e nor its shifted form 0b135d3f is in the implementation's runtime code, and permit has no code-size branch (lines 47-70).
- Ruled out: an unused implementation: this proxy is initialized (name, symbol and total supply read through it at the block); the implementation 0x49b6d971 disables its initializers in its constructor and is not the address users call.
- Ruled out: a fixed gas amount or a later recheck of a held signature: permit is checked in the same call that uses it and calls recovery through Solidity's ecrecover, which forwards all gas.
- Ruled out: a pause closing the path: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
