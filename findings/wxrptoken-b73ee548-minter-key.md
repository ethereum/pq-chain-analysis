---
id: wxrptoken-b73ee548-minter-key
format: 2
title: Wrapped XRP mints from one minter EOA a quantum attacker could forge
status: confirmed
severity: LOW
justification: One EOA minter minted in the window; the role admin key moves the mint in one transaction and also owns the proxy admin.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb73ee5488647a6302ebf5fee8af3152f6960ae4c"
  name: "WXRPToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb73ee5488647a6302ebf5fee8af3152f6960ae4c#code
  proxy_of: "0x76dcd8d3ef025b7f394316220b79d5eeff51b347"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x17a0ec56e0ddbc6a09b3f889635e840a000f4176"
value:
  usd: 39355192
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: The role admin revokes the EOA minter and grants MINTER_ROLE to a contract that verifies post-quantum signatures, then moves its own role.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-role
  source: '0x76dcd8d3ef025b7f394316220b79d5eeff51b347'
  file: contracts/WXRPToken.sol
  lines: [107, 109]
  has: 'function mint(address _to, uint256 _amount) public virtual onlyRole(MINTER_ROLE) returns (bool success) {'
  says: mint is limited to MINTER_ROLE
  for: [what, justification, evidence-1]
- id: minter-role
  source: '0x76dcd8d3ef025b7f394316220b79d5eeff51b347'
  file: contracts/WXRPToken.sol
  line: 18
  has: bytes32 public constant MINTER_ROLE = keccak256("MINTER_ROLE");
  says: MINTER_ROLE is a stored role
  for: [what, evidence-1]
- id: init
  source: '0x76dcd8d3ef025b7f394316220b79d5eeff51b347'
  file: contracts/WXRPToken.sol
  lines: [28, 34]
  has: _grantRole(DEFAULT_ADMIN_ROLE, _admin);
  says: initialization gives the admin role to the named admin
  for: [what, action]
- id: minter
  call: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6', '0xa4509dcc2e7bfa299070273243b96618d2aa6e7e']
  is: true
  says: 0xa4509dcc2e7bfa299070273243b96618d2aa6e7e holds MINTER_ROLE
  for: [what, justification, evidence-2]
- id: minter-eoa
  code: '0xa4509dcc2e7bfa299070273243b96618d2aa6e7e'
  is: empty
  says: the minter has no code
  for: [what, justification, evidence-2]
- id: admin
  call: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0xfa633b67b1d9371eba32cf3476f275d75c75ce77']
  is: true
  says: 0xfa633b67b1d9371eba32cf3476f275d75c75ce77 holds DEFAULT_ADMIN_ROLE
  for: [what, justification, action]
- id: admin-eoa
  code: '0xfa633b67b1d9371eba32cf3476f275d75c75ce77'
  is: empty
  says: the role admin has no code
  for: [what, justification, action]
- id: proxyadmin-owner
  call: '0x17a0ec56e0ddbc6a09b3f889635e840a000f4176'
  fn: owner()(address)
  is: '0xfa633b67b1d9371eba32cf3476f275d75c75ce77'
  says: the ProxyAdmin's owner is the same key
  for: [what, action, notes]
- id: supply
  call: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  fn: totalSupply()(uint256)
  is: '50000244993149'
  says: 50,000,244.993149 wXRP are outstanding
  for: [evidence-3, what]
- id: decimals
  call: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  fn: decimals()(uint8)
  is: 6
  says: wXRP has 6 decimals
  for: [notes]
- id: name
  call: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  fn: name()(string)
  is: 'Wrapped XRP'
  says: the token's on-chain name is Wrapped XRP
  for: [what]
- id: impl
  storage: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000076dcd8d3ef025b7f394316220b79d5eeff51b347'
  says: the implementation slot holds WXRPToken
  for: [proxy_of, what]
- id: admin-slot
  storage: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000017a0ec56e0ddbc6a09b3f889635e840a000f4176'
  says: the admin slot holds the ProxyAdmin
  for: [admin, notes]
- id: admin-code
  code: '0x17a0ec56e0ddbc6a09b3f889635e840a000f4176'
  is: contract
  says: the proxy admin is a contract
  for: [admin, notes]
- id: mint-tx
  tx: '0x25d067ecef600ef86d5ab053423e2ff5799f7f0e891a510bba6d2e27e62fccd5'
  to: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  ok: true
  says: a mint transaction to wXRP succeeded at block 26,174,759
  for: [evidence-2, what]
- id: mint-log
  logs: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x00000000000000000000000062c8d6dfbe348aa58fcd0c37370ff136a031b919']
  from: 26174759
  to: 26174759
  min: 1
  has: '2e935f6c40'
  says: 200,041 wXRP (200041000000 at 6 decimals) were minted to 0x62c8d6df in that block
  for: [evidence-2, what]
