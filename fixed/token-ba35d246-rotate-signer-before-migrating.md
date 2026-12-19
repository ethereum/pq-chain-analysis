---
id: token-ba35d246-rotate-signer-before-migrating
format: 2
title: Coupon minting stops if a minter account takes real code
status: candidate
severity: INFORMATIONAL
justification: A minter whose account takes real code stops counting; the role admin can replace its key with grantRole
  and revokeRole.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xba35d2468497b6c6444203ca008895d9a43c3ca1#code
  copies: 2
  family: fb4803d8411c836e93095aefbe3706f2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate any minter key with grantRole to a new key and revokeRole on the old before that account takes real
  code.
evidence_level: source
checks:
- id: ecrecover1
  source: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  file: undefined/Token.sol
  line: 28
  has: address signer1 = ecrecover(_hashedMessage, _v, _r, _s);
  says: useCoupon recovers the first signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role1
  source: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  file: undefined/Token.sol
  line: 29
  has: require(hasRole(MINTER1_ROLE, signer1), "signer1 not minter1");
  says: the first recovered address must hold MINTER1_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover2
  source: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  file: undefined/Token.sol
  line: 30
  has: address signer2 = ecrecover(_hashedMessage, _v2, _r2, _s2);
  says: useCoupon recovers a second signer with ecrecover
  for:
  - evidence-1
  - what
- id: role2
  source: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  file: undefined/Token.sol
  line: 31
  has: require(hasRole(MINTER2_ROLE, signer2), "signer2 not minter2");
  says: the second recovered address must hold MINTER2_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  file: undefined/Token.sol
  line: 32
  has: require(signer1!=signer2,"same signer for both signatures");
  says: the two recovered signers must be different addresses
  for:
  - notes
- id: mint
  source: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  file: undefined/Token.sol
  lines:
  - 36
  - 37
  has: _mint(_addresses[i],_values[i]);
  says: after the role checks pass, the call mints the listed amounts
  for:
  - what
- id: grant
  source: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 144
  - 145
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole gives a role to a new account, callable only by the role's admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 159
  - 160
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: revokeRole removes a role from an account, callable only by the role's admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole1
  call: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5d5ef7449d697b85ce2b220c7b3f87cec7a19aebfd5fb3c2a5d32b9b6e16631d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE is the admin of MINTER1_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole2
  call: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7337b83769ac7fb1cf417cf2da84e68068bbdf50367d0d886e0ff7f88b8752b2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE is the admin of MINTER2_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8d329df90bc026d867e2cfbdfbe7aa33ede8a1f6'
  is: true
  says: the deployer account holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x8d329df90bc026d867e2cfbdfbe7aa33ede8a1f6'
  is: empty
  says: the role admin account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  fn: totalSupply()(uint256)
  is: 3000000000000000000000000000
  says: the token's total supply at the block is non-zero
  for:
  - evidence-3
- id: minttx
  tx: '0x3e1a9e431c8d8cfa3dc9d4d3d7bb2830b6e43bafa7b63e27d9bf249eddd09982'
  to: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  ok: true
  says: the mint transaction called the token and succeeded
  for:
  - evidence-3
- id: mintlogs1
  logs: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 15968556
  to: 15968556
  count: 2
  has: 33b2e3c9fd0803ce8000000
  says: block 15,968,556 emitted two mints, one for 1e27 raw units
  for:
  - evidence-3
- id: mintlogs2
  logs: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 15968556
  to: 15968556
  count: 2
  has: 6765c793fa10079d0000000
  says: the other mint in that block was for 2e27 raw units
  for:
  - evidence-3
- id: bal-admin
  call: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d329df90bc026d867e2cfbdfbe7aa33ede8a1f6'
  is: 1000000000000000000000000000
  says: the deployer holds one third of the supply at the block
  for:
  - evidence-3
- id: bal-other
  call: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66e039f1a898f715eae3c9238f4728814336e612'
  is: 2000000000000000000000000000
  says: the other mint recipient holds two thirds of the supply at the block
  for:
  - evidence-3
- id: grant-m1
  logs: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x5d5ef7449d697b85ce2b220c7b3f87cec7a19aebfd5fb3c2a5d32b9b6e16631d'
  from: 15968302
  to: 15970301
  count: 1
  has: 7d5244525e125932abc26b51ce7d271a1603c70f
  says: MINTER1_ROLE was granted once in the window after deployment, to 0x7d52...c70f
  for:
  - what
- id: grant-m2
  logs: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x7337b83769ac7fb1cf417cf2da84e68068bbdf50367d0d886e0ff7f88b8752b2'
  from: 15968302
  to: 15970301
  count: 1
  has: 7d84bdb9dca9ff849a34bca4ec9964873d4cad0c
  says: MINTER2_ROLE was granted once in the window after deployment, to 0x7d84...ad0c
  for:
  - what
- id: revoke-m1
  logs: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  topics:
  - '0x5d5ef7449d697b85ce2b220c7b3f87cec7a19aebfd5fb3c2a5d32b9b6e16631d'
  from: 15968302
  to: 15970301
  count: 1
  has: 7d5244525e125932abc26b51ce7d271a1603c70f
  says: MINTER1_ROLE was revoked once in the same window
  for:
  - what
- id: revoke-m2
  logs: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  topics:
  - '0x7337b83769ac7fb1cf417cf2da84e68068bbdf50367d0d886e0ff7f88b8752b2'
  from: 15968302
  to: 15970301
  count: 1
  has: 7d84bdb9dca9ff849a34bca4ec9964873d4cad0c
  says: MINTER2_ROLE was revoked once in the same window
  for:
  - what
