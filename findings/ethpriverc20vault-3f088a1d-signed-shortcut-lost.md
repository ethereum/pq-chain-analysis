---
id: ethpriverc20vault-3f088a1d-signed-shortcut-lost
format: 2
title: StakeWise vault token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit; approve stays open to it, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f088a1d26ebc273dc0eb22ab619a7d26e3caf39'
  name: EthPrivErc20Vault
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0x8638068a8c0440595cb5a29d245c6ec79d54a09c#code
  proxy_of: '0x8638068a8c0440595cb5a29d245c6ec79d54a09c'
  copies: 3
  family: 5093c40a50663d6734c3ac337ac89bf4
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
  source: '0x8638068a8c0440595cb5a29d245c6ec79d54a09c'
  file: contracts/vaults/ethereum/EthPrivErc20Vault.sol
  line: 17
  has: '@author StakeWise'
  says: the verified source names StakeWise as the author of the vault code
  for:
  - project
  - what
- id: proxy-forward
  bytecode: '0x3f088a1d26ebc273dc0eb22ab619a7d26e3caf39'
  has: 7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc54
  says: the address loads the EIP-1967 implementation slot and delegates every call to it
  for:
  - what
- id: permit-recover
  source: '0x8638068a8c0440595cb5a29d245c6ec79d54a09c'
  file: contracts/base/ERC20Upgradeable.sol
  line: 99
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x8638068a8c0440595cb5a29d245c6ec79d54a09c'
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
  source: '0x8638068a8c0440595cb5a29d245c6ec79d54a09c'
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
  source: '0x8638068a8c0440595cb5a29d245c6ec79d54a09c'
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
  call: '0x3f088a1d26ebc273dc0eb22ab619a7d26e3caf39'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: the vault's total shares
  for:
  - evidence-2
  - what
- id: self-balance
  call: '0x3f088a1d26ebc273dc0eb22ab619a7d26e3caf39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f088a1d26ebc273dc0eb22ab619a7d26e3caf39'
  is: '1000000000'
  says: the shares the vault holds itself; equal to totalSupply means no other holder
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f088a1d26ebc273dc0eb22ab619a7d26e3caf39'
  is: '1000000000'
  says: the vault's ETH balance, expected 1e9 wei, the security deposit
  for:
  - what
- id: assets
  call: '0x3f088a1d26ebc273dc0eb22ab619a7d26e3caf39'
  fn: totalAssets()(uint256)
  is: '1000000000'
  says: the assets the vault accounts for, including any staked with validators
  for:
  - what
- id: code-here-notes
  code: '0x3f088a1d26ebc273dc0eb22ab619a7d26e3caf39'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f088a1d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. StakeWise EthPrivErc20Vault proxy (verified); the only shares are the vault''s own security deposit, so
    whose empty. Refuter agreed. Reader added a code check so the reviewer notes are backed; card check ran on the
    final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vault share permit requires ECDSA signer equal owner (ERC20Upgradeable 99-112), approve direct; only the vault's own deposit is supply"
  claims: "d0011a00a18c201555ec8c3aff095cb764cb4608d231cd7e73c313ae689769ac"
related: []
---

## What happens

StakeWise's private vault token lets a holder approve a spender by an ECDSA permit or by calling approve itself. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. Its only shares are the 1-gwei security deposit it holds itself.

## Evidence

- [permit](https://etherscan.io/address/0x8638068a8c0440595cb5a29d245c6ec79d54a09c#code) needs ecrecover to return the owner and asks no ERC-1271 wallet; approve needs no signature.
- The [vault's](https://etherscan.io/address/0x3f088a1d26ebc273dc0eb22ab619a7d26e3caf39#readProxyContract) totalSupply equals its own balance, the deposit made when it was created.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy that delegates every call to EthPrivErc20Vault (0x8638...a09c). Its share token (ERC20Upgradeable.sol) has permit (lines 84-118): it recovers the signer with the ecrecover builtin over the EIP-712 permit hash (line 99) and reverts unless the result equals owner (line 112), then sets allowance[owner][spender]. There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code (not a 7702 delegation) can no longer approve by signature. approve (lines 53-60) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. The private-vault whitelist (EthPrivErc20Vault.sol lines 121-125) applies to transfers, not to approve or permit. At creation the vault deposits the 1e9-wei security deposit for itself (VaultEthStaking.sol lines 143-144); at the block totalSupply, balanceOf(vault), totalAssets and the ETH balance are all 1e9, so the vault itself is the only holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount for the precompile: permit and OpenZeppelin ECDSA.tryRecover use the Solidity ecrecover builtin, which forwards all gas; nothing fails with nobody migrating.
- Ruled out: registerValidators (VaultValidators.sol lines 80-90): the validators manager acts by a direct call or by SignatureChecker.isValidSignatureNow, which falls back to ERC-1271 when ECDSA fails; the signed path is not lost to a manager with real code, and it is an operator path, not a holder's.
- Ruled out: other recoveries: the verified source has no other ecrecover, ECDSA.recover or SignatureChecker use than permit and registerValidators.
- Ruled out: the other two addresses of this code family are not reviewed here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
