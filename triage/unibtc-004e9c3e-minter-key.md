---
id: unibtc-004e9c3e-minter-key
format: 2
title: uniBTC mints for one role a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: A forged holder of uniBTC's mint role mints unbacked tokens without a cap; the admin Safe can re-role or upgrade.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-12
block: 26614000
contract:
  address: "0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568"
  name: "uniBTC"
  project: bedrock
  label:
  code: verified
  code_url: https://etherscan.io/address/0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568#code
  proxy_of: "0xe0e6a124d500be28bbdc47e6123e68b23b039cad"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x029e4fbdaa31de075dd74b2238222a08233978f6"
value:
  usd: 63684113
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Give the mint role to a contract that verifies post-quantum signatures, through the admin that holds the role.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-role
  source: '0xe0e6a124d500be28bbdc47e6123e68b23b039cad'
  file: contracts/uniBTC.sol
  lines: [42, 43]
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {
  says: mint is open only to MINTER_ROLE and its body is one _mint call
  for: [what, evidence-1]
- id: mint-body
  source: '0xe0e6a124d500be28bbdc47e6123e68b23b039cad'
  file: contracts/uniBTC.sol
  line: 43
  has: _mint(to, amount);
  says: the mint body has no cap, pause or end flag
  for: [what, justification]
- id: role-constant
  source: '0xe0e6a124d500be28bbdc47e6123e68b23b039cad'
  file: contracts/uniBTC.sol
  line: 11
  has: bytes32 public constant MINTER_ROLE = keccak256("MINTER_ROLE");
  says: the mint role is MINTER_ROLE
  for: [what]
- id: role-granted
  source: '0xe0e6a124d500be28bbdc47e6123e68b23b039cad'
  file: contracts/uniBTC.sol
  line: 28
  has: _grantRole(MINTER_ROLE, minter);
  says: the initializer grants the mint role to the minter it is given
  for: [what, justification]
- id: grant-role
  source: '0xe0e6a124d500be28bbdc47e6123e68b23b039cad'
  file: lib/OpenZeppelin/openzeppelin-contracts-upgradeable@4.8.3/contracts/access/AccessControlUpgradeable.sol
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin, DEFAULT_ADMIN_ROLE, alone grants the mint role
  for: [action, justification]
- id: proxy-admin
  call: '0x029e4fbdaa31de075dd74b2238222a08233978f6'
  fn: owner()(address)
  is: '0xc9da980ffabbe2bbe15d4734fdae5761b86b5fc3'
  says: the proxy admin's owner is 0xc9da980f
  for: [action, justification]
- id: proxy-admin-safe
  call: '0xc9da980ffabbe2bbe15d4734fdae5761b86b5fc3'
  fn: getThreshold()(uint256)
  is: '3'
  says: the proxy admin's owner is a Safe that needs three of its owners to upgrade
  for: [justification, action]
- id: supply
  call: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  fn: totalSupply()(uint256)
  is: '133383152453'
  says: 1,333.83152453 uniBTC are outstanding, the supply a forged mint dilutes
  for: [evidence-3, what]
- id: decimals
  call: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  fn: decimals()(uint8)
  is: '8'
  says: the token has 8 decimals, so the raw supply is 1,333.83152453 tokens
  for: [notes, evidence-3]
- id: btc-price
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000070000000000006c6e00000000000000000000000000000000000000000000000000000457a7d69f72000000000000000000000000000000000000000000000000000000006b1d2c59000000000000000000000000000000000000000000000000000000006b1d2c6b0000000000000000000000000000000000000000000000070000000000006c6e'
  says: BTC/USD is $47,745.25 at the block, the price the supply is valued at
  for: [justification, notes]
- id: team
  ref: 'https://github.com/Bedrock-Technology/uniBTC/blob/81a1d2fed7c7282d2b07be9c99b6ebb919487ebb/contracts/contracts/uniBTC.sol'
  says: Bedrock's own repository holds this contract's source
  for: [project]
sources:
- who: "skylenet:T-01a26a97-2c6f-7080-a150-76f0457e366f, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

uniBTC mints only for an account holding its mint role, which the token's admin grants; the proxy admin can also replace the code. A quantum attacker who derives a role holder's key mints unbacked uniBTC and dilutes every holder. Changing either takes the admin Safe.

## Evidence

- [mint](https://etherscan.io/address/0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568#code) is open only to MINTER_ROLE, and its body is one _mint with no cap.
- [The proxy admin](https://etherscan.io/address/0x029e4fbdaa31de075dd74b2238222a08233978f6) is a ProxyAdmin whose owner is a Safe that needs three owners.
- [uniBTC](https://etherscan.io/token/0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568) has 1,333.83 tokens outstanding, about $63.7M at the block's BTC price: an upper bound, not funds held.

## Reviewer notes

### Mechanism

uniBTC is a TransparentUpgradeableProxy at 0x004e9c3e; its implementation is 0xe0e6a124 (verified contracts/uniBTC.sol). `mint` (lines 42-43) is `onlyRole(MINTER_ROLE)` and one `_mint` with no cap. `MINTER_ROLE` is keccak256("MINTER_ROLE") (line 11), and the initializer granted it to the `minter` argument (line 28) along with DEFAULT_ADMIN_ROLE to `defaultAdmin` (line 27). `grantRole` (OpenZeppelin AccessControlUpgradeable line 150) is the only way to add a minter, and it is reserved to the role's admin. The implementation can also be replaced: the proxy admin is a ProxyAdmin at 0x029e4fbd whose owner is 0xc9da980f, a Safe with threshold 3. This AccessControl is the plain variant, without enumeration, so which accounts hold MINTER_ROLE and DEFAULT_ADMIN_ROLE today cannot be read from the contract; the role is live if the initializer's minter still holds it, and the token's supply shows the path has been used.

### Checks

Read at block 26,614,000: the implementation's verified source (contracts/uniBTC.sol and the OpenZeppelin AccessControlUpgradeable), `owner()` on the proxy admin and `getThreshold()` on its owner, `totalSupply()`, `decimals()` and the Chainlink BTC/USD feed. Ruled out: a cap or pause in the mint body, and a role enumeration getter that would name the holders.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26614000; judgment written from the verified source and the reads above.

### Questions

- Which accounts hold MINTER_ROLE and DEFAULT_ADMIN_ROLE today? The token uses AccessControl without enumeration, and no mint appeared in the 3,000 blocks to the block.
