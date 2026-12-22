---
id: ybusd-fa59075d-signed-shortcut-lost
format: 2
title: ybUSD permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa59075dfce274e028b58bddfcc3d709960f594a'
  name: YBUSD
  code: verified
  code_url: https://etherscan.io/address/0xd501a4d2141799f3228c40af972df622c632b7ce#code
  proxy_of: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  copies: 1
  upgradeable: 'yes'
  admin: '0x65b5cfaad25c39063a248684da546cab1cc46cf5'
value:
  usd: 2603151
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-gates
  source: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  file: src/YBUSD.sol
  lines:
  - 329
  - 340
  has: return ERC20Upgradeable.approve(spender, value);
  says: approve carries the same pause and blacklist gates as permit and then sets the caller's allowance
  for:
  - action
  - justification
  - what
- id: permit-gates
  source: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  file: src/YBUSD.sol
  lines:
  - 365
  - 380
  has: ERC20PermitUpgradeable.permit(owner, spender, value, deadline, v, r, s);
  says: permit is the OpenZeppelin permit under the pause and blacklist gates
  for:
  - notes
- id: deposit-mint
  source: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  file: src/YBUSD.sol
  lines:
  - 209
  - 212
  has: _mint(_msgSender(), sDaiAmount);
  says: deposits put DAI into sDAI and mint the sDAI amount as ybUSD to the depositor
  for:
  - what
  - whose
- id: upgrade-auth
  source: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  file: src/YBUSD.sol
  lines:
  - 386
  - 388
  has: ) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: an upgrade needs DEFAULT_ADMIN_ROLE
  for:
  - admin
- id: impl
  storage: '0xfa59075dfce274e028b58bddfcc3d709960f594a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d501a4d2141799f3228c40af972df622c632b7ce'
  says: the proxy runs YBUSD at 0xd501a4d2…b7ce
  for:
  - notes
- id: admin-count
  call: '0xfa59075dfce274e028b58bddfcc3d709960f594a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - admin
- id: admin-member
  call: '0xfa59075dfce274e028b58bddfcc3d709960f594a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x65b5cfaad25c39063a248684da546cab1cc46cf5'
  says: the DEFAULT_ADMIN_ROLE holder
  for:
  - admin
- id: admin-code
  code: '0x65b5cfaad25c39063a248684da546cab1cc46cf5'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: admin-nonce
  nonce: '0x65b5cfaad25c39063a248684da546cab1cc46cf5'
  is: 29
  says: the admin account has nonce 29
  for:
  - notes
- id: name
  call: '0xfa59075dfce274e028b58bddfcc3d709960f594a'
  fn: name()(string)
  is: Veno Yield Bearing USD Token
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0xfa59075dfce274e028b58bddfcc3d709960f594a'
  fn: totalSupply()(uint256)
  is: '2201322366141147793833788'
  says: the ybUSD outstanding at the block
  for:
  - whose
- id: backing
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa59075dfce274e028b58bddfcc3d709960f594a'
  is: '2201322366141147793833788'
  says: 'the sDAI held equals the ybUSD outstanding: it backs the holders'' tokens'
  for:
  - what
  - whose
- id: sdai
  call: '0xfa59075dfce274e028b58bddfcc3d709960f594a'
  fn: sDai()(address)
  is: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  says: the token deposits into sDAI at 0x83f20f44…beea
  for:
  - notes
- id: not-paused
  call: '0xfa59075dfce274e028b58bddfcc3d709960f594a'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  has: 20c13b0b
  absent: true
  says: the implementation's runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xd501a4d2141799f3228c40af972df622c632b7ce'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa59075d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: the YBUSD (''Veno Yield Bearing USD Token'') UUPS proxy in use, implementation
    0xd501...b7ce (whose own row is removed). permit requires ECDSA.recover == owner, no ERC-1271; approve does
    the same under the same pause/blacklist checks (not paused). INFORMATIONAL PQ-19 notice, impact liveness. Holds
    2,201,322 sDAI (= supply = totalSDai, ~$2.6M), depositors'' funds. Upgrades need DEFAULT_ADMIN_ROLE, one holder
    0x65b5...6cf5 (plain account, nonce 29), stated by the author under facts with a check since the tool read no
    admin. Refuter agreed with no objection.'
related: []
---

## What happens

This Veno token holds sDAI for its depositors and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xd501a4d2141799f3228c40af972df622c632b7ce#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0xd501a4d2141799f3228c40af972df622c632b7ce (YBUSD). permit (YBUSD.sol lines 365-381) applies whenNotPaused and the blacklist check to owner and spender, then calls ERC20PermitUpgradeable.permit (lines 49-72), which hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 142; a zero result reverts) and requires it to equal the owner, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (YBUSD.sol lines 329-341, under the same pause and blacklist gates; ERC20Upgradeable lines 155-157) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. deposit and swapAndDeposit (YBUSD.sol lines 165-215) take the depositor's DAI, USDC or USDT, deposit DAI into sDAI and mint the sDAI amount as ybUSD to the depositor; at the block the proxy holds 2,201,322 sDAI, equal to its ybUSD supply and to totalSDai, so the money is the holders'. The token is upgradeable (UUPS): _authorizeUpgrade needs DEFAULT_ADMIN_ROLE, held by one account, 0x65b5cfaad25c39063a248684da546cab1cc46cf5, which has no code and has nonce 29.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause or blacklist that closes permit but not approve: both carry whenNotPaused and the same blacklist check on the owner (the caller of approve) and the spender, and paused() is false at the block.
- Ruled out: the implementation 0xd501a4d2141799f3228c40af972df622c632b7ce as its own row: its initializers are disabled and it holds nothing; its row was removed and this proxy is the code in use.
- Ruled out: an admin key that changes the outcome: the single DEFAULT_ADMIN_ROLE holder (an account without code) can pause, blacklist or upgrade, but no admin key is checked by signature, so EIP-8151 does not touch it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