- id: minter-admin
  call: '0xb73ee5488647a6302ebf5fee8af3152f6960ae4c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6']
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of MINTER_ROLE is DEFAULT_ADMIN_ROLE, which 0xfa633b67 holds
  for: [justification, action, notes]
- id: grant
  source: '0x76dcd8d3ef025b7f394316220b79d5eeff51b347'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin grants the role in one call, with no delay
  for: [justification, action, notes]
- id: revoke
  source: '0x76dcd8d3ef025b7f394316220b79d5eeff51b347'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 157
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: and revokes it in one call
  for: [justification, action, notes]
- id: minter-nonce
  nonce: '0xa4509dcc2e7bfa299070273243b96618d2aa6e7e'
  min: 1
  says: the minter key has sent transactions, so its public key is on chain
  for: [what, justification, notes]
- id: admin-nonce
  nonce: '0xfa633b67b1d9371eba32cf3476f275d75c75ce77'
  min: 1
  says: and so has the role admin key
  for: [justification, notes]
sources:
- who: "skylenet:T-01a26390-9365-75ba-89e4-13210dced431, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is onlyRole(MINTER_ROLE) (WXRPToken.sol:107); EOA minter and EOA role admin confirmed; mint-log has 2e935f6c40 = 200,041 wXRP; supply and $39.4M match."
  claims: "30af4bcd364cde2040c66911db9d1e7657217f9900380b6a880ca750cae3c58a"
related: []
---

## What happens

Wrapped XRP mints through MINTER_ROLE. The minter is an EOA with no code and minted in the window; the role admin and the proxy admin's owner are also keys. A quantum attacker who derives the minter key mints wXRP without limit; the role admin key can move the mint in one transaction.

## Evidence

- [mint](https://etherscan.io/address/0x76dcd8d3ef025b7f394316220b79d5eeff51b347#code) is `onlyRole(MINTER_ROLE)`, and 0xa4509dcc2e7bfa299070273243b96618d2aa6e7e holds that role with no code.
- [This transaction](https://etherscan.io/tx/0x25d067ecef600ef86d5ab053423e2ff5799f7f0e891a510bba6d2e27e62fccd5) called the token directly and minted 200,041 wXRP.
- [wXRP](https://etherscan.io/token/0xb73ee5488647a6302ebf5fee8af3152f6960ae4c) has 50,000,244.993149 tokens outstanding, an upper bound of about $39.4M at the block's XRP price, not funds held.

## Reviewer notes

### Mechanism

Wrapped XRP is an OptimizedTransparentUpgradeableProxy at 0xb73ee548 whose implementation slot holds WXRPToken 0x76dcd8d3. mint(to,amount) (WXRPToken lines 107-109) is onlyRole(MINTER_ROLE), and initialize grants DEFAULT_ADMIN_ROLE to the named admin (lines 28-34). At the block, 0xa4509dcc2e7bfa299070273243b96618d2aa6e7e holds MINTER_ROLE and has no code; 0xfa633b67b1d9371eba32cf3476f275d75c75ce77 holds DEFAULT_ADMIN_ROLE and has no code, and it also owns the ProxyAdmin 0x17a0ec56, whose upgrade function can replace the implementation. The mint transaction 0x25d067ec called the token directly (tx.to is the proxy) and emitted a Transfer from the zero address to 0x62c8d6df. So one key mints without a cap and a second key grants roles and upgrades. A quantum attacker needs the minter's public key, which is known because the address has sent transactions.

### Checks

- Header facts read at block 26,590,000: proxy 0xb73ee548, implementation 0x76dcd8d3, admin 0x17a0ec56, upgradeable yes, name WXRPToken.
- Ruled out: a contract minter. hasRole(MINTER_ROLE, 0xa4509dcc) is true and eth_getCode there is empty at the block.
- Ruled out: a contract role admin. hasRole(DEFAULT_ADMIN_ROLE, 0xfa633b67) is true and eth_getCode there is empty; the ProxyAdmin's owner() is the same address.
- The value is a market cap: 50,000,244.993149 wXRP at about $0.7871 per XRP in the hour of the block (2026-12-09 03:19 UTC; CoinGecko hourly 0.7871 at 03:20, Binance XRP/USDT hour close 0.7874), about $39.4M; not re-run, the Chainlink list has no XRP feed here.
- Rated LOW by rubric step 3 (ruling on #1838): the role admin, one known operator, moves the mint with a role revoke and grant, one transaction each and no timelock (the key has no code); it also owns the ProxyAdmin, so it could instead upgrade the token. Both keys have sent transactions (minter-nonce, admin-nonce).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; found by the Xatu Transfer-from-zero pass and written from the verified source, the role calls and the mint transaction.
- 2026-12-11: #1862: second reading: rated LOW by rubric step 3 (ruling on #1838), the grant and revoke path and both keys' public exposure backed by checks; the value restated at the block's XRP price.
