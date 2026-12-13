---
id: basetoken-c98a910e-minter-key
format: 2
title: Wrapped ILCOIN mints from one owner EOA a quantum attacker could forge
status: confirmed
severity: LOW
justification: One owner key holds the mint and the role admin and can move the mint in one transaction; the token cannot be upgraded.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc98a910ede52e7d5308525845f19e17470dbccf7"
  name: "BaseToken"
  project: ilcoin
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc98a910ede52e7d5308525845f19e17470dbccf7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x365eec11cd58e124e7437adf068935806e3e6aa2"
value:
  whose: mixed
activity:
  txs_90d:
  last:
impact: funds-loss
action: The owner grants MINTER_ROLE to a contract that verifies post-quantum signatures and revokes its own, in two transactions.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-role
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  lines: [1995, 1997]
  has: function mint(address to, uint256 value) public canMint onlyMinter {
  says: mint is limited to MINTER_ROLE and to the open-minting window
  for: [what, justification, evidence-1]
- id: only-minter
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  lines: [1878, 1881]
  has: 'require(hasRole(MINTER_ROLE, _msgSender()), "Roles: caller does not have the MINTER role");'
  says: only MINTER_ROLE can call mint
  for: [what, justification]
- id: roles
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  lines: [1872, 1876]
  has: _setupRole(MINTER_ROLE, _msgSender());
  says: the constructor gives the deployer the admin and minter roles
  for: [what, justification]
- id: can-mint
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  lines: [1919, 1922]
  has: 'require(!_mintingFinished, "ERC20Base: minting is finished");'
  says: minting is open until the finish flag is set
  for: [what, justification]
- id: owner
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: owner()(address)
  is: '0x365eec11cd58e124e7437adf068935806e3e6aa2'
  says: the owner is 0x365eec11cd58e124e7437adf068935806e3e6aa2
  for: [what, justification, evidence-2, action]
- id: owner-eoa
  code: '0x365eec11cd58e124e7437adf068935806e3e6aa2'
  is: empty
  says: the owner has no code
  for: [what, justification, evidence-2]
- id: minter-role-owner
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9', '0x365eec11cd58e124e7437adf068935806e3e6aa2']
  is: true
  says: the owner holds MINTER_ROLE
  for: [what, justification]
- id: admin-role-owner
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x365eec11cd58e124e7437adf068935806e3e6aa2']
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE and can grant or revoke roles
  for: [action, justification]
- id: cap
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: cap()(uint256)
  is: '250000000000000000'
  says: the supply cap is 2,500,000,000 WILC
  for: [justification, notes]
- id: supply
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: totalSupply()(uint256)
  is: '240500000000000000'
  says: 2,405,000,000 WILC are outstanding
  for: [evidence-3, what]
- id: minting
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: mintingFinished()(bool)
  is: false
  says: minting is still open at the block
  for: [what, justification]
- id: name
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: name()(string)
  is: 'Wrapped ILCOIN'
  says: the token's on-chain name is Wrapped ILCOIN
  for: [project]
- id: no-impl
  storage: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, notes]
- id: no-upgrade
  selector: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: upgradeTo(address)
  absent: true
  says: the token has no upgradeTo function
  for: [upgradeable, action]
- id: decimals
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: decimals()(uint8)
  is: 8
  says: WILC has 8 decimals
  for: [what, notes]
- id: minter-admin
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ['0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9']
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of MINTER_ROLE is DEFAULT_ADMIN_ROLE, which the owner holds
  for: [justification, action, notes]
- id: grant
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  line: 1780
  has: 'require(hasRole(_roles[role].adminRole, _msgSender()), "AccessControl: sender must be an admin to grant");'
  says: a role's admin grants the role in one call, with no delay
  for: [justification, action, notes]
- id: revoke
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  line: 1795
  has: 'require(hasRole(_roles[role].adminRole, _msgSender()), "AccessControl: sender must be an admin to revoke");'
  says: and revokes it in one call
  for: [justification, action, notes]
- id: owner-nonce
  nonce: '0x365eec11cd58e124e7437adf068935806e3e6aa2'
  min: 1
  says: the owner key has sent transactions, so its public key is on chain
  for: [what, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every check passed: mint is canMint onlyMinter (BaseToken.sol:1995), cap enforced at line 773, EOA owner holds MINTER and admin roles, 95M headroom, grant/revoke are single calls, LOW per step 3."
  claims: "458db586d9275b46df615c0c9ae36c3e5c1487938a76055f68b21459a46ec503"
related: []
---

## What happens

Wrapped ILCOIN mints through MINTER_ROLE. One owner key, with no code, holds MINTER_ROLE and DEFAULT_ADMIN_ROLE; 2,405,000,000 of the 2,500,000,000 cap exist. A quantum attacker deriving it mints the other 95,000,000 and can grant the role. The owner moves the mint in one transaction.

## Evidence

- [mint](https://etherscan.io/address/0xc98a910ede52e7d5308525845f19e17470dbccf7#code) is `canMint onlyMinter`, and minting is not finished.
- [The owner](https://etherscan.io/address/0xc98a910ede52e7d5308525845f19e17470dbccf7) is 0x365eec11cd58e124e7437adf068935806e3e6aa2, an account with no code that holds both roles.
- [WILC](https://etherscan.io/token/0xc98a910ede52e7d5308525845f19e17470dbccf7) has 2,405,000,000 tokens outstanding.

## Reviewer notes

### Mechanism

Wrapped ILCOIN is a plain ERC20 at 0xc98a910e. mint(to,value) (BaseToken lines 1995-1997) carries canMint, which reads _mintingFinished (lines 1919-1922), and onlyMinter, which requires MINTER_ROLE (lines 1878-1881). The constructor gives DEFAULT_ADMIN_ROLE, MINTER_ROLE and OPERATOR_ROLE to the deployer (lines 1872-1876). owner() at the block is 0x365eec11cd58e124e7437adf068935806e3e6aa2, an account with no code, and it holds MINTER_ROLE and DEFAULT_ADMIN_ROLE. The ERC20Capped check caps the supply at 2.5B (cap() 250,000,000,000,000,000 at 8 decimals), of which 2.405B is outstanding, so the key can mint 95M more and grant the role to others. The token is not a proxy and has no upgrade function; the fix is a role change to a post-quantum verifier and a new owner.

### Checks

- Header facts read at block 26,590,000: no proxy, no upgrade function, owner 0x365eec11, name BaseToken.
- Ruled out: a contract owner. owner() answers 0x365eec11 and eth_getCode there is empty at the block.
- Ruled out: a closed or unlimited mint. mintingFinished() is false and the cap leaves 95M of headroom.
- Value left empty: no price of WILC at the block was found (the Chainlink list has none, and CoinGecko and CoinLore give none for 2026-12-09), so no amount is stated.
- Rated LOW by rubric step 3 (ruling on #1838): the owner, one known operator, moves the mint with a role grant and revoke (grant, revoke checks), in one transaction each, with no timelock (the owner has no code). The key has sent 3,621 transactions at the block (owner-nonce).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the owner and role calls, the cap and the supply.
- 2026-12-11: #1862: second reading: rated LOW by rubric step 3 (ruling on #1838), the grant and revoke path and the key's public exposure backed by checks; the value dropped (no price at the block).
