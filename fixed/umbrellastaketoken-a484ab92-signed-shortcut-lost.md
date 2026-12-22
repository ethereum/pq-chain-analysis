---
id: umbrellastaketoken-a484ab92-signed-shortcut-lost
format: 2
title: Umbrella stkwaEthUSDT.v1 signed paths stop for stakers with real code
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
  address: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  name: UmbrellaStakeToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x75e8ac0c063b6966e2a9954adedf39bde9370197#code
  proxy_of: '0x75e8ac0c063b6966e2a9954adedf39bde9370197'
  copies: 5
  family: 40af9270236d851a3b32875ba43de39b
  upgradeable: 'yes'
  admin: '0x7385f804bcaa42d7019299aa0857b37cde458bc3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2341
impact: liveness
action: Tell stakers whose accounts take real code to call approve and cooldown directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: impl
  storage: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000075e8ac0c063b6966e2a9954adedf39bde9370197'
  says: the proxy runs the UmbrellaStakeToken implementation 0x75e8ac0c…0197
  for:
  - evidence-1
- id: admin
  storage: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007385f804bcaa42d7019299aa0857b37cde458bc3'
  says: the proxy's admin at the block
  for:
  - notes
- id: admin-owner
  call: '0x7385f804bcaa42d7019299aa0857b37cde458bc3'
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
- id: name
  call: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  fn: name()(string)
  is: Umbrella Stake Wrapped Aave Ethereum USDT v1
  says: the vault's name at the block
  for:
  - what
- id: symbol
  call: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  fn: symbol()(string)
  is: stkwaEthUSDT.v1
  says: the vault's symbol at the block
  for:
  - notes
- id: asset
  call: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  fn: asset()(address)
  is: '0x7Bc3485026Ac48b6cf9BaF0A377477Fff5703Af8'
  says: the staked token is 0x7bc34850…3af8
  for:
  - what
- id: asset-symbol
  call: '0x7bc3485026ac48b6cf9baf0a377477fff5703af8'
  fn: symbol()(string)
  is: waEthUSDT
  says: the staked token is waEthUSDT
  for:
  - what
- id: decimals
  call: '0x7bc3485026ac48b6cf9baf0a377477fff5703af8'
  fn: decimals()(uint8)
  is: '6'
  says: waEthUSDT has 6 decimals
  for:
  - what
- id: backing
  call: '0x7bc3485026ac48b6cf9baf0a377477fff5703af8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  is: '49849936893390'
  says: the vault holds about 49.85 million waEthUSDT
  for:
  - what
  - whose
- id: total-assets
  call: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  fn: totalAssets()(uint256)
  is: '49849936893390'
  says: all of it is counted as the stakers' assets
  for:
  - what
  - whose
- id: supply
  call: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  fn: totalSupply()(uint256)
  is: '49849936893390'
  says: the stakers' shares outstanding at the block
  for:
  - whose
- id: not-paused
  call: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused at the block
  for:
  - notes
- id: owner
  call: '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a484ab92, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aave Umbrella stake token stkwaEthUSDT.v1 (EIP-1967 proxy of 0x75e8...0197; 49.85M waEthUSDT
    = totalAssets = supply, stakers'' funds; 2,341 calls in 90 days). permit and cooldownWithPermit require OZ ECDSA.recover
    == the named owner/user, no caller check before the signature, no ERC-1271; approve, cooldown and setCooldownOperator
    (then cooldownOnBehalfOf) do the same acts directly. depositWithPermit only tries the staked token''s own permit.
    Re-rated LOW -> INFORMATIONAL PQ-19 notice, impact liveness. The owner 0xd400...81a8 can pause (stops both routes
    alike); the proxy admin 0x7385...8bc3 can upgrade. Richest family copy 0x4f82...5033 left to review.rows copies.
    Refuter agreed with no objection.'
related: []
---

## What happens

This Aave Umbrella vault holds 49.85 million waEthUSDT for its stakers, who approve or start the unstake cooldown by ECDSA signature or by calling approve or cooldown. A staker whose account takes real code loses only the signed paths; an EIP-7702 delegation keeps them.

## Evidence

- [permit and cooldownWithPermit](https://etherscan.io/address/0x75e8ac0c063b6966e2a9954adedf39bde9370197#code) require the ECDSA signer to be the named staker; approve and cooldown act for the caller.

## Reviewer notes

### Mechanism

The proxy runs UmbrellaStakeToken 0x75e8ac0c063b6966e2a9954adedf39bde9370197 (EIP-1967 slot). permit (OpenZeppelin ERC20PermitUpgradeable lines 48-72) recovers the signer of the EIP-712 Permit struct with ECDSA.recover (ecrecover, ECDSA.sol line 148; a zero result reverts) and requires it to equal the owner named in the call, then approves. cooldownWithPermit (StakeToken.sol lines 93-120) recovers the signer of a CooldownWithPermit struct that binds the user, the caller, the user's cooldown nonce and a deadline, requires it to equal the user and starts that user's cooldown; there is no caller check before the signature. Under EIP-8151 both recoveries return nothing for an account with real code, so both revert for that staker; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable lines 150-154) and cooldown (ERC4626StakeTokenUpgradeable lines 92-94) do the same acts for msg.sender with no signature, and setCooldownOperator (lines 106-108) lets the staker name an operator for cooldownOnBehalfOf. The vault is not paused; its owner 0xd400fc38ed4732893174325693a63c30ee3881a8 can pause it, which stops signed and direct paths alike. The proxy admin 0x7385f804bcaa42d7019299aa0857b37cde458bc3 (owner 0x5300a1a15135ea4dc7ad5a167152c01efc9b192a) can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a staker with code: permit and cooldownWithPermit call only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: depositWithPermit as a third signed path here: it calls the staked token's own permit inside try/catch (StakeToken.sol lines 77-89) and then deposits on the caller's allowance; the recovery is the waEthUSDT token's, not this vault's, and an approve made directly serves the same deposit.
- Ruled out: a check another party relies on later: both signatures are checked in the same call that uses them.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's ECDSA calls ecrecover with all gas; the family's replay (0xb2728a6db85d32534d2b865c81f437c83c9711f702405b9287b0e41127a9ae59, root selector 0x5816d723) succeeds under EIP-8151.
- Ruled out: the 4 other addresses with this code: each is its own vault with its own stakers and its own row if in use (the study's richest is 0x4f827a63755855cdf3e8f3bcd20265c833f15033); this card is about stkwaEthUSDT.v1 alone. The earlier filed card for this address rated it LOW; the ruling in force makes a signed-shortcut notice INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
