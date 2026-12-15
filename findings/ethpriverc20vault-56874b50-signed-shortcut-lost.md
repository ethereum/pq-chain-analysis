---
id: ethpriverc20vault-56874b50-signed-shortcut-lost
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
  address: '0x56874b50c6cd46a6c28c880770dfc90db5922f49'
  name: EthPrivErc20Vault
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0xf5f20572186d2fab233dadd753c053ab581ba69a#code
  proxy_of: '0xf5f20572186d2fab233dadd753c053ab581ba69a'
  copies: 2
  family: 6e33ac1a73628c04dc333ba7ffab15ee
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops accepting their signatures.
evidence_level: source
checks:
- id: team
  source: '0xf5f20572186d2fab233dadd753c053ab581ba69a'
  file: contracts/vaults/ethereum/EthPrivErc20Vault.sol
  line: 17
  has: '@author StakeWise'
  says: the verified source names StakeWise as the author of the vault code
  for:
  - project
  - what
- id: proxy-forward
  bytecode: '0x56874b50c6cd46a6c28c880770dfc90db5922f49'
  has: 7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc54
  says: the address loads the EIP-1967 implementation slot and delegates every call to it
  for:
  - what
- id: permit-recover
  source: '0xf5f20572186d2fab233dadd753c053ab581ba69a'
  file: contracts/base/ERC20Upgradeable.sol
  line: 99
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xf5f20572186d2fab233dadd753c053ab581ba69a'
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
  source: '0xf5f20572186d2fab233dadd753c053ab581ba69a'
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
  source: '0xf5f20572186d2fab233dadd753c053ab581ba69a'
  file: contracts/vaults/modules/VaultEthStaking.sol
  lines:
  - 143
  - 144
  has: _deposit(address(this), msg.value, address(0));
  says: at initialization the vault deposits its security deposit (at least 1e9 wei) for itself
  for:
  - evidence-2
  - what
- id: supply
  call: '0x56874b50c6cd46a6c28c880770dfc90db5922f49'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: the vault's total shares
  for:
  - evidence-2
  - what
- id: self-balance
  call: '0x56874b50c6cd46a6c28c880770dfc90db5922f49'
  fn: balanceOf(address)(uint256)
  args:
  - '0x56874b50c6cd46a6c28c880770dfc90db5922f49'
  is: '1000000000'
  says: the shares the vault holds itself; equal to totalSupply means no other holder
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56874b50c6cd46a6c28c880770dfc90db5922f49'
  is: '1000000000'
  says: the vault's ETH balance, expected 1e9 wei, the security deposit
  for:
  - what
- id: assets
  call: '0x56874b50c6cd46a6c28c880770dfc90db5922f49'
  fn: totalAssets()(uint256)
  is: '1000000000'
  says: the assets the vault accounts for, including any staked with validators
  for:
  - what
- id: admin
  call: '0x56874b50c6cd46a6c28c880770dfc90db5922f49'
  fn: admin()(address)
  is: '0xe9af678423cadf5f81197099e6a955eec646ea3b'
  says: 'the vault was initialized: its admin, set only by the initializer, is nonzero'
  for:
  - notes
- id: code-here
  code: '0x56874b50c6cd46a6c28c880770dfc90db5922f49'
  is: contract
  says: the address holds the proxy code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56874b50, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. StakeWise private vault (verified); the only shares are the vault''s own security deposit, so whose empty.
    Refuter agreed; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner with no ERC-1271 branch (ERC20Upgradeable.sol:99-115) and approve (53-55) sets the caller's allowance unsigned; supply/balance reads hold"
  claims: "1cad9e60dfadbc6a694b74508922eef29a56afb846352975a5b54f82762c6dbb"
related: []
---

## What happens

StakeWise's private vault token lets a holder approve a spender by an ECDSA permit or by calling approve itself. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. Its only shares are the 1-gwei security deposit it holds itself.

## Evidence

- [permit](https://etherscan.io/address/0xf5f20572186d2fab233dadd753c053ab581ba69a#code) needs ecrecover to return the owner and asks no ERC-1271 wallet; approve needs no signature.
- The [vault's](https://etherscan.io/address/0x56874b50c6cd46a6c28c880770dfc90db5922f49#readProxyContract) totalSupply equals its own balance, the deposit made when it was created.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (OpenZeppelin ERC1967Proxy) that delegates every call to EthPrivErc20Vault (0xf5f2...ba69a). Its share token (ERC20Upgradeable.sol) has permit (lines 84-119): it recovers the signer with the ecrecover builtin over the EIP-712 permit hash (line 99) and reverts unless the result is nonzero and equals owner (line 112), then sets allowance[owner][spender] (line 115). There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code (not a 7702 delegation) can no longer approve by signature. approve (lines 53-60) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. The private-vault whitelist (EthPrivErc20Vault.sol lines 117-121) applies to transfers, not to approve or permit. At creation the vault deposits its security deposit (at least 1e9 wei) for itself (VaultEthStaking.sol lines 143-144); at the block totalSupply, balanceOf(vault), totalAssets and the ETH balance are all 1e9, so the vault itself is the only holder. admin() is nonzero, so the proxy (deployed with empty init data) was initialized.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the precompile: permit and OpenZeppelin ECDSA.tryRecover use the Solidity ecrecover builtin, which forwards all gas; nothing fails with nobody migrating, and the dossier lists no replay.
- Ruled out: registerValidators (VaultValidators.sol lines 80-90): the validators manager acts by a direct call or by SignatureChecker.isValidSignatureNow, which falls back to ERC-1271 when ECDSA fails (SignatureChecker.sol lines 23-26); the signed path is not lost to a manager with real code, and it is an operator path, not a holder's.
- Ruled out: other recoveries: the verified source has no other ecrecover, ECDSA or SignatureChecker use than permit and registerValidators.
- Ruled out: an implementation used alone: this address is the proxy that delegates to the code, with its own state; admin() and totalSupply at the block show it was initialized.
- Ruled out: the other address of this code family is not reviewed here; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
