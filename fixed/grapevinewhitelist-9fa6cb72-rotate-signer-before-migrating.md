---
id: grapevinewhitelist-9fa6cb72-rotate-signer-before-migrating
format: 2
title: Grapevine whitelist bouncer key must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A bouncer signature stops counting once that account takes real code; the owner can replace the bouncer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  name: GrapevineWhitelist
  code: verified
  code_url: https://etherscan.io/address/0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee#code
  copies: 2
  family: 182320c02c508536bb96f346b53d5a2d
  upgradeable: 'no'
  admin: '0x8c59f844042ff2aca6ef05706b257fcace717c41'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new bouncer with addBouncer and remove the old one with removeBouncer before that account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  file: GrapevineWhitelist.sol
  lines:
  - 399
  - 408
  has: address signer = hash .toEthSignedMessageHash() .recover(_sig); return hasRole(signer, ROLE_BOUNCER);
  says: the recovered signer is checked against the bouncer role
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  file: GrapevineWhitelist.sol
  line: 407
  has: return hasRole(signer, ROLE_BOUNCER);
  says: the signer must hold the bouncer role
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  file: GrapevineWhitelist.sol
  line: 79
  has: return ecrecover(hash, v, r, s);
  says: ECRecovery calls the ecrecover precompile directly
  for:
  - what
- id: handler
  source: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  file: GrapevineWhitelist.sol
  lines:
  - 478
  - 489
  has: function handleOffchainWhitelisted(address _addr, bytes _sig) external onlyOwnerOrCrowdsale returns (bool)
  says: off-chain whitelisting is callable only by the owner or crowdsale
  for:
  - what
- id: direct
  source: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  file: GrapevineWhitelist.sol
  lines:
  - 497
  - 500
  has: function addAddressToWhitelist(address _beneficiary) public onlyOwnerOrCrowdsale
  says: the owner or crowdsale can whitelist an address without a signature
  for:
  - what
