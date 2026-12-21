---
id: umbrellastaketoken-4f827a63-signed-shortcut-lost
format: 2
title: Umbrella stkGHO.v1 signed paths stop for stakers with real code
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
  address: '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  name: UmbrellaStakeToken
  code: verified
  code_url: https://etherscan.io/address/0x75e8ac0c063b6966e2a9954adedf39bde9370197#code
  proxy_of: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  copies: 5
  family: 40af9270236d851a3b32875ba43de39b
  upgradeable: 'yes'
  admin: '0xde9f8379a5a972100d0373103a849e8abdf56a9a'
value:
  usd: 1080906
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell stakers whose accounts take real code to call approve and cooldown directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: impl
  storage: '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the proxy runs the UmbrellaStakeToken implementation 0x75e8ac0c…0197
  is: '0x00000000000000000000000075e8ac0c063b6966e2a9954adedf39bde9370197'
  for:
  - notes
- id: admin
  storage: '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  says: the proxy's admin at the block
  is: '0x000000000000000000000000de9f8379a5a972100d0373103a849e8abdf56a9a'
  for:
  - notes
- id: admin-owner
  call: '0xde9f8379a5a972100d0373103a849e8abdf56a9a'
  fn: owner()(address)
  says: the owner of the proxy admin at the block
  is: '0x5300A1a15135EA4dc7aD5a167152C01EFc9b192A'
  for:
  - notes
- id: permit-recover
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  lines:
  - 66
  - 67
  has: if (signer != owner) {
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: a valid permit sets the owner's allowance for the spender
  line: 71
  has: _approve(owner, spender, value);
  for:
  - what
- id: cd-recover
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/src/contracts/stakeToken/StakeToken.sol
  says: cooldownWithPermit recovers the signer with ECDSA and requires it to equal the user named in the call
  lines:
  - 114
  - 115
  has: if (signer != user) {
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cd-act
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/src/contracts/stakeToken/StakeToken.sol
  says: a valid signature starts the user's cooldown
  line: 119
  has: _cooldown(user);
  for:
  - what
- id: ecrecover
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  says: the recovery is the ecrecover precompile; a zero result reverts
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  says: approve sets the caller's own allowance with no signature
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cooldown-direct
  source: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  file: lib/aave-umbrella/src/contracts/stakeToken/extension/ERC4626StakeTokenUpgradeable.sol
  says: cooldown starts the caller's own cooldown with no signature
  lines:
  - 92
  - 93
  has: _cooldown(_msgSender());
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  fn: name()(string)
  says: the vault's name at the block
  is: Umbrella Stake Gho Token v1
  for:
  - what
- id: asset
  call: '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  fn: asset()(address)
  says: the staked token is 0x40d16fc0…6c2f
  is: '0x40D16FC0246aD3160Ccc09B8D0D3A2cD28aE6C2f'
  for:
  - what
- id: asset-symbol
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: symbol()(string)
  says: the staked token is GHO
  is: GHO
  for:
  - what
- id: backing
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  says: the vault holds about 1.08 million GHO
  is: '1082079172234006731195099'
  for:
  - what
  - whose
- id: total-assets
  call: '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  fn: totalAssets()(uint256)
  says: all of it is counted as the stakers' assets
  is: '1082079172234006731195099'
  for:
  - what
  - whose
- id: supply
  call: '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  fn: totalSupply()(uint256)
  says: the stakers' shares outstanding at the block
  is: '1082079172234006731195099'
  for:
  - whose
- id: supply-old
  call: '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  fn: totalSupply()(uint256)
  at: 26300000
  says: 'the shares outstanding about three weeks earlier were higher: stakers have been moving'
  is: '1143434088046806729000787'
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: permit and cooldownWithPermit require ECDSA.recover to equal the named user (ERC20PermitUpgradeable:66-67, StakeToken:114-115) while approve and cooldown act for the caller: PQ-19."
  claims: "101f19f83c49f6351679a31515edfa57ea982d8fe4a6df2d5773adb3dddcc5ab"
related: []
---

## What happens

This Aave Umbrella vault holds 1.08 million GHO for its stakers, who approve or start the unstake cooldown by ECDSA signature or by direct call. A staker whose account takes real code loses only the signed paths; an EIP-7702 delegation keeps them.

## Evidence

- [permit and cooldownWithPermit](https://etherscan.io/address/0x75e8ac0c063b6966e2a9954adedf39bde9370197#code) require the ECDSA signer to be the named staker; approve and cooldown act for the caller.

## Reviewer notes

### Mechanism

The proxy runs UmbrellaStakeToken 0x75e8ac0c063b6966e2a9954adedf39bde9370197 (EIP-1967 slot), the same implementation as the Umbrella stkwaEthUSDT.v1 vault. permit (OpenZeppelin ERC20PermitUpgradeable lines 66-71) recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 148; a zero result reverts) and requires it to equal the named owner, then approves. cooldownWithPermit (StakeToken.sol lines 114-119) does the same for the named user and starts that user's cooldown. Under EIP-8151 both recoveries return nothing for an account with real code, so both revert for that staker; an EIP-7702 delegation still recovers. approve and cooldown do the same acts for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a staker with code: neither ERC-1271 selector is in the implementation's runtime code.
- Ruled out: a check another party relies on later: both signatures are checked in the call that uses them.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's ECDSA calls ecrecover with all gas.
- Ruled out: this vault is not the parent card's: its name, staked token (GHO), supply and proxy admin differ from stkwaEthUSDT.v1's; only the implementation and the vault owner are the same.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
