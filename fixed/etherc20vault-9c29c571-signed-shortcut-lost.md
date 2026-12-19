---
id: etherc20vault-9c29c571-signed-shortcut-lost
format: 2
title: StakeWise vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve stays open and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  name: EthErc20Vault
  project: stakewise
  label: v3 01node Eth Token
  code: verified
  code_url: https://etherscan.io/address/0x7e5198df09fed891e7aecd623cd2231443ceb5d5#code
  proxy_of: '0x7e5198df09fed891e7aecd623cd2231443ceb5d5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x76a2b64876bcaf9a853c3d0fdb8fee5bc670c559'
value:
  usd: 140
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve instead of permit before they move their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7e5198df09fed891e7aecd623cd2231443ceb5d5'
  file: contracts/base/ERC20Upgradeable.sol
  line: 99
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x7e5198df09fed891e7aecd623cd2231443ceb5d5'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 112
  - 115
  has: recoveredAddress != owner
  says: permit reverts unless the recovered address is the owner named in the call, then sets its allowance; there
    is no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7e5198df09fed891e7aecd623cd2231443ceb5d5'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 53
  - 55
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0x7e5198df09fed891e7aecd623cd2231443ceb5d5'
  file: contracts/vaults/ethereum/EthErc20Vault.sol
  line: 26
  has: '@author StakeWise'
  says: the verified source names StakeWise as its author
  for:
  - project
  - what
- id: supply
  call: '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  fn: totalSupply()(uint256)
  is: '74517351105548479'
  says: the vault's share supply is about 0.0745 shares
  for:
  - evidence-2
- id: self-balance
  call: '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  is: '1000000000'
  says: the vault itself holds only 1e9 wei of its shares
  for:
  - evidence-2
- id: security-deposit
  source: '0x7e5198df09fed891e7aecd623cd2231443ceb5d5'
  file: contracts/vaults/modules/VaultEthStaking.sol
  lines:
  - 143
  - 144
  has: _deposit(address(this), msg.value, address(0));
  says: initialization mints the security deposit's shares to the vault itself
  for:
  - evidence-2
- id: deposit-open
  source: '0x7e5198df09fed891e7aecd623cd2231443ceb5d5'
  file: contracts/vaults/modules/VaultEthStaking.sol
  lines:
  - 34
  - 38
  has: return _deposit(receiver, msg.value, referrer);
  says: anyone can deposit ETH and the shares go to the receiver it names
  for:
  - notes
- id: admin
  call: '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  fn: admin()(address)
  is: '0x76a2b64876BCaf9A853C3d0FDb8fee5Bc670c559'
  says: the vault's admin, who can upgrade it
  for:
  - admin
- id: version
  call: '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  fn: version()(uint8)
  is: '4'
  says: the vault runs version 4
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  is: '77359134133840590'
  says: the vault holds about 0.0774 ETH
  for:
  - notes
- id: supply-r
  call: '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  fn: totalSupply()(uint256)
  is: '74517351105548479'
  says: the vault's share supply
  for:
  - what
  - whose
- id: admin-shares
  call: '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x76a2b64876bcaf9a853c3d0fdb8fee5bc670c559'
  is: '73065733362215279'
  says: the vault's admin holds about 98% of the shares
  for:
  - what
  - whose
- id: fee-recipient-is-admin
  call: '0x9c29c571847a68a947acec8bacd303e36bc72ec5'
  fn: feeRecipient()(address)
  is: '0x76a2b64876BCaf9A853C3d0FDb8fee5Bc670c559'
  says: the admin is also the vault's fee recipient, the operator
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9c29c571, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: about 98% of the shares belong to the vault''s admin and fee recipient 0x76a2b648...;
    whose should be mixed and the card should not call the $140 users'' funds; what-3: say that the vault''s admin
    holds almost all shares and other depositors about 2%, not only that depositors other than the vault hold them
    (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakeWise ''v3 01node Eth Token'' vault proxy (verified EthErc20Vault): share permit accepts only
    the owner''s ECDSA recovery, no ERC-1271; approve works directly; permit open (a pending harvest blocks deposits
    only). Copy in use of the removed implementation 0x7e5198df. Refuter objected that whose was users while the
    admin (also fee recipient, EIP-7702 delegated, 1,042 txs) holds about 98% of shares: corrected by the reader
    to mixed, with checks added. PQ-19, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: StakeWise 'v3 01node Eth Token' vault proxy (verified EthErc20Vault): share permit accepts only the owner's ECDSA recovery, no ERC-1271; approve works directly; permit open (a pending harvest block..."
  claims: "9ac880ed5e7890bc6788e06679bdbd5b3fc1afd5480d7f6edaec470708ad4e25"
related: []
---

## What happens

This StakeWise vault lets a holder approve a spender by ECDSA-signed permit or by approve. A holder whose account takes real code loses permit; approve still works, as does EIP-7702 delegation. Its admin, also the fee recipient, holds about 98% of the shares.

## Evidence

- [permit](https://etherscan.io/address/0x7e5198df09fed891e7aecd623cd2231443ceb5d5#code) recovers the signer with ecrecover and requires it to equal the owner; approve takes no signature.
- The [vault](https://etherscan.io/address/0x9c29c571847a68a947acec8bacd303e36bc72ec5) has about 0.0745 shares in supply; it holds only 1 gwei of them itself, the security deposit.

## Reviewer notes

### Mechanism

The proxy runs EthErc20Vault version 4 (StakeWise V3). Its share token's permit (ERC20Upgradeable, lines 84-119) recovers the signer with ecrecover over the EIP-712 permit hash and reverts unless the recovered address equals the owner named in the call, then sets that owner's allowance. There is no ERC-1271 branch. EthErc20Vault overrides only transfer and transferFrom, so this permit and approve are the ones that run. approve (lines 53-60) sets the caller's allowance with no signature, so a holder whose account has real code keeps the same act by a direct call. Under EIP-8151 such a holder's permit signatures recover nothing and revert; an EIP-7702 delegation still recovers. Permit has no pause or phase guard: only a non-zero spender and an unexpired deadline (lines 93-94), so the path is open at the block. At the block the share supply is 74,517,351,105,548,479 wei, of which the vault itself holds 1e9 (the security deposit minted at initialization), so other holders hold the rest. A harvest is due at the block (isStateUpdateRequired true), which deposits must pass first; updateStateAndDeposit does both. Upgrades go through the admin (VaultVersion lines 42-49), 0x76a2b64876bcaf9a853c3d0fdb8fee5bc670c559, an EOA with an EIP-7702 delegation and nonce 1042.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none; the recovered address must equal the owner (ERC20Upgradeable lines 99-113).
- Ruled out: a lost act: approve sets the same allowance by a direct call (lines 53-60), and EthErc20Vault does not override approve or permit.
- Ruled out: registerValidators: the validators manager may call directly, and SignatureChecker asks a signer with code through ERC-1271 (VaultValidators lines 81-87; SignatureChecker lines 22-26); the manager at the block is 0x75ab6ddce07556639333d3df1eaa684f5735223e.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards the available gas, no fixed gas amount; the dossier lists no replays.
- Ruled out: an unused implementation: this is the proxy in use of implementation 0x7e5198df09fed891e7aecd623cd2231443ceb5d5; it is initialized (admin set, version 4) and holds about 0.0774 ETH. The dossier lists no other address running this proxy's code or pointing at this implementation, and I found none without logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
