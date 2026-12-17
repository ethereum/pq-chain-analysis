---
id: ethpriverc20vault-3f202096-signed-shortcut-lost
format: 2
title: StakeWise vault share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit; approve stays open to it, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f202096c3a3f544bd8f5ca2793e83d5642d5bfb'
  name: EthPrivErc20Vault
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0x28f325dd287a5984b754d34cfca38af3a8429e71#code
  proxy_of: '0x28f325dd287a5984b754d34cfca38af3a8429e71'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops accepting their signatures.
evidence_level: source
checks:
- id: team
  source: '0x28f325dd287a5984b754d34cfca38af3a8429e71'
  file: contracts/vaults/ethereum/EthPrivErc20Vault.sol
  line: 19
  has: '@author StakeWise'
  says: the verified source names StakeWise as the author of the vault code
  for:
  - project
  - what
- id: proxy-slot
  storage: '0x3f202096c3a3f544bd8f5ca2793e83d5642d5bfb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028f325dd287a5984b754d34cfca38af3a8429e71'
  says: the EIP-1967 slot of this proxy names the EthPrivErc20Vault implementation
  for:
  - what
- id: permit-recover
  source: '0x28f325dd287a5984b754d34cfca38af3a8429e71'
  file: contracts/base/ERC20Upgradeable.sol
  line: 99
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x28f325dd287a5984b754d34cfca38af3a8429e71'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 112
  - 115
  has: recoveredAddress != owner
  says: permit reverts unless the recovered address is the owner, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x28f325dd287a5984b754d34cfca38af3a8429e71'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 53
  - 55
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-self
  source: '0x28f325dd287a5984b754d34cfca38af3a8429e71'
  file: contracts/vaults/modules/VaultEthStaking.sol
  lines:
  - 144
  - 145
  has: _deposit(address(this), msg.value, address(0));
  says: at initialization the vault deposits its security deposit (at least 1e9 wei) for itself
  for:
  - evidence-2
  - what
- id: supply
  call: '0x3f202096c3a3f544bd8f5ca2793e83d5642d5bfb'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: the vault's total shares
  for:
  - evidence-2
  - what
- id: self-balance
  call: '0x3f202096c3a3f544bd8f5ca2793e83d5642d5bfb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f202096c3a3f544bd8f5ca2793e83d5642d5bfb'
  is: '1000000000'
  says: the shares the vault holds itself; equal to totalSupply means no other holder
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f202096c3a3f544bd8f5ca2793e83d5642d5bfb'
  is: '1000000000'
  says: the vault's ETH balance, the security deposit
  for:
  - what
- id: assets
  call: '0x3f202096c3a3f544bd8f5ca2793e83d5642d5bfb'
  fn: totalAssets()(uint256)
  is: '1000000000'
  says: the assets the vault accounts for, including any staked with validators
  for:
  - what
- id: admin
  call: '0x3f202096c3a3f544bd8f5ca2793e83d5642d5bfb'
  fn: admin()(address)
  is: '0x1be8b8bd3126f919245e3664887b762db7546d2a'
  says: the vault was initialized, its admin set by the initializer is nonzero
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
- who: r-3f202096b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakeWise ''Private ETH'' vault proxy (implementation 0x28f325dd): permit is ecrecover only, approve
    stays open: PQ-19 INFORMATIONAL notice. Only the vault''s own 1e9-wei security deposit is in shares; the whitelister
    can admit holders. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Upgradeable.sol:99-115) recovers with ecrecover only, approve (53-55) stays open; supply, self balance, ETH and totalAssets all read 1e9 at the block"
  claims: "fa806bb0ef11e8194a98f5e3b7a35e1115608960752cea55a64a2c875bc5ced8"
related: []
---

## What happens

StakeWise's private vault token lets a holder approve a spender by an ECDSA permit or by calling approve itself. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. Its only shares are the 1-gwei security deposit it holds itself.

## Evidence

- [permit](https://etherscan.io/address/0x28f325dd287a5984b754d34cfca38af3a8429e71#code) needs ecrecover to return the owner and asks no ERC-1271 wallet; approve needs no signature.
- The [vault's](https://etherscan.io/address/0x3f202096c3a3f544bd8f5ca2793e83d5642d5bfb#readProxyContract) totalSupply equals its own balance, the deposit made when it was created.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin ERC1967Proxy whose EIP-1967 slot names EthPrivErc20Vault 0x28f325dd (version 1); it delegates every call there. The share token's permit (ERC20Upgradeable.sol lines 84-119) recovers the signer with the ecrecover builtin over the EIP-712 permit hash (line 99), reverts unless the result is nonzero and equals owner (line 112), then sets allowance[owner][spender] (line 115). There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code can no longer approve by signature. approve (lines 53-55) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. At creation the vault deposits its security deposit (at least 1e9 wei) for itself (VaultEthStaking.sol lines 144-145); at the block totalSupply, balanceOf(vault), totalAssets and the ETH balance are all 1e9, so the vault itself is the only holder. admin() and whitelister() are nonzero (0x1be8...6d2a), so the proxy was initialized and its state is in use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the precompile: permit uses the Solidity ecrecover builtin, which forwards all gas; nothing fails with nobody migrating.
- Ruled out: other recoveries: the verified source of this implementation has no ecrecover, ECDSA or SignatureChecker use other than permit (ERC20Upgradeable.sol line 99).
- Ruled out: an implementation used alone: this address is the proxy with its own initialized state (admin, totalSupply); the implementation 0x28f325dd is the removed row.
- Ruled out: other copies: the study's copies table lists this proxy as the only runner of 0x28f325dd at the block; no other address is accounted for here.
- Ruled out: whose: the address holds only the 1e9-wei security deposit, valued at $0, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
