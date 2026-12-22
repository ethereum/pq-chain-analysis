---
id: lightswapusdcearnvault-285ac30e-signed-shortcut-lost
format: 2
title: LightSwap vault holders with real code lose signed exits, not direct ones
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed exits; it still redeems or withdraws
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  name: LightSwapUsdcEarnVault
  code: verified
  code_url: https://etherscan.io/address/0x285ac30e35d61cb0bed01198bf46c77adfcb3305#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders whose accounts will take real code to redeem or withdraw themselves, or through an approved
  spender, not by signature.
evidence_level: source
checks:
- id: rec-redeem
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: project/contracts/LightSwapUsdcEarnVault.sol
  line: 412
  has: (address signer, ECDSA.RecoverError recoverError,) = ECDSA.tryRecover(digest, signature);
  says: redeemWithSignature recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: cmp-redeem
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: project/contracts/LightSwapUsdcEarnVault.sol
  line: 413
  has: if (recoverError != ECDSA.RecoverError.NoError || signer != owner) {
  says: redeemWithSignature reverts unless the recovered address is the owner named
  for:
  - evidence-1
  - justification
  - what
- id: rec-withdraw
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: project/contracts/LightSwapUsdcEarnVault.sol
  line: 455
  has: (address signer, ECDSA.RecoverError recoverError,) = ECDSA.tryRecover(digest, signature);
  says: withdrawWithSignature recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: cmp-withdraw
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: project/contracts/LightSwapUsdcEarnVault.sol
  line: 456
  has: if (recoverError != ECDSA.RecoverError.NoError || signer != owner) {
  says: withdrawWithSignature reverts unless the recovered address is the owner named
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls ecrecover and asks no ERC-1271 contract
  for:
  - evidence-1
  - what
- id: signed-burn
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: project/contracts/LightSwapUsdcEarnVault.sol
  lines:
  - 425
  - 427
  has: _burn(owner, shares);
  says: the signed redeem burns the owner's shares and sends the asset to the receiver
  for:
  - what
  - whose
- id: direct-redeem
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: project/contracts/LightSwapUsdcEarnVault.sol
  lines:
  - 351
  - 367
  has: _withdraw(_msgSender(), receiver, owner, assets, shares);
  says: redeem pays out the owner's shares for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-withdraw
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: project/contracts/LightSwapUsdcEarnVault.sol
  lines:
  - 333
  - 349
  has: _withdraw(_msgSender(), receiver, owner, assets, shares);
  says: withdraw pays out the owner's assets for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC4626.sol
  lines:
  - 286
  - 288
  has: _spendAllowance(owner, caller, shares);
  says: a caller other than the owner needs the owner's allowance; the owner itself needs none
  for:
  - action
  - evidence-2
- id: deposit-mint
  source: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC4626.sol
  lines:
  - 270
  - 271
  has: _mint(receiver, shares);
  says: deposits mint shares to the depositor's receiver, so the vault's assets belong to its share holders
  for:
  - whose
- id: supply
  call: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  fn: totalSupply()(uint256)
  is: '14523287891255392595'
  says: the vault has shares outstanding at the block
  for:
  - evidence-3
- id: nonce-used
  call: '0x285ac30e35d61cb0bed01198bf46c77adfcb3305'
  fn: nonces(address)(uint256)
  args:
  - '0x6199a011dc24c30054672fba2c31795785b16b17'
  is: '2'
  says: the vault accepted two signed requests from holder 0x6199...6b17
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-285ac30e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LightSwap USDC vault: redeemWithSignature and withdrawWithSignature need the ECDSA result to
    be the owner, beside redeem and withdraw by the owner or an approved spender; shares are outstanding and one
    holder has used the signed path twice. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both signed exits need tryRecover == owner (cmp-redeem, cmp-withdraw); redeem and withdraw pay out for the owner directly (direct-redeem, direct-withdraw)"
  claims: "f3dd93f4f2233828839ab4c75bd280c4fbd4f8ca7ff5969b7f336d278b318375"
related: []
---

## What happens

The vault pays out a holder's shares when the holder calls it, or when anyone submits a request the holder signed with ECDSA. A holder whose account takes real code loses the signed route and keeps the direct one; an EIP-7702 delegation keeps both.

## Evidence

- [redeemWithSignature](https://etherscan.io/address/0x285ac30e35d61cb0bed01198bf46c77adfcb3305#code) and withdrawWithSignature recover the signature with ECDSA and revert unless it is the named owner.
- [redeem](https://etherscan.io/address/0x285ac30e35d61cb0bed01198bf46c77adfcb3305#code) and withdraw let the owner, or a spender it approved, take its shares out with no signature.
- The [vault](https://etherscan.io/address/0x285ac30e35d61cb0bed01198bf46c77adfcb3305#code) has shares outstanding, and one holder has already made two signed requests it accepted.

## Reviewer notes

### Mechanism

redeemWithSignature (lines 389-430) and withdrawWithSignature (432-473) check the deadline, a non-zero amount and receiver, accrue the fee, build an EIP-712 digest over owner, amount, receiver, the owner's nonce and the deadline, and call OpenZeppelin ECDSA.tryRecover, which uses Solidity ecrecover with all gas (ECDSA.sol line 190). They revert unless the recovered address is the owner named (413, 456), then apply the same instant-liquidity limits as the direct path, bump nonces[owner], burn the owner's shares and send the asset to the receiver. The direct twins redeem (351-367) and withdraw (333-349) go through ERC4626._withdraw, which spends an allowance only when the caller is not the owner (ERC4626.sol 286-288). Neither signed function has a pause flag; the only guards are per call. At the block nonces[0x6199...6b17] is 2: two signed requests of that holder were accepted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for owners with code: tryRecover only calls ecrecover.
- Ruled out: a fixed gas budget: ecrecover gets all gas, so nothing fails with nobody migrating; the family has no replays.
- Ruled out: a pause or closed window on the signed path: none in redeemWithSignature or withdrawWithSignature (lines 389-473).
- Ruled out: the old LOW rating: losing a shortcut only after the holder migrates is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