- id: rotate-add
  source: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  file: GrapevineWhitelist.sol
  lines:
  - 360
  - 365
  has: function addBouncer(address _bouncer) onlyOwner public { require(_bouncer != address(0)); addRole(_bouncer,
    ROLE_BOUNCER);
  says: the owner can add a bouncer to the role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-remove
  source: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  file: GrapevineWhitelist.sol
  lines:
  - 371
  - 377
  has: function removeBouncer(address _bouncer) onlyOwner public { require(_bouncer != address(0)); removeRole(_bouncer,
    ROLE_BOUNCER); }
  says: the owner can remove a bouncer from the role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  fn: owner()(address)
  is: '0x8c59f844042ff2aca6ef05706b257fcace717c41'
  says: the owner at the block is 0x8c59f844042ff2aca6ef05706b257fcace717c41
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-live
  code: '0x8c59f844042ff2aca6ef05706b257fcace717c41'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x8c59f844042ff2aca6ef05706b257fcace717c41'
  is: 134
  says: the owner has sent 134 transactions, so it is active
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bouncer-role
  call: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  fn: hasRole(address,string)(bool)
  args:
  - '0xa9d5a177003a462ebb0bd6f2e9f9f3632ed0c3c9'
  - bouncer
  is: true
  says: the constructor-added bouncer holds the bouncer role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bouncer-eoa
  code: '0xa9d5a177003a462ebb0bd6f2e9f9f3632ed0c3c9'
  is: empty
  says: the bouncer account has no code
  for:
  - evidence-3
  - what
- id: bouncer-nonce
  nonce: '0xa9d5a177003a462ebb0bd6f2e9f9f3632ed0c3c9'
  is: 0
  says: the bouncer has never sent a transaction
  for:
  - notes
- id: no1271
  bytecode: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: handler-live
  call: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  fn: handleOffchainWhitelisted(address,bytes)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  from: '0x8c59f844042ff2aca6ef05706b257fcace717c41'
  is: false
  says: the owner can call the off-chain whitelisting function
  for:
  - what
- id: whitelist-fresh
  call: '0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee'
  fn: whitelist(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: false
  says: the test address is not yet whitelisted at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9fa6cb72, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): GrapevineWhitelist''s bouncer signature path
    recovers with ecrecover and checks the bouncer role; only the live owner (EOA, nonce 134) can add or remove
    bouncers (addBouncer/removeBouncer). At block 26,438,999 the bouncer 0xa9d5a177... holds ROLE_BOUNCER with no
    code, no ERC-1271 selector exists, the bouncer cannot call handleOffchainWhitelisted directly, and the contract
    holds no ETH. A bouncer account taking real code stops recovering until replaced, a 7702 delegation keeps working.
    Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: bouncer signature recovers ecrecover against ROLE_BOUNCER; owner-only addBouncer/removeBouncer rotate; bouncer code-less and owner live; no ERC-1271."
  claims: "7116e428969749b10c27b71c5138cef539f73fdd6094155e55da62284bdb0f3e"
related: []
---

## What happens

The owner or crowdsale whitelists addresses directly or by an ECDSA signature from a bouncer. A bouncer with real code stops being recovered, so its signature fails until the owner rotates the key; a 7702 delegation works. The path is live: the owner is active and a no-code bouncer holds the role.

## Evidence

- [GrapevineWhitelist.sol](https://etherscan.io/address/0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee#code) recovers the signer with ecrecover and checks the bouncer role (lines 399-408).
- [addBouncer and removeBouncer](https://etherscan.io/address/0x9fa6cb72782de85c5ec9d567cbf4fc4c1e1941ee#code) are owner-only and write the bouncer role (lines 360-377).
- The [bouncer](https://etherscan.io/address/0xa9d5a177003a462ebb0bd6f2e9f9f3632ed0c3c9) holding the role has no code; the [owner](https://etherscan.io/address/0x8c59f844042ff2aca6ef05706b257fcace717c41) has no code and 134 transactions.

## Reviewer notes

### Mechanism

handleOffchainWhitelisted (GrapevineWhitelist.sol lines 478-489) is onlyOwnerOrCrowdsale; for an address not yet whitelisted it calls isValidSignature(_addr, _sig). That hashes address(this) and _addr, prefixes the eth-signed message and recovers the signer with ECRecovery.recover, which calls ecrecover directly (lines 45-79, 383-407). The recovered address must hold ROLE_BOUNCER ("bouncer") in RBAC's role mapping; no ERC-1271 call is made. The owner can add or remove a bouncer with addBouncer/removeBouncer (lines 360-377), both onlyOwner. At the block the owner is 0x8c59f844042ff2aca6ef05706b257fcace717c41 (no code, nonce 134); the constructor-added bouncer 0xa9d5a177003a462ebb0bd6f2e9f9f3632ed0c3c9 holds the role, has no code and nonce 0 (presumed live). The signed path is live: a call from the owner returns false for a fresh address with an empty signature. The owner can also whitelist directly with addAddressToWhitelist. Under EIP-8151 a recovered account with real code returns nothing, so hasRole(0, "bouncer") is false and the signature is refused until the owner rotates the bouncer; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: isValidDataHash uses ECRecovery.recover, which calls ecrecover directly; the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: Direct path: the owner or crowdsale can call addAddressToWhitelist without a signature, so whitelisting does not stop entirely; the notice is that the bouncer's off-chain signature stops counting.
- Ruled out: Key state: the constructor-added bouncer holds ROLE_BOUNCER at the block and has no code; the owner has no code and nonce 134, so the owner-only setters are callable.
- Ruled out: No fixed gas amount: ECRecovery forwards all gas to ecrecover (line 79); nothing fails with nobody migrating.
- Ruled out: Not a later recheck: the signature is checked in the same call that whitelists the address, not a signature another party relied on earlier.
- Ruled out: This address runs its own code and is not a proxy; the row lists two copies of this code, and only this address is covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
