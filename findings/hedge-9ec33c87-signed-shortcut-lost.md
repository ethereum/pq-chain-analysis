---
id: hedge-9ec33c87-signed-shortcut-lost
format: 2
title: HEDGE Compass permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose permit but keep approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ec33c87a2dd63cfc744b64bcde2822d67f9cdaa'
  name: Hedge
  code: verified
  code_url: https://etherscan.io/address/0x8da0df02ae23c12a4fec5efda54fe66b6e02f2fb#code
  proxy_of: '0x8da0df02ae23c12a4fec5efda54fe66b6e02f2fb'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: impl
  storage: '0x9ec33c87a2dd63cfc744b64bcde2822d67f9cdaa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008da0df02ae23c12a4fec5efda54fe66b6e02f2fb'
  says: the proxy runs the Hedge implementation at the block
  for:
  - notes
- id: name
  call: '0x9ec33c87a2dd63cfc744b64bcde2822d67f9cdaa'
  fn: name()(string)
  args: []
  is: HEDGE Compass
  says: the token's name is HEDGE Compass
  for:
  - what
- id: supply
  call: '0x9ec33c87a2dd63cfc744b64bcde2822d67f9cdaa'
  fn: totalSupply()(uint256)
  args: []
  is: '208000000000000000000'
  says: tokens exist at this address
  for:
  - notes
- id: paused
  call: '0x9ec33c87a2dd63cfc744b64bcde2822d67f9cdaa'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: permit-recover
  source: '0x8da0df02ae23c12a4fec5efda54fe66b6e02f2fb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x8da0df02ae23c12a4fec5efda54fe66b6e02f2fb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8da0df02ae23c12a4fec5efda54fe66b6e02f2fb'
  has: 1626ba7e
  absent: true
  says: the implementation never calls ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0x8da0df02ae23c12a4fec5efda54fe66b6e02f2fb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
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
- who: r-9ec33c87, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: HEDGE Compass proxy running Hedge 0x8da0df02: permit checks only an ECDSA signer equal
    to the owner, no ERC-1271; approve stays open; not paused. PQ-19 INFORMATIONAL. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable 56-72) requires the ECDSA signer to equal owner; approve is direct; pause does not guard either; not paused at the block"
  claims: "6945f2f24fe8a953ec1079c6d946907a2ae00a1a1d145cecd64eb405df4d1e7d"
related: []
---

## What happens

The HEDGE Compass token lets a holder set an allowance with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x8da0df02ae23c12a4fec5efda54fe66b6e02f2fb#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x8da0df02ae23c12a4fec5efda54fe66b6e02f2fb#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot names the verified Hedge implementation. permit (ERC20PermitUpgradeable, lines 56-72) requires the deadline not to have passed, hashes the EIP-712 message with the owner's next nonce, recovers the signer with ECDSAUpgradeable.recover (which calls ecrecover) and requires it to equal owner, then calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable, lines 141-143) sets the allowance of msg.sender directly, so the same act stays open to the holder. Guards on both paths: _approve only refuses the zero address; the pause flag acts in _beforeTokenTransfer (transfers, mints, burns), not on approve or permit, and paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none, and the implementation's bytecode holds no isValidSignature selector (0x1626ba7e).
- Ruled out: a rated issue: the recovery goes through ecrecover with all gas (no fixed gas amount), and no other party holds a signature that is checked later; a permit is acted on at once.
- Ruled out: an unused address: the proxy points at the Hedge implementation at the block, name() answers HEDGE Compass and totalSupply() is 2.08e20, so tokens were minted through this address.
- Ruled out: pause: paused() is false at the block; a SUB_ADMIN can pause transfers, which affects transfers for everyone and is not caused by the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
