---
id: etherc20vault-0d0b33b6-signed-shortcut-lost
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
  address: '0x0d0b33b66c6435cbd652a6efa6592a763bda600c'
  name: EthErc20Vault
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0xca866585ecfdfcc98348ef2717b811626ed98207#code
  proxy_of: '0xca866585ecfdfcc98348ef2717b811626ed98207'
  copies: 10
  family: d0747f9a8c919a54a435ae68c9b7c6b4
  upgradeable: 'yes'
  admin: '0x9f12adb05dfc2b2152bf20a2ccd4a74a767e4d6a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to use approve instead of permit before they move their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xca866585ecfdfcc98348ef2717b811626ed98207'
  file: contracts/base/ERC20Upgradeable.sol
  line: 99
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xca866585ecfdfcc98348ef2717b811626ed98207'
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
  source: '0xca866585ecfdfcc98348ef2717b811626ed98207'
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
  source: '0xca866585ecfdfcc98348ef2717b811626ed98207'
  file: contracts/vaults/ethereum/EthErc20Vault.sol
  line: 26
  has: '@author StakeWise'
  says: the verified source names StakeWise as its author
  for:
  - project
  - what
- id: admin
  call: '0x0d0b33b66c6435cbd652a6efa6592a763bda600c'
  fn: admin()(address)
  is: '0x9F12ADB05dfC2b2152bF20a2cCD4a74a767E4D6A'
  says: the vault's admin
  for:
  - admin
- id: supply
  call: '0x0d0b33b66c6435cbd652a6efa6592a763bda600c'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: the vault's share supply is 1e9 wei (1 gwei)
  for:
  - evidence-2
  - what
- id: self-balance
  call: '0x0d0b33b66c6435cbd652a6efa6592a763bda600c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d0b33b66c6435cbd652a6efa6592a763bda600c'
  is: '1000000000'
  says: the vault itself holds the whole share supply
  for:
  - evidence-2
  - what
- id: security-deposit
  source: '0xca866585ecfdfcc98348ef2717b811626ed98207'
  file: contracts/vaults/modules/VaultEthStaking.sol
  lines:
  - 143
  - 144
  has: _deposit(address(this), msg.value, address(0));
  says: initialization mints the security deposit's shares to the vault itself
  for:
  - evidence-2
- id: deposit-open
  source: '0xca866585ecfdfcc98348ef2717b811626ed98207'
  file: contracts/vaults/modules/VaultEthStaking.sol
  lines:
  - 34
  - 38
  has: return _deposit(receiver, msg.value, referrer);
  says: anyone can deposit ETH and the shares go to the receiver it names
  for:
  - what
  - whose
- id: no-update-needed
  call: '0x0d0b33b66c6435cbd652a6efa6592a763bda600c'
  fn: isStateUpdateRequired()(bool)
  is: 'false'
  says: the vault needs no state update, so the harvest check does not block deposits
  for:
  - what
- id: capacity
  call: '0x0d0b33b66c6435cbd652a6efa6592a763bda600c'
  fn: capacity()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the vault's capacity is the maximum, so the cap does not block deposits
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d0b33b6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakeWise V3 EthErc20Vault proxy (implementation 0xca86...8207): its share token''s permit recovers
    the signer with ecrecover and requires it to be the named owner, with no ERC-1271 branch, while approve sets
    the same allowance by a direct call. A holder whose account takes real code loses only permit: PQ-19, INFORMATIONAL
    (was LOW), since nothing breaks unless a holder migrates and nothing is locked. Fix: holders use approve before
    migrating. State at the block: the only shares are the 1 gwei security deposit held by the vault itself, deposits
    open. registerValidators also recovers but accepts the validators manager directly and through ERC-1271, so
    it is ruled out. Refuter agreed with no objection; I made no correction. The row''s old activity figure (1 tx)
    differs from the dossier''s 0 calls in 90 days; the card uses the tool''s reading.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover to equal owner with no ERC-1271 branch (ERC20Upgradeable.sol:99-115), approve sets the same allowance directly (53-55); supply and deposit reads hold"
  claims: "00828f70e1ad2a628cba427789451370ca34c770fef5043a2c88be3245eaa268"
related: []
---

## What happens

This StakeWise vault lets a share holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Deposits are open, but no depositor holds shares yet.

## Evidence

- [permit](https://etherscan.io/address/0xca866585ecfdfcc98348ef2717b811626ed98207#code) recovers the signer with ecrecover and requires it to equal the owner; approve takes no signature.
- The [vault](https://etherscan.io/address/0x0d0b33b66c6435cbd652a6efa6592a763bda600c) itself holds all 1 gwei of its share supply, the security deposit minted at creation.

## Reviewer notes

### Mechanism

The proxy runs EthErc20Vault (StakeWise V3, version 2). Its share token's permit (ERC20Upgradeable, lines 84-119) recovers the signer with ecrecover over the EIP-712 permit hash and reverts unless the recovered address equals the owner named in the call, then sets that owner's allowance. There is no ERC-1271 branch. approve (lines 53-60) sets the caller's allowance with no signature, so a holder whose account has real code keeps the same act by a direct call. Under EIP-8151 such a holder's permit signatures recover nothing and revert; an EIP-7702 delegation still recovers. At the block the share supply is 1e9 wei, all held by the vault itself: the security deposit that initialization mints to address(this) (VaultEthStaking line 144). Deposits are open (_deposit needs only a harvested state and capacity; isStateUpdateRequired is false and capacity is the maximum), so new holders can appear. The second recovery in the code, registerValidators, accepts the validators manager as caller or through OpenZeppelin SignatureChecker, which falls back to ERC-1271; it is not this notice.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path in permit: none; the recovered address must equal the owner (ERC20Upgradeable lines 99-113).
- Ruled out: a lost act: approve sets the same allowance by a direct call (lines 53-60).
- Ruled out: registerValidators: the validators manager may call directly, and SignatureChecker asks a signer with code through ERC-1271 (VaultValidators lines 81-87; SignatureChecker lines 22-26); the manager at the block, 0x75ab6ddce07556639333d3df1eaa684f5735223e, already has code.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards the available gas, no fixed gas amount; the dossier lists no replays.
- Ruled out: an unused implementation: this is the proxy; it is initialized (admin set, version 2) and accepts deposits. The 9 other addresses with this code are not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
