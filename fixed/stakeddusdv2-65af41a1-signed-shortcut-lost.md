---
id: stakeddusdv2-65af41a1-signed-shortcut-lost
format: 2
title: 'Staked dUSD (dormant): permits stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only permits of share holders who move to real code stop; approve still works, and no shares exist
  at the block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  name: StakedDUSDV2
  code: verified
  code_url: https://etherscan.io/address/0x65af41a1c7c520c7d5603968906f5c2385409059#code
  copies: 8
  family: f0dae5c01f1d63d94fe2a2dc7c964f33
  upgradeable: 'no'
  admin: '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  fn: name()(string)
  is: Staked dUSD
  says: the share token's name is Staked dUSD
  for:
  - what
- id: share-src
  source: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  file: src/StakedDUSD.sol
  lines:
  - 67
  - 71
  has: ERC20("Staked dUSD", "sDUSD") ERC4626(_asset) ERC20Permit("sDUSD")
  says: the vault's shares are built on OpenZeppelin's ERC20Permit
  for:
  - what
- id: permit-recover
  source: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 67
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");
    _approve(owner, spender, value);'
  says: permit recovers the signer with ECDSA, requires it to be the owner named in the call, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-recovery
  source: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: ecrecover is called with all gas and a zero recovery is reported as InvalidSignature
  for:
  - justification
  - what
- id: zero-revert
  source: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: that error makes recover revert
  for:
  - justification
  - what
- id: approve
  source: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder's account through the legacy ERC-1271 interface
  for:
  - what
- id: no-pause
  selector: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  fn: paused()
  absent: true
  says: the code has no pause switch
  for:
  - notes
- id: supply
  call: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - justification
  - what
- id: asset
  call: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  fn: asset()(address)
  is: '0x02F5241ac8e4F4e0f64c2e548831D6396786002F'
  says: the vault's asset is dUSD at 0x02f5241a
  for:
  - evidence-2
  - what
- id: asset-bal
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65af41a1c7c520c7d5603968906f5c2385409059'
  is: '0'
  says: the vault holds no dUSD
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65af41a1c7c520c7d5603968906f5c2385409059'
  is: '0'
  says: the vault holds no ETH
  for:
  - notes
- id: dusd-supply
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no dUSD exists at the block
  for:
  - evidence-2
  - what
- id: dusd-minter
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  fn: minter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: dUSD has no minter at the block
  for:
  - evidence-2
  - what
- id: mint-src
  source: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  file: src/dUSD.sol
  lines:
  - 27
  - 29
  has: if (msg.sender != minter) revert OnlyMinter(); _mint(to, amount);
  says: only the minter can mint dUSD
  for:
  - what
