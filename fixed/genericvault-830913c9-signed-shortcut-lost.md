---
id: genericvault-830913c9-signed-shortcut-lost
format: 2
title: Gyroscope sDAI vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x830913c917b07311eae53687be27c1c0b589ab31'
  name: GenericVault
  code: verified
  code_url: https://etherscan.io/address/0x80ecf3d96446ab3abaf3d037d1b352bb41295176#code
  proxy_of: '0x80ecf3d96446ab3abaf3d037d1b352bb41295176'
  copies: 1
  upgradeable: 'yes'
  admin: '0x581ae43498196e3dc274f3f23ff7718d287bc2c6'
value:
  usd: 32
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x80ecf3d96446ab3abaf3d037d1b352bb41295176'
  file: draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-require
  source: '0x80ecf3d96446ab3abaf3d037d1b352bb41295176'
  file: draft-ERC20PermitUpgradeable.sol
  line: 72
  has: require(signer == owner,
  says: the recovered signer must equal the owner
  for:
  - evidence-1
- id: approve
  source: '0x80ecf3d96446ab3abaf3d037d1b352bb41295176'
  file: ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: function approve(address spender, uint256 amount)
  says: a holder sets an allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x80ecf3d96446ab3abaf3d037d1b352bb41295176'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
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
- who: r-830913c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gyroscope sDAI vault token: EIP-1967 proxy to the verified GenericVault, whose permit recovers
    the holder with ECDSA only (no ERC-1271 selector) while approve sets the allowance directly. PQ-19, INFORMATIONAL;
    fix: tell holders that permit stops once their account takes real code. The proxy has a supply at the block,
    so it is the family''s card (the implementation row was removed earlier). Refuter agreed with no objection;
    no correction made.'
- who: "reader-44"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers ECDSA only and requires signer == owner (draft-ERC20PermitUpgradeable.sol:71-72), no ERC-1271 selector, direct approve remains: PQ-19 fits."
  claims: "85da3df3647d378cad58d7a71e98c1a868d8d706cf1074554a256d82189105d9"
related: []
---

## What happens

This vault token lets a holder set an allowance by permit, which accepts only an ECDSA signature. A holder whose account takes real code can no longer use permit; approve still works. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x80ecf3d96446ab3abaf3d037d1b352bb41295176#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x80ecf3d96446ab3abaf3d037d1b352bb41295176#code) sets an allowance for the caller directly.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) recovers the signer with ECDSAUpgradeable.recover and requires it to equal the owner argument; there is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code. approve (ERC20Upgradeable.sol, lines 141-145) does the same act from msg.sender. The address is an EIP-1967 proxy to GenericVault.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation bytecode.
- Ruled out: state at the block: the vault holds 26.85 V-sDAI of supply, so it is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
