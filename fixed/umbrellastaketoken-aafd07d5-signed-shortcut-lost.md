---
id: umbrellastaketoken-aafd07d5-signed-shortcut-lost
format: 2
title: Umbrella stkwaEthWETH.v1 signed paths stop for stakers with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a staker that moves its account to real code loses the signed paths; approve and cooldown stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  name: UmbrellaStakeToken
  code: verified
  code_url: https://etherscan.io/address/0x75e8ac0c063b6966e2a9954adedf39bde9370197#code
  proxy_of: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  copies: 5
  family: 40af9270236d851a3b32875ba43de39b
  upgradeable: 'yes'
  admin: '0x71b40923a23557820773cc061888bcd704f19594'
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
  - evidence-1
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
  - what
- id: no-1271-legacy
  bytecode: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - what
- id: impl
  storage: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000075e8ac0c063b6966e2a9954adedf39bde9370197'
  says: the proxy runs the UmbrellaStakeToken implementation 0x75e8ac0c…0197, the code the parent card reads
  for:
  - evidence-1
- id: admin
  storage: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000071b40923a23557820773cc061888bcd704f19594'
  says: the proxy's admin at the block
  for:
  - notes
- id: admin-owner
  call: '0x71b40923a23557820773cc061888bcd704f19594'
  fn: owner()(address)
  is: '0x5300A1a15135EA4dc7aD5a167152C01EFc9b192A'
  says: the owner of the proxy admin at the block
  for:
  - notes
- id: name
  call: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  fn: name()(string)
  is: Umbrella Stake Wrapped Aave Ethereum WETH v1
  says: the vault's name at the block
  for:
  - what
- id: symbol
  call: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  fn: symbol()(string)
  is: stkwaEthWETH.v1
  says: the vault's symbol at the block
  for:
  - notes
- id: asset
  call: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  fn: asset()(address)
  is: '0x0bfc9d54Fc184518A81162F8fB99c2eACa081202'
  says: the staked token is waEthWETH 0x0bfc9d54…1202
  for:
  - notes
- id: asset-symbol
  call: '0x0bfc9d54fc184518a81162f8fb99c2eaca081202'
  fn: symbol()(string)
  is: waEthWETH
  says: the staked token is waEthWETH
  for:
  - what
- id: backing
  call: '0x0bfc9d54fc184518a81162f8fb99c2eaca081202'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  is: '10691825646712966721315'
  says: the vault holds about 10,691.8 waEthWETH
  for:
  - what
  - whose
- id: total-assets
  call: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  fn: totalAssets()(uint256)
  is: '10691825646712966721315'
  says: all of it is counted as the stakers' assets
  for:
  - what
  - whose
- id: supply
  call: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  fn: totalSupply()(uint256)
  is: '10691825646712966721315'
  says: the stakers' shares outstanding equal the assets
  for:
  - whose
- id: not-paused
  call: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused at the block
  for:
  - notes
- id: owner
  call: '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  fn: owner()(address)
  is: '0xD400fc38ED4732893174325693a63C30ee3881a8'
  says: the vault's owner at the block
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
  note: "tools/verify_card.py, another model, from --prepare: permit and cooldownWithPermit require ECDSA.recover == named user (ERC20PermitUpgradeable:66-67, StakeToken:114-115); approve/cooldown stay direct; no ERC-1271; fits PQ-19."
  claims: "ef8ff35cc78167c4f742dfd2d6095878b36aa52ee59ec5b447f587ce8c62d720"
related: []
---

## What happens

This Aave Umbrella vault holds 10,691.8 waEthWETH for its stakers, who approve or start the unstake cooldown by signature or by direct call. A staker whose account takes real code loses only the signed paths; an EIP-7702 delegation keeps them.

## Evidence

- [permit and cooldownWithPermit](https://etherscan.io/address/0x75e8ac0c063b6966e2a9954adedf39bde9370197#code) require the ECDSA signer to be the named staker; approve and cooldown act for the caller.

## Reviewer notes

### Mechanism

The proxy runs UmbrellaStakeToken 0x75e8…0197 (EIP-1967 slot), the code of the parent vault stkwaEthUSDT.v1. permit (OpenZeppelin ERC20PermitUpgradeable lines 66-71) and cooldownWithPermit (StakeToken.sol lines 114-119) recover the signer with ECDSA.recover (ecrecover, ECDSA.sol line 148; zero reverts) and require it to equal the named owner or user. approve, cooldown and setCooldownOperator do the same acts for the caller with no signature. Under EIP-8151 both recoveries revert for a staker with real code; an EIP-7702 delegation still recovers. This address differs from the parent in name, asset (waEthWETH), supply and proxy admin; the owner and the proxy admin's owner are the same addresses as the parent's.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a staker with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's ECDSA calls ecrecover with all gas.
- Ruled out: depositWithPermit as a third signed path: it only tries the staked token's own permit, whose recovery is that token's.
- Ruled out: a check another party relies on later: both signatures are checked in the call that uses them.
- Ruled out: the other copies of this code: each is its own vault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
