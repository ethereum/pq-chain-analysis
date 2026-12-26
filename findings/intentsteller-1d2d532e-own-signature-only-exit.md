---
id: intentsteller-1d2d532e-own-signature-only-exit
format: 2
title: IntentsTeller withdrawals stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user moves their account to real code; an authorized solver sends the call, so the
  user cannot vouch.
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
unfixed: no-vouch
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
  - action
  - evidence-1
  - evidence-3
  - what
  - whose
- id: withdraw-auth
  source: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  file: src/tellers/IntentsTeller.sol
  line: 507
  has: function withdraw(ActionData calldata withdrawData) external requiresAuth returns (uint256 assetsOut) {
  says: withdraw is gated by requiresAuth
  for:
  - evidence-2
  - justification
  - what
- id: auth-check
  source: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  file: lib/solmate/src/auth/Auth.sol
  lines:
  - 24
  - 36
  has: return (address(auth) != address(0) && auth.canCall(user, address(this), functionSig)) || user == owner;
  says: the gate admits only the owner or an account the authority permits
  for:
  - evidence-2
  - justification
  - what
- id: sender-reverts
  call: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  data: '0xdace7575000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: UNAUTHORIZED
  says: an account that is neither the owner nor authorized cannot send withdraw
  for:
  - evidence-2
  - justification
  - what
- id: owner-sends
  call: '0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246'
  data: '0xdace7575000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7E97CaFdd8772706dbC3c83d36322f7BfC0f63C7'
  reverts_with: '0xd0c11833'
  says: the owner passes the sender gate and reaches the asset check
  for:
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
reviews:
- who: r-1d2d532e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: IntentsTeller 0x1d2d532e (verified, not a proxy): withdraw (IntentsTeller.sol 507-513) is requiresAuth;
    Auth admits only the owner or the authority, and _verifySignedMessage (638-670) recovers with ECDSA and requires
    signer == user, with no ERC-1271 path. vault.exit (BoringVault.sol 94-105) burns the user''s shares and pays
    them through the asset token, not the user''s account. PQ-16 migration notice, INFORMATIONAL, impact liveness
    (shares are transferable; the teller is not paused and USDC is allowed), unfixed: no-vouch: the user whose signature
    is required loses, an authorized solver sends withdraw, and the user cannot send it. The vault holds 10 USDC
    and the teller holds no ETH. Refuter agreed with no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is requiresAuth and recovers ECDSA==user with no ERC-1271 path; vault.exit pays via the asset token; shares transferable, not paused; no other card."
  claims: "39054687bda997d1a6dee4c928a26bf4d7cdd58f4629b4722430d3443d251f72"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is requiresAuth and recovers ECDSA==user with no ERC-1271 path; vault.exit pays via the asset token; shares transferable, not paused; no other card."
  claims: "39054687bda997d1a6dee4c928a26bf4d7cdd58f4629b4722430d3443d251f72"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An authorized solver sends the call and is paid nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "1bc229dd289da80654c67a2bb2c6607467c61030876136cf0f8933532a5eef7d"
related: []
---

## What happens

An authorized solver submits a user's signed withdrawal to this vault teller; the signature must recover to that user, with no ERC-1271 path, and the vault burns their shares to pay them. The solver sends it, so a user whose account takes real code cannot vouch. An EIP-7702 delegation still works.

## Evidence

- [withdraw](https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code) recovers the signature with ECDSA, requires it to equal the user named, then burns their shares to pay them.
- [Auth](https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code) gates withdraw to the owner or an account the authority permits; a call from another account reverts UNAUTHORIZED.
- [exit](https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code) burns the named user's shares and pays them through the asset token, not by calling the user's account.

## Reviewer notes

### Mechanism

withdraw (IntentsTeller.sol 507-513) is requiresAuth: Auth.isAuthorized (Auth.sol 24-36) admits only msg.sender == owner or authority.canCall(msg.sender, this, msg.sig); withdraw reverts UNAUTHORIZED from any other caller, while the owner's call passes the gate. _verifySignedMessage (638-670) hashes the EIP-712 intent fields (not user or rate), recovers with ECDSA.recover (654) and reverts IntentsTeller__InvalidSignature unless signer == user (656-658); no ERC-1271 call exists. _erc20Withdraw (580-604) checks allowWithdraws, verifies the signature (588) and calls vault.exit(user, asset, assetsOut, user, amountIn) (602); BoringVault.exit (94-105) burns the user's shares and calls asset.safeTransfer(user, assetsOut), the asset token, not the user's account. Under EIP-8151 ecrecover returns no address for a signer with real code (an EIP-7702 delegation still recovers), so ECDSA.recover reverts. Only an authorized solver can send withdraw. The vault pays the user and the solver nothing, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. At the block: not paused; assetData[USDC] allows deposits and withdraws; permissionedTransfers false; the vault holds 10 USDC and has issued shares. Share transfers are ERC20 transfers gated by beforeTransfer (428-439), reverting only for denied accounts, a running one-day lock or permissioned mode, so a holder who can still make calls can move shares to a fresh account and exit there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the only check is ECDSA.recover compared to user (638-658); the runtime code has no isValidSignature selector.
- Ruled out: A direct withdrawal by the holder: withdraw is requiresAuth (507); a non-owner call reverts UNAUTHORIZED.
- Ruled out: The signer sending the checking call itself (the covered case): withdraw is requiresAuth, so the user cannot send it.
- Ruled out: The amended text covering the card: the signer is the user who loses the shares, the operator sends withdraw, and nothing runs the user's code before the check - unfixed: no-vouch.
- Ruled out: Funds locked: shares are transferable ERC20; permissionedTransfers is false and beforeTransfer (428-439) blocks only denied accounts, a running lock or permissioned mode, so a holder who can call can move shares to a fresh account - liveness.
- Ruled out: The path closed: isPaused false, assetData[USDC] allows deposits and withdraws, and the owner is a live EOA.
- Ruled out: A failure with nobody migrating: no real transaction is in the study's tables and the recovery is not gas-capped.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's sender ruling of 2026-12-23: an authorized solver sends the call and is paid nothing, so it stays no-vouch.
