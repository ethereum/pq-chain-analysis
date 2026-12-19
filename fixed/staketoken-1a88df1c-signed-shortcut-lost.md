---
id: staketoken-1a88df1c-signed-shortcut-lost
format: 2
title: stkGHO permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d'
  name: StakeToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x50f9d4e28309303f0cdcac8af0b569e8b75ab857#code
  proxy_of: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd3cf979e676265e4f6379749dece4708b9a22476'
value:
  usd: 11726911
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000050f9d4e28309303f0cdcac8af0b569e8b75ab857'
  says: stkGHO is an EIP-1967 proxy of the StakeToken logic 0x50f9…b857
  for:
  - notes
- id: permit-recover
  source: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  file: src/contracts/ERC20Permit.sol
  lines:
  - 65
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner);
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  file: src/contracts/ERC20Permit.sol
  line: 70
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  file: src/contracts/ERC20.sol
  lines:
  - 153
  - 155
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stake-mint
  source: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  file: src/contracts/StakeToken.sol
  lines:
  - 368
  - 370
  has: _mint(to, sharesToMint.toUint104()); STAKED_TOKEN.safeTransferFrom(from, address(this), amount);
  says: staking takes the staker's GHO and mints stkGHO to the receiver
  for:
  - what
  - whose
- id: staked
  call: '0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d'
  fn: STAKED_TOKEN()(address)
  is: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  says: the staked token is GHO
  for:
  - what
- id: name
  call: '0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d'
  fn: symbol()(string)
  is: stkGHO
  says: the token's symbol is stkGHO
  for:
  - notes
- id: supply
  call: '0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d'
  fn: totalSupply()(uint256)
  is: '11741726047880240325575549'
  says: the stkGHO outstanding at the block
  for:
  - whose
- id: backing
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d'
  is: '11741726047880240325575549'
  says: 'the GHO held equals the stkGHO outstanding: it backs the holders'' stakes'
  for:
  - whose
- id: rate
  call: '0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d'
  fn: getExchangeRate()(uint216)
  is: '1000000000000000000'
  says: one stkGHO is one GHO at the block
  for:
  - notes
- id: not-slashing
  call: '0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d'
  fn: inPostSlashingPeriod()(bool)
  is: 'false'
  says: no slashing period is open at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  has: 1626ba7e
  absent: true
  says: the logic's runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  has: 20c13b0b
  absent: true
  says: the logic's runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed logic
  for:
  - notes
- id: claim-helper
  source: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  file: src/contracts/StakeToken.sol
  lines:
  - 67
  - 68
  has: modifier onlyClaimHelper() { require(msg.sender == getAdmin(CLAIM_HELPER_ROLE), 'CALLER_NOT_CLAIM_HELPER');
  says: the on-behalf functions are gated by the claim-helper role, not a signature
  for:
  - notes
- id: stake-with-permit
  source: '0x50f9d4e28309303f0cdcac8af0b569e8b75ab857'
  file: src/contracts/StakeToken.sol
  lines:
  - 140
  - 155
  has: IERC20Permit(address(STAKED_TOKEN)).permit(
  says: stakeWithPermit calls GHO's permit in a try and stakes by allowance either way
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a88df1c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (the live stkGHO; the row filed for copy 0xb739...948c was removed as unused).
    Aave stkGHO proxy of StakeToken 0x50f9...b857 (proxy admin owned by the Aave governance executor): permit is
    its only signature recovery, ECDSA only, reverting on a zero recovery; approve sets the same allowance directly;
    cooldown and claim-on-behalf are role-gated, stakeWithPermit uses GHO''s own permit. 11,741,726 stkGHO outstanding
    backed by the GHO held: stakers'' money. INFORMATIONAL PQ-19 notice, as the row was added; project aave. Refuter
    agreed with no objection; reader read the sheet.'
related: []
---

## What happens

Aave's stkGHO holds staked GHO and lets a holder approve a spender of its stkGHO with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x50f9d4e28309303f0cdcac8af0b569e8b75ab857#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

stkGHO is an EIP-1967 proxy running StakeToken. permit (ERC20Permit.sol lines 46-71) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 142; a zero result reverts) and requires it to equal the owner named in the call (lines 65-68), then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; a 7702 delegation still recovers. approve (ERC20.sol lines 153-157) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. stake (StakeToken.sol 128-130, _stake 348-373) takes GHO from the caller and mints stkGHO to the receiver; at the block the GHO held equals the stkGHO supply (11,741,726) at an exchange rate of 1. Every other function (stake, cooldown, redeem, claimRewards) acts for msg.sender; the on-behalf variants are gated by the claim-helper role, not by a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the logic's runtime code.
- Ruled out: another signed path in this contract: cooldown, redeem and claimRewards act for the caller; cooldownOnBehalfOf, redeemOnBehalf and claimRewardsOnBehalf require the claim-helper role, not a signature; there is no signed delegation function.
- Ruled out: stakeWithPermit: it calls GHO's own permit inside a try that ignores its failure and then pulls GHO by allowance, so that recovery is GHO's, not this contract's; a prior GHO approve keeps staking open.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause or slashing state that closes approve: approve has no such gate, and inPostSlashingPeriod is false at the block.
- Ruled out: the unused copy 0xb73908d2…948c runs the same logic with zero supply; it is its own row and holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
