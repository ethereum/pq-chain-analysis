---
id: elusd-9c457016-signed-shortcut-lost
format: 2
title: Elara staging ElUSD holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c'
  name: ElUSD
  project: elara-finance
  code: verified
  code_url: https://etherscan.io/address/0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29#code
  proxy_of: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: proxy
  storage: '0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  says: the proxy's implementation slot holds the ElUSD implementation
  for:
  - evidence-3
  - what
- id: code
  code: '0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c'
  is: contract
  bytes: 163
  says: the address is a 163-byte contract, an ERC-1967 proxy
  for:
  - evidence-3
  - what
- id: init
  call: '0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c'
  fn: initialize(address,string,string)
  args:
  - '0x366338122acE94a3835511b81387A2C807172e95'
  - X
  - Y
  reverts_with: '0xf92ee8a9'
  says: the proxy is already initialized, so this address is the live token
  for:
  - evidence-3
- id: name
  call: '0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c'
  fn: name()(string)
  is: Elara Staging USD
  says: the token is named Elara Staging USD
  for:
  - evidence-3
  - what
- id: supply
  call: '0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c'
  fn: totalSupply()(uint256)
  is: '3113777060908620784'
  says: the supply is 3,113,777,060,908,620,784 base units
  for:
  - evidence-3
  - what
- id: paused
  call: '0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - evidence-3
- id: authority
  call: '0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c'
  fn: authority()(address)
  is: '0x366338122acE94a3835511b81387A2C807172e95'
  says: the token names an access manager as its authority
  for:
  - notes
- id: domain
  call: '0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x4707ec41da85742cadf3eb3c19b730930504e8add811889e2bddab97f3ea935b'
  says: permit's EIP-712 domain is set, so a holder can sign a permit now
  for:
  - notes
- id: permit
  source: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's runtime code has permit
  for:
  - what
- id: sel-approve
  selector: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  fn: approve(address,uint256)
  says: the implementation's runtime code has approve
  for:
  - what
- id: no-1271
  bytecode: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: team
  source: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  file: contracts/token/ElUSD.sol
  line: 20
  has: security@elara.finance
  says: the verified source names Elara Finance as its team
  for:
  - project
- id: upgrade
  source: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  file: contracts/base/ElaraBase.sol
  line: 108
  has: function _authorizeUpgrade(address) internal override restricted {}
  says: upgrades are authorized by the access manager, so an upgrade path exists
  for:
  - notes
- id: init-permit
  source: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  file: contracts/token/ElUSD.sol
  lines:
  - 57
  - 61
  has: __ERC20Permit_init(_name);
  says: the initializer sets the permit domain from the token name
  for:
  - notes
- id: impl-name
  call: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  fn: name()(string)
  is: ''
  says: the implementation holds no token name of its own
  for:
  - notes
- id: impl-supply
  call: '0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation holds no supply of its own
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
- who: r-9c457016, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author a-9c457016 + refuter r-9c457016 agree: live ElUSD proxy, permit ECDSA-only, approve direct,
    upgrade admin-only'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the live ElUSD proxy runs the implementation, permit recovers with ECDSA only, approve is the direct twin, and the token is initialized and unpaused with its supply."
  claims: "60f9276720e5545bad160ce6e4b176f86994976994fcb9a46f4989ecb03c5384"
related: []
---

## What happens

Elara Staging USD is an ERC-20 token; this proxy runs the ElUSD implementation. Permit sets an allowance from the holder's ECDSA signature, which must recover to the holder. A holder whose account takes real code loses permit; approve by direct call works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29#code) recovers the signer with ECDSA, requires it to equal the holder, then sets the allowance; no branch asks the holder's account.
- [approve](https://etherscan.io/address/0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29#code) sets the caller's own allowance with no signature.
- [the proxy](https://etherscan.io/address/0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c#code) runs that code, is initialized and not paused, with 3,113,777,060,908,620,784 base units issued.

## Reviewer notes

### Mechanism

The address is a 163-byte ERC-1967 proxy; its implementation slot holds 0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29 (ElUSD), so every call below runs that code in the proxy's storage. ElUSD.initialize (contracts/token/ElUSD.sol lines 57-61) sets the name and the permit domain. ERC20PermitUpgradeable.permit (lines 47-70) checks the deadline, consumes the owner's nonce, hashes the EIP-712 struct, recovers the signer with ECDSA.recover (line 64) and reverts unless the recovered address is owner (lines 65-67), then calls _approve (line 69). ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 148). No branch calls the owner's account or isValidSignature, and neither selector is in the runtime code. ERC20Upgradeable.approve (lines 143-147) calls _approve for msg.sender with no signature, so the same allowance stays open by a direct call. The recovery forwards all gas, so no fixed gas amount breaks it. Upgrades go through UUPS upgradeToAndCall, and _authorizeUpgrade is restricted to the access manager that authority() returns (ElaraBase.sol line 108). At the block the proxy reads name Elara Staging USD, is not paused, and has a supply of 3,113,777,060,908,620,784 base units; initialize reverts with 0xf92ee8a9, so this proxy is the initialized token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a holder with code: neither isValidSignature selector is in the implementation's runtime code, and permit has no such branch (ERC20PermitUpgradeable lines 64-69).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas, so the new price cannot make this recovery fail by itself.
- Ruled out: an unused or uninitialized address: this is the proxy in use, initialized (initialize reverts with 0xf92ee8a9) with a name and a supply read through it; the implementation 0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29 is the code behind it, with no name and no supply of its own.
- Ruled out: a closed path: paused() is false at the block and permit is in the runtime code.
- Ruled out: a signature another party already holds and acts on later: a permit takes effect in the same call that presents it, and the holder can reset the allowance by calling approve.
- Ruled out: another signed entry point: permit is the only function of the verified source that recovers a signature; mint, burn, block, pause and upgrade are restricted to the access manager.
- Ruled out: a break by the change itself with nobody migrating: no fixed gas amount, and no signature that another party checks later on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