- id: old-m1
  call: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5d5ef7449d697b85ce2b220c7b3f87cec7a19aebfd5fb3c2a5d32b9b6e16631d'
  - '0x7d5244525e125932abc26b51ce7d271a1603c70f'
  is: false
  says: 0x7d52...c70f does not hold MINTER1_ROLE at the block
  for:
  - what
- id: old-m2
  call: '0xba35d2468497b6c6444203ca008895d9a43c3ca1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7337b83769ac7fb1cf417cf2da84e68068bbdf50367d0d886e0ff7f88b8752b2'
  - '0x7d84bdb9dca9ff849a34bca4ec9964873d4cad0c'
  is: false
  says: 0x7d84...ad0c does not hold MINTER2_ROLE at the block
  for:
  - what
- id: nonce-later
  nonce: '0x8d329df90bc026d867e2cfbdfbe7aa33ede8a1f6'
  at: 15968802
  is: 5
  says: the admin account had sent five transactions by block 15,968,802
  for:
  - notes
- id: nonce-now
  nonce: '0x8d329df90bc026d867e2cfbdfbe7aa33ede8a1f6'
  is: 11
  says: the admin account has sent eleven transactions by the block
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
- who: r-ba35d246, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice), candidate with one open question: Token''s
    useCoupon recovers two ECDSA signatures from holders of MINTER1_ROLE and MINTER2_ROLE; the deployer admin holds
    DEFAULT_ADMIN_ROLE (no code, nonce 11) and can grantRole and revokeRole; the two addresses given the minter
    roles at setup were later revoked. At block 26,438,999 the whole 3e27 supply was minted in one transaction and
    is held by the deployer (1e27) and 0x66e0...e612 (2e27); one other address runs this code. Whether any address
    holds the minter roles at the block is open: event logs are needed, and later grants cannot be ruled out. A
    minter account taking real code stops recovering until replaced; an EIP-7702 delegation keeps working. Refuter
    agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show useCoupon recovers two ecrecover signers with MINTER1/2 roles; admin live can grant/revoke; setup minters revoked; role holders open question noted."
  claims: "d3e717a556267d4367a5a9dae94e84e5d46e14696196d8d1d43ca9e0fca006c5"
related: []
---

## What happens

The token mints through useCoupon, which recovers two ECDSA signatures from minter-role holders. A minter whose account takes real code stops recovering, so coupons fail until its role is replaced; an EIP-7702 delegation still works. Both addresses given the minter roles at setup were later revoked.

## Evidence

- The [verified source](https://etherscan.io/address/0xba35d2468497b6c6444203ca008895d9a43c3ca1#code) recovers both signatures with ecrecover and requires the recovered addresses to hold MINTER1_ROLE and MINTER2_ROLE.
- The [same source](https://etherscan.io/address/0xba35d2468497b6c6444203ca008895d9a43c3ca1#code) lets the role admin replace a key with grantRole and revokeRole; the deployer holds that admin role and has no code.
- The [mint transaction](https://etherscan.io/tx/0x3e1a9e431c8d8cfa3dc9d4d3d7bb2830b6e43bafa7b63e27d9bf249eddd09982) minted the whole supply to two accounts, which still hold it at the block.

## Reviewer notes

### Mechanism

`useCoupon` (Token.sol lines 24-39) recovers signer1 and signer2 with `ecrecover` (lines 28, 30), requires `hasRole(MINTER1_ROLE, signer1)` and `hasRole(MINTER2_ROLE, signer2)` (lines 29, 31) and that they differ (line 32), checks the hash binds networkId, this address, addresses, values and stamp, marks the coupon used and mints (lines 34-37). `hasRole` reads `_roles[role].members[account]` (AccessControl.sol lines 84-85). `getRoleAdmin` returns DEFAULT_ADMIN_ROLE for both roles; the constructor gave it to the deployer 0x8d329df90bc026d867e2cfbdfbe7aa33ede8a1f6 (Token.sol line 21), which still holds it at the block and has no code. `grantRole` and `revokeRole` (AccessControl.sol lines 144-145, 159-160) let that admin replace a minter key. Under EIP-8151 `ecrecover` returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so a minter whose account takes real code makes the role check read address(0) and `useCoupon` reverts until the role is moved. The role holders at the block are not established: the two addresses granted the roles in blocks 15,968,350/354 were revoked in blocks 15,968,675/801, and the admin's nonce rose from 5 at block 15,968,802 to 11 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no ERC-1271 path: useCoupon calls ecrecover directly and never asks the signer account (Token.sol lines 28-31).
- Ruled out: no fixed gas amount: both ecrecover calls forward all remaining gas (GAS then STATICCALL to 0x01 in the runtime code).
- Ruled out: not a signature re-checked after another party relied on it: useCoupon checks both and mints in the same call (Token.sol lines 24-38).
- Ruled out: no direct call doing the same: useCoupon is the only function in Token.sol that calls _mint (line 37); burnTo only burns (lines 45-48).
- Ruled out: the two addresses granted the minter roles just after deployment had them revoked in blocks 15,968,675 and 15,968,801, and hasRole is false for both at the block; whether anyone holds them at the block needs the role events (question).
- Ruled out: the role admin is live: the deployer 0x8d32...a1f6 still holds DEFAULT_ADMIN_ROLE at the block and has no code, so it can call grantRole and revokeRole.
- Ruled out: the address is in use: the whole supply was minted in block 15,968,556 and is held by two accounts at the block; one other address runs the same code (copies 2) and is its own row.

### Questions

- Do any addresses hold MINTER1_ROLE or MINTER2_ROLE at block 26,438,999? Event logs are needed: the two addresses granted the roles at setup had them revoked in blocks 15,968,675 and 15,968,801, and the admin's nonce rose from 5 at block 15,968,802 to 11 at the block, so later grants cannot be ruled out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
