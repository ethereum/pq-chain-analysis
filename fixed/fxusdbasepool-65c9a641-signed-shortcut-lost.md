---
id: fxusdbasepool-65c9a641-signed-shortcut-lost
format: 2
title: f(x) Stability Pool share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65c9a641afceb9c0e6034e558a319488fa0fa3be'
  name: FxUSDBasePool
  code: verified
  code_url: https://etherscan.io/address/0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9#code
  proxy_of: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9b54b7703551d9d0ced177a78367560a8b2edda4'
value:
  usd: 7171837
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; a 7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x65c9a641afceb9c0e6034e558a319488fa0fa3be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  says: the proxy runs FxUSDBasePool at 0x9cfefd90
  for:
  - notes
- id: inherits
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: project/contracts/core/FxUSDBasePool.sol
  lines:
  - 25
  - 26
  has: ERC20PermitUpgradeable,
  says: the pool's share token inherits OpenZeppelin's ERC20 permit
  for:
  - notes
- id: permit-fn
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: permit-recover
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all gas
  for:
  - what
- id: permit-match
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - what
- id: approve
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-permit
  selector: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - notes
- id: sel-approve
  selector: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  fn: approve(address,uint256)
  says: approve is in the deployed implementation
  for:
  - notes
- id: no-1271
  bytecode: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: deposit
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: project/contracts/core/FxUSDBasePool.sol
  lines:
  - 281
  - 296
  has: _mint(receiver, amountSharesOut);
  says: any caller deposits a valid token and the receiver gets shares
  for:
  - whose
- id: valid-token
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: project/contracts/core/FxUSDBasePool.sol
  lines:
  - 157
  - 159
  has: if (token != stableToken && token != yieldToken) {
  says: 'the only deposit gate is the token: the stable or the yield token'
  for:
  - whose
- id: redeem-own
  source: '0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9'
  file: project/contracts/core/FxUSDBasePool.sol
  lines:
  - 314
  - 337
  has: _burn(caller, amountSharesToRedeem);
  says: a holder redeems its own shares for the pool's tokens
  for:
  - whose
- id: supply
  call: '0x65c9a641afceb9c0e6034e558a319488fa0fa3be'
  fn: totalSupply()(uint256)
  is: '49883388483799893412580477'
  says: 49.88M fxSP shares exist at the block
  for:
  - whose
- id: yield-token
  call: '0x65c9a641afceb9c0e6034e558a319488fa0fa3be'
  fn: yieldToken()(address)
  is: '0x085780639cc2cacd35e474e71f4d000e2405d8f6'
  says: the yield token is fxUSD
  for:
  - notes
- id: fxusd-held
  call: '0x085780639cc2cacd35e474e71f4d000e2405d8f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65c9a641afceb9c0e6034e558a319488fa0fa3be'
  is: '12229044761957315736283196'
  says: the pool holds 12.23M fxUSD
  for:
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65c9a641afceb9c0e6034e558a319488fa0fa3be'
  is: '7173654141554'
  says: the pool holds 7.17M USDC
  for:
  - whose
- id: pa-owner
  call: '0x9b54b7703551d9d0ced177a78367560a8b2edda4'
  fn: owner()(address)
  is: '0x68863fb8855b04509a835082478d6e3d0be4e61a'
  says: the proxy admin is owned by 0x68863fb8
  for:
  - notes
- id: pa-timelock
  call: '0x68863fb8855b04509a835082478d6e3d0be4e61a'
  fn: getMinDelay()(uint256)
  is: '259200'
  says: the proxy admin's owner is a timelock with a three-day minimum delay
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65c9a641, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: f(x) Stability Pool (fxSP) proxy in use (the implementation row 0x9cfe...97f9
    was removed). permit (OpenZeppelin 5.4.0) is its only ECDSA path, reverting on a zero recovery, with no ERC-1271
    selector; approve works directly; no other signed path or pause. Proxy admin owned by a 3-day timelock. Holds
    12.23M fxUSD and 7.17M USDC of depositors'' money. INFORMATIONAL PQ-19, as the row was added. Refuter agreed
    with no objection (it also confirmed a permit works for an EIP-7702-delegated owner); reader read the sheet.'
related: []
---

## What happens

The f(x) Stability Pool share token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps the signature working.

## Evidence

- [permit](https://etherscan.io/address/0x9cfefd90d4c8428d4cbac9baaa6d52c6ba7897f9#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs FxUSDBasePool at 0x9cfefd90 (EIP-1967 slot), which inherits OpenZeppelin 5.4.0 ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol lines 47-70) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 148), reverts unless the signer equals the owner (lines 65-67), then sets the allowance (line 69). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; a 7702 delegation still recovers. approve (ERC20Upgradeable.sol lines 143-145) sets the caller's own allowance with no signature, so the same act stays open by a direct call. No other function of the pool recovers a signature. Anyone can deposit USDC or fxUSD and receive shares (lines 281-298, 157-161); a holder redeems its own shares after a cool-down (lines 314-352). At the block the pool has 49.88M fxSP shares and holds 12.23M fxUSD and 7.17M USDC. The proxy admin's owner is a timelock with a three-day minimum delay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls Solidity's ecrecover, which forwards all gas (ECDSA.sol line 148).
- Ruled out: another signed path: the pool's own source has no other recovery; its only signature check is the inherited permit.
- Ruled out: a pause gate on approve or permit: neither has a modifier, and FxUSDBasePool has no pause.
- Ruled out: the implementation 0x9cfefd90 has its own card; this card is the proxy that holds the funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
