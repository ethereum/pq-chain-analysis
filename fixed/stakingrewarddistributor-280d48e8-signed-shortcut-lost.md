---
id: stakingrewarddistributor-280d48e8-signed-shortcut-lost
format: 2
title: Zunami staking share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x280d48e85f712e067a16d6b25e7ffe261c0810bd'
  name: StakingRewardDistributor
  project: zunami
  code: verified
  code_url: https://etherscan.io/address/0x98140f01c51981596c0e8de2e69f15be1719f52d#code
  proxy_of: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  copies: 3
  family: 4dc14e5c683cde863686ca3693c47260
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x280d48e85f712e067a16d6b25e7ffe261c0810bd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000098140f01c51981596c0e8de2e69f15be1719f52d'
  says: the EIP-1967 implementation slot points to the StakingRewardDistributor code
  for:
  - notes
- id: name
  call: '0x280d48e85f712e067a16d6b25e7ffe261c0810bd'
  fn: name()(string)
  is: Zunami USD APS LP Staking
  says: the share token's name on chain names Zunami
  for:
  - project
  - what
- id: symbol
  call: '0x280d48e85f712e067a16d6b25e7ffe261c0810bd'
  fn: symbol()(string)
  is: stApsZunUSDLP
  says: the share token's symbol is stApsZunUSDLP
  for:
  - what
- id: supply
  call: '0x280d48e85f712e067a16d6b25e7ffe261c0810bd'
  fn: totalSupply()(uint256)
  is: '1173759315676205338916'
  says: about 1,173.76 shares are outstanding at the block
  for:
  - what
- id: staked
  call: '0xd9f559280c9d308549e84946c0d668a817fccfb5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x280d48e85f712e067a16d6b25e7ffe261c0810bd'
  is: '1173759315676205338916'
  says: the contract holds about 1,173.76 of the staked Zunami LP token
  for:
  - notes
- id: inherits
  source: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  file: contracts/tokenomics/staking/BaseStakingRewardDistributor.sol
  line: 19
  has: ERC20PermitUpgradeable,
  says: the staking shares inherit the permit extension
  for:
  - what
- id: permit-body
  source: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: function permit(
  says: permit is defined here and sets the allowance after the signature check
  for:
  - evidence-1
  - what
- id: recover
  source: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: approve-fn
  selector: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  fn: approve(address,uint256)
  says: the running code has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: upgrade-auth
  source: '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  file: contracts/tokenomics/staking/BaseStakingRewardDistributor.sol
  line: 106
  has: function _authorizeUpgrade(address) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: only DEFAULT_ADMIN_ROLE can authorise an upgrade of the implementation
  for:
  - notes
- id: upgrade-nonadmin
  call: '0x280d48e85f712e067a16d6b25e7ffe261c0810bd'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0x98140f01c51981596c0e8de2e69f15be1719f52d'
  - 0x
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: '0xe2517d3f0000000000000000000000000000000000000000000000000000000000000bad0000000000000000000000000000000000000000000000000000000000000000'
  says: an upgrade attempted from an address without DEFAULT_ADMIN_ROLE reverts with AccessControlUnauthorizedAccount
  for:
  - notes
- id: nonadmin-role
  call: '0x280d48e85f712e067a16d6b25e7ffe261c0810bd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000bad'
  is: false
  says: the address used for the attempt does not hold DEFAULT_ADMIN_ROLE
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
- who: r-280d48e81, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled a third time after the second card check rejected an ''only X can'' sentence: the reader
    had it backed by calls from an address without the role that revert, or reworded; SyrupBar''s ruled-out line
    about a single ecrecover was corrected (Fomoegg.sol line 114 has another, in a separate contract). Finding,
    pattern and rating unchanged.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the signer and requires it to be the holder (ERC20PermitUpgradeable.sol:66-67), approve (ERC20Upgradeable.sol:155-159) stays; no pause or other guard on permit"
  claims: "003565625cb26b66b0dbb40c4a7561264b45616764c5f374b5fff490f591b8c2"
related: []
---

## What happens

This Zunami staking contract issues transferable shares (stApsZunUSDLP) for staked LP tokens, and a holder can approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x98140f01c51981596c0e8de2e69f15be1719f52d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x98140f01c51981596c0e8de2e69f15be1719f52d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation slot points to StakingRewardDistributor (0x98140f01). BaseStakingRewardDistributor inherits ERC20PermitUpgradeable (line 19) and initialises it (line 92), so the staking shares carry permit. permit (ERC20PermitUpgradeable.sol, line 49) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 66 and requires it to equal the holder on line 67 before _approve on line 71. approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance. Neither ERC-1271 selector is in the implementation code. Under EIP-8151 the recovery returns no address for an account with real code, so that holder's permits are refused; a delegated account still recovers. At the block the contract has 1,173.76 shares outstanding against 1,173.76 staked LP tokens it holds. The implementation is UUPS; _authorizeUpgrade (BaseStakingRewardDistributor.sol, line 106) lets only DEFAULT_ADMIN_ROLE upgrade it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: another signed function: the Zunami contracts (StakingRewardDistributor, BaseStakingRewardDistributor) call no recovery; only the inherited permit does.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: an unused address: totalSupply() is 1,173,759,315,676,205,338,916 base units and the contract holds the same amount of the staked LP token.
- Ruled out: other copies of this code (the family has 3 addresses) are each their own row; this card covers this address's state only.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery through the ECDSA library, so no fixed gas amount is involved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