- id: set-minter-src
  source: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  file: src/dUSD.sol
  lines:
  - 22
  - 24
  has: function setMinter(address newMinter) external onlyOwner {
  says: dUSD's owner sets the minter
  for:
  - evidence-2
  - what
- id: dusd-owner
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  fn: owner()(address)
  is: '0x27150E9b3290015fDfbe43Ff60Cff866a124BAa0'
  says: dUSD's owner is 0x27150e9b
  for:
  - evidence-2
  - what
- id: set-minter-sim
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  data: '0xfca3b5aa00000000000000000000000027150e9b3290015fdfbe43ff60cff866a124baa0'
  from: '0x27150E9b3290015fDfbe43Ff60Cff866a124BAa0'
  is: 0x
  says: a setMinter call from dUSD's owner succeeds at the block
  for:
  - evidence-2
  - what
- id: set-minter-other
  call: '0x02f5241ac8e4f4e0f64c2e548831d6396786002f'
  data: '0xfca3b5aa00000000000000000000000027150e9b3290015fdfbe43ff60cff866a124baa0'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: caller is not the owner
  says: a setMinter call from another address reverts
  for:
  - what
- id: vault-admin
  call: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x27150E9b3290015fDfbe43Ff60Cff866a124BAa0'
  is: true
  says: 0x27150e9b holds the vault's admin role
  for:
  - notes
- id: deposit-open
  source: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC4626.sol
  lines:
  - 153
  - 157
  has: _deposit(_msgSender(), receiver, assets, shares);
  says: deposit mints shares to the receiver through _deposit
  for:
  - notes
- id: deposit-restrict
  source: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  file: src/StakedDUSD.sol
  lines:
  - 208
  - 210
  has: if (hasRole(SOFT_RESTRICTED_STAKER_ROLE, caller) || hasRole(SOFT_RESTRICTED_STAKER_ROLE, receiver)) {
  says: _deposit reverts when the caller or receiver holds the soft-restricted staker role
  for:
  - notes
- id: max-deposit
  call: '0x65af41a1c7c520c7d5603968906f5c2385409059'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: maxDeposit returns the uint256 maximum for a sample address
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
- who: r-65af41a1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakedDUSDV2 (0x65af41a1), Staked dUSD (sDUSD): an ERC4626 vault built on OpenZeppelin 4.9 ERC20Permit.
    Its permit recovers the signer with ECDSA and requires it to equal the owner before setting the allowance. When
    ecrecover returns zero, recover reverts, so permit stops for holders whose accounts take real code. approve
    does the same act by a direct call, and an EIP-7702 delegation still recovers. There is no ERC-1271 path and
    no pause switch. The vault is dormant at block 26,438,999: it has no shares and holds no ETH and no dUSD. Its
    asset, dUSD (0x02f5241a), has no supply and no minter. dUSD''s owner, 0x27150e9b, also holds the vault''s admin
    role and can name a minter with setMinter (checked by a simulated call). Deposits have no cap. Rated INFORMATIONAL,
    PQ-19, signed-shortcut-lost, confirmed. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only permit beside direct approve; pinned checks establish zero supplies, unset minter and owner restart authority; no duplicate is listed."
  claims: "9312d683a97283a3b2033ed41a07d0a6b22a2167edbb5b2ac758a73d6e6c4795"
related: []
---

## What happens

Staked dUSD lets share holders approve spenders by ECDSA permit or by approve. Holders whose accounts take real code lose permit and keep approve; an EIP-7702 delegation keeps working. It is dormant: no shares and no dUSD exist, and dUSD has no minter; dUSD's owner can name one.

## Evidence

- [permit](https://etherscan.io/address/0x65af41a1c7c520c7d5603968906f5c2385409059#code) sets an allowance only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.
- [dUSD](https://etherscan.io/address/0x02f5241ac8e4f4e0f64c2e548831d6396786002f#code), the vault's asset, has no supply and no minter; its owner can set one with setMinter.

## Reviewer notes

### Mechanism

StakedDUSDV2 extends StakedDUSD, an ERC4626 vault built on OpenZeppelin 4.9 ERC20Permit (shares named Staked dUSD, sDUSD). permit (ERC20Permit.sol, lines 57-67) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover reports InvalidSignature (ECDSA.sol, lines 139-141) and recover reverts with 'ECDSA: invalid signature' (lines 26-27, 151-153), so permit reverts. approve (ERC20.sol, lines 136-139) sets the same allowance for the caller with no signature, so the act stays open by a direct call. An EIP-7702 delegation still recovers. At block 26,438,999 the vault has no shares; its asset dUSD (0x02f5241a) has no supply, and its minter is unset; mint accepts only the minter (dUSD.sol, lines 27-29), and dUSD's owner 0x27150e9b, also the vault's admin, can name a minter with setMinter (lines 22-24; a simulated call from the owner succeeds, one from another address reverts). deposit (ERC4626.sol, lines 153-157) mints shares through _deposit, which rejects a caller or receiver holding SOFT_RESTRICTED_STAKER_ROLE (StakedDUSD.sol, lines 208-210); maxDeposit for a sample address is unlimited.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit recovers with ECDSA only (ERC20Permit.sol, lines 64-65).
- Ruled out: a rated issue: ecrecover is called through Solidity with all gas forwarded (ECDSA.sol, line 139), and no party holds a signature the vault checks later; nothing breaks with nobody migrating.
- Ruled out: a path closed for good: permit has no guard beyond its deadline, the code has no paused() function, and dUSD's owner can set a minter so that shares can be minted by deposit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
