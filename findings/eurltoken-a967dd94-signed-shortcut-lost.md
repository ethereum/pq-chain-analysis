---
id: eurltoken-a967dd94-signed-shortcut-lost
format: 2
title: EURL permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder that moves to real code; a direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa967dd943b336680540011536e7d8c3d33333515'
  name: EURLToken
  code: verified
  code_url: https://etherscan.io/address/0xc4158d2a71ef3c9d79bd859e65f716cbd24b2a90#code
  proxy_of: '0xc4158d2a71ef3c9d79bd859e65f716cbd24b2a90'
  copies: 2
  family: a2fe016cc624862d88e11df9d417548f
  upgradeable: 'yes'
  admin: '0xaebd415a7454694cc7cfff12c867f62c6f75af16'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc4158d2a71ef3c9d79bd859e65f716cbd24b2a90'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 63
  - 64
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc4158d2a71ef3c9d79bd859e65f716cbd24b2a90'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 138
  - 139
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0xa967dd943b336680540011536e7d8c3d33333515'
  fn: symbol()(string)
  is: EURL
  says: the token's symbol is EURL
  for:
  - what
- id: supply
  call: '0xa967dd943b336680540011536e7d8c3d33333515'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens are outstanding at the block
  for:
  - evidence-2
  - what
- id: paused
  call: '0xa967dd943b336680540011536e7d8c3d33333515'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-2
  - what
- id: forwarder
  call: '0xa967dd943b336680540011536e7d8c3d33333515'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: no trusted forwarder is set at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa967dd943b336680540011536e7d8c3d33333515'
  is: 0
  says: the proxy holds no ETH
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
- who: r-a967dd94, the row's refuter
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
  claims: "06e07befb558b717f9dc09120cf8458eca95b2d3312e798979f1b4e465066a30"
related: []
---

## What happens

This EURL token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. Permit never asks the account itself, so a holder whose account takes real code loses only the signed path. At the block it has no supply and is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xc4158d2a71ef3c9d79bd859e65f716cbd24b2a90#code) requires the ECDSA-recovered signer to equal the owner; approve acts for the caller without a signature.
- [The token](https://etherscan.io/address/0xa967dd943b336680540011536e7d8c3d33333515#readContract) has a total supply of 0 and is not paused.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to the EURLToken implementation. permit (OpenZeppelin ERC20PermitUpgradeable, lines 56-67) checks the deadline, consumes the owner's nonce, recovers the signer of the EIP-712 hash with ECDSA and requires it to equal the owner, then calls _approve. No pause, blacklist or role check sits on this path. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for it; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable, lines 138-139) sets the allowance for _msgSender() with no signature, so the holder keeps the same right by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit calls ECDSAUpgradeable.recover only and compares the result with the owner (line 63-64); nothing asks the owner's code.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA library, which forwards all gas to the precompile.
- Ruled out: the gasless relay path: isTrustedForwarder(0x0) returns true at the block, so no trusted forwarder is set; the ADMIN role could set one later.
- Ruled out: a closed path: paused() is false at the block, and permit has no pause or blacklist guard; the deadline and nonce are per signature.
- Ruled out: holdings: the proxy holds 0 ETH at the block; its total supply is 0, so no holder has a balance today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
