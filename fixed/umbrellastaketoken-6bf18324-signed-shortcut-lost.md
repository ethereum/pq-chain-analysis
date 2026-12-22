---
id: umbrellastaketoken-6bf18324-signed-shortcut-lost
format: 2
title: Aave Umbrella stkwaEthUSDC.v1 signed paths stop for stakers with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a staker whose account takes real code loses the signed paths; approve and cooldown stay open
  to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  name: UmbrellaStakeToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x75e8ac0c063b6966e2a9954adedf39bde9370197#code
  proxy_of: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  copies: 5
  family: 40af9270236d851a3b32875ba43de39b
  upgradeable: 'yes'
  admin: '0x22ce00cb4a9a391cff05dfa645a02db82dd1c432'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell stakers whose accounts take real code to call approve and cooldown directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: impl
  storage: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000075e8ac0c063b6966e2a9954adedf39bde9370197'
  says: the proxy runs the UmbrellaStakeToken implementation 0x75e8ac0c…0197
  for:
  - evidence-1
- id: admin
  storage: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000022ce00cb4a9a391cff05dfa645a02db82dd1c432'
  says: the proxy's admin at the block
  for:
  - notes
- id: admin-owner
  call: '0x22ce00cb4a9a391cff05dfa645a02db82dd1c432'
  fn: owner()(address)
  is: '0x5300A1a15135EA4dc7aD5a167152C01EFc9b192A'
  says: the owner of the proxy admin at the block
  for:
  - notes
- id: permit-recover
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 67
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: cd-recover
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/src/contracts/stakeToken/StakeToken.sol
  lines:
  - 114
  - 115
  has: if (signer != user) {
  says: cooldownWithPermit recovers the signer with ECDSA and requires it to equal the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cd-act
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/src/contracts/stakeToken/StakeToken.sol
  line: 119
  has: _cooldown(user);
  says: a valid signature starts the user's cooldown
  for:
  - what
- id: ecrecover
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cooldown-direct
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/src/contracts/stakeToken/extension/ERC4626StakeTokenUpgradeable.sol
  lines:
  - 92
  - 93
  has: _cooldown(_msgSender());
  says: cooldown starts the caller's own cooldown with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: operator
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/src/contracts/stakeToken/extension/ERC4626StakeTokenUpgradeable.sol
  lines:
  - 106
  - 107
  has: _setCooldownOperator(_msgSender(), operator, flag);
  says: a staker can name an operator to start its cooldown, with no signature
  for:
  - notes
- id: deposit-mint
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/src/contracts/stakeToken/StakeToken.sol
  lines:
  - 77
  - 89
  has: return deposit(assets, receiver);
  says: stakers deposit the staked token and receive shares
  for:
  - whose
- id: name
  call: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  fn: name()(string)
  is: Umbrella Stake Wrapped Aave Ethereum USDC v1
  says: the vault's name at the block
  for:
  - project
  - what
- id: symbol
  call: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  fn: symbol()(string)
  is: stkwaEthUSDC.v1
  says: the vault's symbol at the block
  for:
  - notes
- id: asset
  call: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  fn: asset()(address)
  is: '0xD4fa2D31b7968E448877f69A96DE69f5de8cD23E'
  says: the staked token is 0xd4fa2d31…d23e
  for:
  - notes
- id: asset-symbol
  call: '0xd4fa2d31b7968e448877f69a96de69f5de8cd23e'
  fn: symbol()(string)
  is: waEthUSDC
  says: the staked token is waEthUSDC
  for:
  - what
- id: decimals
  call: '0xd4fa2d31b7968e448877f69a96de69f5de8cd23e'
  fn: decimals()(uint8)
  is: '6'
  says: waEthUSDC has 6 decimals
  for:
  - what
- id: backing
  call: '0xd4fa2d31b7968e448877f69a96de69f5de8cd23e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  is: '45003232480868'
  says: the vault holds about 45.00 million waEthUSDC
  for:
  - what
  - whose
- id: total-assets
  call: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  fn: totalAssets()(uint256)
  is: '45003232480868'
  says: all of it is counted as the stakers' assets
  for:
  - what
  - whose
- id: supply
  call: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  fn: totalSupply()(uint256)
  is: '45003232480868'
  says: the stakers' shares outstanding at the block
  for:
  - whose
- id: not-paused
  call: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused at the block
  for:
  - notes
- id: owner
  call: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  fn: owner()(address)
  is: '0xD400fc38ED4732893174325693a63C30ee3881a8'
  says: the vault's owner at the block
  for:
  - notes
- id: permit-sel
  selector: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the implementation's code
  for:
  - notes
- id: cd-sel
  selector: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  fn: cooldownWithPermit(address,uint256,(uint8,bytes32,bytes32))
  says: cooldownWithPermit is in the implementation's code
  for:
  - notes
- id: no-1271
  bytecode: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: supply-before
  call: '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '49532997326526'
  says: the stakers' shares were 49.53 million at block 26,000,000, so the vault is in use and its supply moves
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and cooldownWithPermit require the ecrecover signer to equal the named staker (ERC20PermitUpgradeable.sol:66, StakeToken.sol:114); approve and cooldown stay direct; no ERC-1271."
  claims: "32bbad4c1aca59975c9dd962eb91669d16f54c372b4907e77ced85fdc4f707cd"
- who: "CPerezz:01a257fe, claude-sonnet-5"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and cooldownWithPermit require ECDSA signer == named user (lines 66-67, 114-115) while approve and cooldown stay direct; no ERC-1271; PQ-19 fits; no duplicate."
  claims: "69d1833ab0711b5e20d499152abae83d27d1cf31b8baee524b512de19df3278f"
related: []
---

## What happens

This Aave Umbrella vault holds 45.00 million waEthUSDC for its stakers, who approve or start the unstake cooldown by ECDSA signature or by calling approve or cooldown. A staker whose account takes real code loses only the signed paths; an EIP-7702 delegation keeps them.

## Evidence

- [permit and cooldownWithPermit](https://etherscan.io/address/0x75e8ac0c063b6966e2a9954adedf39bde9370197#code) require the ECDSA signer to be the named staker; approve and cooldown act for the caller.

## Reviewer notes

### Mechanism

Same implementation as the filed card for stkwaEthUSDT.v1 (0xa484...2d31): the EIP-1967 slot names UmbrellaStakeToken 0x75e8...0197. permit and cooldownWithPermit recover the signer with OpenZeppelin ECDSA (ecrecover, zero result reverts) and require it to equal the named staker; approve, cooldown and setCooldownOperator do the same acts without a signature. This vault differs: asset waEthUSDC, its own proxy admin 0x22ce...c1432 (owner 0x5300...192A, the same owner as the parent's admin) and 45.00 million shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a staker with code: neither ERC-1271 selector is in the implementation's runtime code.
- Ruled out: a fixed gas amount: OpenZeppelin's ECDSA calls ecrecover with all gas.
- Ruled out: a check another party relies on later: both signatures are checked in the call that uses them.
- Ruled out: this vault is not idle: its supply was 49.53 million shares at block 26,000,000 and 45.00 million at the pinned block.
- Ruled out: the other copies of this code: each is its own vault and its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
