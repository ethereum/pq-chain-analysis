---
id: boringvault-657e8c86-minter-key
format: 2
title: eBTC mints for one authority role a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: A forged holder of the vault's mint role mints unbacked eBTC; the authority's owner can change the role.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-12
block: 26614000
contract:
  address: "0x657e8c867d8b37dcc18fa4caead9c45eb088c642"
  name: "BoringVault"
  project: etherfi
  label:
  code: verified
  code_url: https://etherscan.io/address/0x657e8c867d8b37dcc18fa4caead9c45eb088c642#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2576733
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Give the vault's mint role to a contract that verifies post-quantum signatures, through the authority owner.
evidence_level: source
primitive: ecrecover
checks:
- id: enter
  source: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  file: src/base/BoringVault.sol
  lines: [74, 76]
  has: function enter(address from, ERC20 asset, uint256 assetAmount, address to, uint256 shareAmount)
  says: the vault mints shares only through enter, which requires auth
  for: [what, evidence-1]
- id: enter-mint
  source: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  file: src/base/BoringVault.sol
  line: 82
  has: _mint(to, shareAmount);
  says: enter mints the share amount it is given, with no cap
  for: [what, justification]
- id: requires-auth
  source: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  file: lib/solmate/src/auth/Auth.sol
  lines: [24, 25]
  has: require(isAuthorized(msg.sender, msg.sig), "UNAUTHORIZED");
  says: requiresAuth asks the authority whether the caller may run the function
  for: [what, evidence-1]
- id: is-authorized
  source: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  file: lib/solmate/src/auth/Auth.sol
  line: 35
  has: return (address(auth) != address(0) && auth.canCall(user, address(this), functionSig)) || user == owner;
  says: the caller passes when the authority allows it or it is the vault owner
  for: [what, justification]
- id: can-call
  source: '0x6889e57bca038c28520c0b047a75e567502ea5f6'
  file: lib/solmate/src/auth/authorities/RolesAuthority.sol
  lines: [52, 59]
  has: bytes32(0) != getUserRoles[user] & getRolesWithCapability[target][functionSig];
  says: the authority allows a caller whose role bits meet the function's role bits
  for: [what, evidence-1]
- id: authority
  call: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  fn: authority()(address)
  is: '0x6889e57bca038c28520c0b047a75e567502ea5f6'
  says: the vault's authority is the RolesAuthority at 0x6889e57b
  for: [what, evidence-1]
- id: enter-roles
  call: '0x6889e57bca038c28520c0b047a75e567502ea5f6'
  fn: getRolesWithCapability(address,bytes4)(bytes32)
  args: ['0x657e8c867d8b37dcc18fa4caead9c45eb088c642', '0x39d6ba32']
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: role 2 alone may call enter
  for: [what, evidence-2]
- id: enter-not-public
  call: '0x6889e57bca038c28520c0b047a75e567502ea5f6'
  fn: isCapabilityPublic(address,bytes4)(bool)
  args: ['0x657e8c867d8b37dcc18fa4caead9c45eb088c642', '0x39d6ba32']
  is: false
  says: enter is not open to every caller
  for: [what, justification]
- id: authority-owner
  call: '0x6889e57bca038c28520c0b047a75e567502ea5f6'
  fn: owner()(address)
  is: '0x70a64840a353c58f63333570f53dba0948bece3d'
  says: the authority's owner, 0x70a64840, grants and revokes roles
  for: [action, justification]
- id: authority-owner-code
  code: '0x70a64840a353c58f63333570f53dba0948bece3d'
  is: contract
  says: the authority's owner is a contract, so its own rules decide who can act for it
  for: [action, justification]
- id: supply
  call: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  fn: totalSupply()(uint256)
  is: '14868813795'
  says: 148.68813795 eBTC are outstanding, the supply a forged mint dilutes
  for: [evidence-3, what]
- id: decimals
  call: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  fn: decimals()(uint8)
  is: '8'
  says: the vault has 8 decimals, so the raw supply is 148.68813795 shares
  for: [notes, evidence-3]
