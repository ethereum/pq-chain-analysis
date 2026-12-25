# intentsteller-1d2d532e-own-signature-only-exit
Status confirmed · pattern PQ-16 · category migration-notice · severity INFORMATIONAL (not judged) · study ecrecover-caller-census
Contract 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246 (IntentsTeller) · code verified · proxy of none · upgradeable no · admin 0x7e97cafdd8772706dbc3c83d36322f7bfc0f63c7 · block 26438999

## Claims (← the checks behind each)
- **title**: IntentsTeller withdrawals stop for accounts that take real code ← no check
- **what**: A user sends its signed withdrawal to this vault teller; the signature must recover to that user, with no ERC-1271 path, and the vault burns the shares to pay the user. The user sends the call and loses the payout if the signature fails, so its own wallet runs first and vouches. ← recover, withdraw-exit, withdraw-auth, no1271, exit-token, vault, eip
- **evidence-1**: [withdraw](https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code) recovers the signature with ECDSA, requires it to equal the user named, then burns their shares to pay them. ← recover, withdraw-exit
- **evidence-2**: [withdraw](https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code) is sent by the user with its signed intent, and the payout goes back to that same user. ← withdraw-exit, withdraw-auth
- **evidence-3**: [exit](https://etherscan.io/address/0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246#code) burns the named user's shares and pays them through the asset token, not by calling the user's account. ← withdraw-exit, exit-token
- **justification**: Breaks only for a user with real code; the user sends the withdrawal and loses it, so its own wallet runs first. ← recover, withdraw-exit, withdraw-auth, eip
- **action**: Tell vault holders to withdraw or move their shares to an account without real code before moving the signing account to real code. ← withdraw-exit, hook, permissioned
- **notes**: withdraw (IntentsTeller.sol 507-513) takes the user's signed intent from the user itself. _verifySignedMessage (638-670) hashes the EIP-712 intent fields (not user or rate), recovers with ECDSA.recover (654) and reverts IntentsTeller__InvalidSignature unless signer == user (656-658); no ERC-1271 call exists. _erc20Withdraw (580-604) checks allowWithdraws, verifies the signature (588) and calls vault.exit(user, asset, assetsOut, user, amountIn) (602); BoringVault.exit (94-105) burns the user's shares and calls asset.safeTransfer(user, assetsOut), the asset token, not the user's account. Under EIP-8151 ecrecover returns no address for a signer with real code (an EIP-7702 delegation still recovers), so ECDSA.recover reverts. The user sends withdraw and loses its payout if the signature fails, so its own wallet runs first in that transaction and vouches: covered by the amended text. At the block: not paused; assetData[USDC] allows deposits and withdraws; permissionedTransfers false; the vault holds 10 USDC and has issued shares. Share transfers are ERC20 transfers gated by beforeTransfer (428-439), reverting only for denied accounts, a running one-day lock or permissioned mode, so a holder who can still make calls can move shares to a fresh account and exit there. ← ecrecover-gas, paused, asset-usdc
- **whose**: whose None ← withdraw-exit, vault-usdc

## Checks, re-run on the node at the block
- `recover` says 'the signature is recovered with ECDSA and must equal the user named in the call' (source 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, file src/tellers/IntentsTeller.sol, lines [654, 658], has address signer = ECDSA.recover(digest, sig);) → ok: src/tellers/IntentsTeller.sol lines 654-658 (Sourcify): address signer = ECDSA.recover(digest, sig); if (signer != user) { revert IntentsTeller__InvalidSignature(); }
- `withdraw-exit` says "after the signature check, withdraw burns the named user's shares and pays that user" (source 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, file src/tellers/IntentsTeller.sol, lines [588, 602], has vault.exit(withdrawData.user, withdrawData.intent.asset, assetsOut, withdrawData.user, withdrawData.intent.amountIn);) → ok: src/tellers/IntentsTeller.sol lines 588-602 (Sourcify): _verifySignedMessage(withdrawData.intent, withdrawData.user, withdrawData.sig); assetsOut = withdrawData.intent.amountIn
- `withdraw-auth` says 'the user sends withdraw with its signed intent' (source 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, file src/tellers/IntentsTeller.sol, line 507, has function withdraw(ActionData calldata withdrawData) external requiresAuth returns (uint256 assetsOut) {) → ok: src/tellers/IntentsTeller.sol lines 507-507 (Sourcify): function withdraw(ActionData calldata withdrawData) external requiresAuth returns (uint256 assetsOut) {
- `no1271` says 'the runtime code holds no ERC-1271 signature check' (selector 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, fn isValidSignature(bytes32,bytes), absent true) → ok: 0x1626ba7e absent
- `ecrecover-gas` says 'the recovery calls the ecrecover builtin, which forwards all remaining gas' (source 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, file lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol, line 148, has address signer = ecrecover(hash, v, r, s);) → ok: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 148-148 (Sourcify): address signer = ecrecover(hash, v, r, s);
- `exit-token` says "exit burns the user's shares and pays the user through the asset token, not by calling the user's account" (source 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, file src/BoringVault.sol, lines [94, 105], has if (assetAmount > 0) asset.safeTransfer(to, assetAmount);) → ok: src/BoringVault.sol lines 94-105 (Sourcify): function exit(address to, ERC20 asset, uint256 assetAmount, address from, uint256 shareAmount) external requiresAuth { /
- `vault` says 'this teller serves the BoringVault at 0xc11f' (call 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, fn vault()(address), is 0xc11fc4fa462540faa644f72628f0f06945edf2db) → ok: 0xc11fc4fa462540faa644f72628f0f06945edf2db
- `vault-usdc` says 'the vault holds 10 USDC at the block' (call 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48, fn balanceOf(address)(uint256), args ['0xc11fc4fa462540faa644f72628f0f06945edf2db'], is 10000000) → ok: 10000000
- `paused` says 'the teller is not paused at the block' (call 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, fn isPaused()(bool), is false) → ok: False
- `asset-usdc` says 'the teller allows USDC deposits and withdraws at the block' (call 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, fn assetData(address)(bool,bool,uint16), args ['0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'], is ['true', 'true', 0]) → ok: True, True, 0
- `hook` says 'share transfers revert only for denied accounts, a running deposit lock or permissioned mode' (source 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, file src/tellers/IntentsTeller.sol, lines [428, 439], has if (beforeTransferData[from].shareUnlockTime > block.timestamp) {) → ok: src/tellers/IntentsTeller.sol lines 428-439 (Sourcify): function beforeTransfer(address from, address to, address operator) public view virtual { if ( beforeTransferData[from].
- `permissioned` says 'share transfers are not restricted to permissioned operators at the block' (call 0x1d2d532e1f757ad1ee2e33de7f7d495eedd83246, fn permissionedTransfers()(bool), is false) → ok: False
- `eip` says 'the amended EIP-8151 returns no address for an account with real code unless its own code vouches; an EIP-7702 delegation still works' (ref https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) → skip: a written record, not re-run

## Header facts re-read on the node (a value the tool read differently is the author's claim)
- code at the block: ok: 12,400 bytes
- contract.proxy_of: ok: empty
- contract.upgradeable: ok: no
- contract.admin: ok: 0x7e97cafdd8772706dbc3c83d36322f7bfc0f63c7
- contract.name: ok: intentsteller
- contract.code: ok: file verified, verified on Sourcify
- amount in check vault-usdc says: ok: 10 USDC: check vault-usdc reads 10.00 (10000000 at 6 decimals)

## Other findings filed for this contract
- none

## Cited transactions
- none
