---
id: intentsteller-1d2d532e-own-signature-only-exit
format: 2
title: IntentsTeller withdrawals stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the user sends the withdrawal and loses it, so its own wallet runs first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  name: IntentsTeller
  code: verified
  code_url: https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e97cafdd8772706dbc3c83d36322f7bfc0f63c7'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell vault holders to withdraw or move their shares to an account without real code before moving the signing
  account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  file: src/tellers/IntentsTeller.sol
  lines:
  - 654
  - 658
  has: address signer = ECDSA.recover(digest, sig);
  says: the signature is recovered with ECDSA and must equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-exit
  source: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  file: src/tellers/IntentsTeller.sol
  lines:
  - 588
  - 602
  has: vault.exit(withdrawData.user, withdrawData.intent.asset, assetsOut, withdrawData.user, withdrawData.intent.amountIn);
  says: after the signature check, withdraw burns the named user's shares and pays that user
  for:
  - justification
  - action
  - evidence-1
  - evidence-2
  - evidence-3
  - what
  - whose
- id: withdraw-auth
  source: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  file: src/tellers/IntentsTeller.sol
  line: 507
  has: function withdraw(ActionData calldata withdrawData) external requiresAuth returns (uint256 assetsOut) {
  says: the user sends withdraw with its signed intent
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 signature check
  for:
  - what
- id: ecrecover-gas
  source: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin, which forwards all remaining gas
  for:
  - notes
- id: exit-token
  source: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  file: src/BoringVault.sol
  lines:
  - 94
  - 105
  has: if (assetAmount > 0) asset.safeTransfer(to, assetAmount);
  says: exit burns the user's shares and pays the user through the asset token, not by calling the user's account
  for:
  - evidence-3
  - what
- id: vault
  call: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  fn: vault()(address)
  is: '0xc11fc4fa462540faa644f72628f0f06945edf2db'
  says: this teller serves the BoringVault at 0xc11f
  for:
  - what
- id: vault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc11fc4fa462540faa644f72628f0f06945edf2db'
  is: '10000000'
  says: the vault holds 10 USDC at the block
  for:
  - whose
- id: paused
  call: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  fn: isPaused()(bool)
  is: false
  says: the teller is not paused at the block
  for:
  - notes
- id: asset-usdc
  call: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  fn: assetData(address)(bool,bool,uint16)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - true
  - true
  - 0
  says: the teller allows USDC deposits and withdraws at the block
  for:
  - notes
- id: hook
  source: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  file: src/tellers/IntentsTeller.sol
  lines:
  - 428
  - 439
  has: if (beforeTransferData[from].shareUnlockTime > block.timestamp) {
  says: share transfers revert only for denied accounts, a running deposit lock or permissioned mode
  for:
  - action
- id: permissioned
  call: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  fn: permissionedTransfers()(bool)
  is: false
  says: share transfers are not restricted to permissioned operators at the block
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own code vouches; an EIP-7702
    delegation still works
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A user sends its signed withdrawal to this vault teller; the signature must recover to that user, with no ERC-1271 path, and the vault burns the shares to pay the user. The user sends the call and loses the payout if the signature fails, so its own wallet runs first and vouches.

## Evidence

- [withdraw](https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code) recovers the signature with ECDSA, requires it to equal the user named, then burns their shares to pay them.
- [withdraw](https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code) is sent by the user with its signed intent, and the payout goes back to that same user.
- [exit](https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code) burns the named user's shares and pays them through the asset token, not by calling the user's account.

## Reviewer notes

### Mechanism

withdraw (IntentsTeller.sol 507-513) takes the user's signed intent from the user itself. _verifySignedMessage (638-670) hashes the EIP-712 intent fields (not user or rate), recovers with ECDSA.recover (654) and reverts IntentsTeller__InvalidSignature unless signer == user (656-658); no ERC-1271 call exists. _erc20Withdraw (580-604) checks allowWithdraws, verifies the signature (588) and calls vault.exit(user, asset, assetsOut, user, amountIn) (602); BoringVault.exit (94-105) burns the user's shares and calls asset.safeTransfer(user, assetsOut), the asset token, not the user's account. Under EIP-8151 ecrecover returns no address for a signer with real code (an EIP-7702 delegation still recovers), so ECDSA.recover reverts. The user sends withdraw and loses its payout if the signature fails, so its own wallet runs first in that transaction and vouches: covered by the amended text. At the block: not paused; assetData[USDC] allows deposits and withdraws; permissionedTransfers false; the vault holds 10 USDC and has issued shares. Share transfers are ERC20 transfers gated by beforeTransfer (428-439), reverting only for denied accounts, a running one-day lock or permissioned mode, so a holder who can still make calls can move shares to a fresh account and exit there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the only check is ECDSA.recover compared to user (638-658); the runtime code has no isValidSignature selector.
- Ruled out: A withdrawal without a signature: withdraw always verifies the signed intent (588).
- Ruled out: A set party in between: the signer sends the call itself, so its wallet has its turn before the check.
- Ruled out: Funds locked: shares are transferable ERC20; permissionedTransfers is false and beforeTransfer (428-439) blocks only denied accounts, a running lock or permissioned mode, so a holder who can call can move shares to a fresh account - liveness.
- Ruled out: The path closed: isPaused false, assetData[USDC] allows deposits and withdraws, and the owner is a live EOA.
- Ruled out: A failure with nobody migrating: no real transaction is in the study's tables and the recovery is not gas-capped.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