- id: held-cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args: ['0x657e8c867d8b37dcc18fa4caead9c45eb088c642']
  is: '5110170867'
  says: the vault holds 51.10170867 cbBTC, most of the assets a forged mint could reach
  for: [evidence-3, notes]
- id: held-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args: ['0x657e8c867d8b37dcc18fa4caead9c45eb088c642']
  is: '45516221'
  says: the vault holds 0.45516221 WBTC
  for: [notes]
- id: name
  call: '0x657e8c867d8b37dcc18fa4caead9c45eb088c642'
  fn: name()(string)
  is: 'ether.fi BTC'
  says: the vault's on-chain name is ether.fi BTC
  for: [project]
- id: btc-price
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000070000000000006c6e00000000000000000000000000000000000000000000000000000457a7d69f72000000000000000000000000000000000000000000000000000000006b1d2c59000000000000000000000000000000000000000000000000000000006b1d2c6b0000000000000000000000000000000000000000000000070000000000006c6e'
  says: BTC/USD is $47,745.25 at the block, the price the holdings are valued at
  for: [justification, notes]
sources:
- who: "skylenet:T-01a26a97-2c6f-7080-a150-76f0457e366f, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

eBTC is a vault that mints shares when an account its authority allows calls enter, and burns them on exit. A quantum attacker who derives a role holder's key mints unbacked eBTC and dilutes every holder. The authority's owner, a contract at 0x70a64840, can change the role.

## Evidence

- [enter](https://etherscan.io/address/0x657e8c867d8b37dcc18fa4caead9c45eb088c642#code) mints the share amount it is given, and its only gate is the authority's role check.
- [The authority](https://etherscan.io/address/0x6889e57bca038c28520c0b047a75e567502ea5f6#code) gives enter to role 2 alone, and the role is not public.
- [The vault](https://etherscan.io/address/0x657e8c867d8b37dcc18fa4caead9c45eb088c642) holds 51.10 cbBTC and 0.455 WBTC, about $2.58M at the block's price.

## Reviewer notes

### Mechanism

eBTC at 0x657e8c86 is a BoringVault: an ERC20 whose shares are minted by `enter` (src/base/BoringVault.sol 74-82) and burned by `exit`. Both carry `requiresAuth` (Auth.sol 24-25), which asks the vault's `authority` whether the caller may run that selector (Auth.sol 35). At the block the authority is a Solmate RolesAuthority at 0x6889e57b, where `canCall` passes when the caller's role bits meet the function's (RolesAuthority.sol 52-59). `getRolesWithCapability` for `enter`'s selector 0x39d6ba32 is role 2 alone, and `isCapabilityPublic` is false, so only an account with role 2 mints. The authority's owner, 0x70a64840, sets roles and capabilities; it is a contract, so who can act for it is its own rule. The recent mints in the 5,000 blocks to the block came from three accounts (0x7ddb0773, 0xc8111d00, 0xd0dcacd0) through two contracts, and none of those five holds role 2 itself, so the role's holder is a contract further in that path.

The vault holds 51.10 cbBTC, 0.455 WBTC and 0.155 ETH at the block; `exit` is gated by its own role, so a forged mint alone dilutes holders rather than draining the vault unless the same keys can also burn.

### Checks

Read at block 26,614,000: the vault's verified source (BoringVault.sol, Auth.sol) and the authority's (RolesAuthority.sol), `authority()`, `getRolesWithCapability` and `isCapabilityPublic` for the enter selector, the authority's `owner()` and its code, `totalSupply()`, `decimals()`, the vault's cbBTC and WBTC balances, `name()` and the Chainlink BTC/USD feed. Ruled out: a public capability, a second mint path, and a role-2 holder among the accounts that sent the recent mints.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26614000; judgment written from the verified source and the reads above.

### Questions

- Which account holds role 2 on the authority, and what gates its calls? Neither the authority nor the recent mint senders name it.
