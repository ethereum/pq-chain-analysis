# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Native router swaps stop if its widget fee signer takes real code

Contract: NativeRouter 0xead050515e10fdb3540ccd6f8236c46790508a76
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, the operator's own
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x94febdf8d9813928ea15bc99d80632d59c190810#code)

Why this severity: Swaps stop when the widget fee signer's account takes real code; the owner can replace that signer first.

What happens: Native router swaps require a widget fee signature recovered with ECDSA to the stored fee signer. The owner, a live Safe, can replace the signer with setWidgetFeeSigner. If the signer's account takes real code, recovery fails and swaps revert until replaced. An EIP-7702 delegation still works.

What the team can do: Call setWidgetFeeSigner to replace the fee signer with a key whose account has no code before that signer's account takes real code.

Evidence:
- [verifyWidgetFeeSignature](https://etherscan.io/address/0x94febdf8d9813928ea15bc99d80632d59c190810#code) recovers the widget fee signature with ECDSA and compares it with the stored signer; all three swap entry points require it.
- [setWidgetFeeSigner](https://etherscan.io/address/0x94febdf8d9813928ea15bc99d80632d59c190810#code) is owner-only and replaces the stored signer; the owner is a live 3-of-5 Safe.
- [The proxy](https://etherscan.io/address/0xead050515e10fdb3540ccd6f8236c46790508a76#code) is initialized and runs NativeRouter; the stored fee signer account holds no code at the block.

# Sentences of What happens

- what-1: Native router swaps require a widget fee signature recovered with ECDSA to the stored fee signer.  (checks: single-check, input-check, rfq-check, wfs-rec, rfq-rec, signer)
- what-2: The owner, a live Safe, can replace the signer with setWidgetFeeSigner.  (checks: set-fn, set-write, only-owner, owner, owner-code, safe-impl, safe-version, safe-threshold, safe-owners, safe-nonce)
- what-3: If the signer's account takes real code, recovery fails and swaps revert until replaced.  (checks: wfs-rec, rfq-rec, ecdsa-recover, ecdsa-ecrecover, ecdsa-throw, signer-code, set-fn, only-owner, owner, owner-code, safe-threshold, safe-owners, safe-nonce)
- what-4: An EIP-7702 delegation still works.  (checks: eip8151)

# Other parts and their checks

- evidence-1: checks single-check, input-check, rfq-check, wfs-rec, rfq-rec
- evidence-2: checks set-fn, set-write, only-owner, owner, owner-code, safe-impl, safe-version, safe-threshold, safe-owners, safe-nonce
- evidence-3: checks code-proxy, impl-slot, impl-code, initialized, factory, weth, signer, signer-code, pool-router-1, pool-router-2
- justification: checks single-check, input-check, rfq-check, wfs-rec, rfq-rec, ecdsa-recover, ecdsa-ecrecover, ecdsa-throw, set-fn, only-owner, owner, owner-code, safe-threshold, safe-owners, safe-nonce, signer-code
- action: checks set-fn, set-write, only-owner, owner, owner-code, safe-impl, safe-version, safe-threshold, safe-owners, safe-nonce, wfs-rec, ecdsa-recover, ecdsa-ecrecover, ecdsa-throw, signer, signer-code
- whose (operator): checks sweep-fn, sweep-xfer, refund-eth, owner, owner-code, safe-nonce, usdt-bal
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code-proxy: this address holds the 680-byte proxy code
    {"code": "0xead050515e10fdb3540ccd6f8236c46790508a76", "is": "contract", "bytes": 680}
    found: contract, 680 bytes
- [ok] impl-slot: the EIP-1967 implementation slot points to the NativeRouter implementation
    {"storage": "0xead050515e10fdb3540ccd6f8236c46790508a76", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000094febdf8d9813928ea15bc99d80632d59c190810"}
    found: 0x00000000000000000000000094febdf8d9813928ea15bc99d80632d59c190810
- [ok] getimpl: getImplementation() returns the NativeRouter implementation
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "getImplementation()(address)", "is": "0x94febdf8d9813928ea15bc99d80632d59c190810"}
    found: 0x94febdf8d9813928ea15bc99d80632d59c190810
- [ok] impl-code: the implementation holds the 22,873-byte NativeRouter code
    {"code": "0x94febdf8d9813928ea15bc99d80632d59c190810", "is": "contract", "bytes": 22873}
    found: contract, 22,873 bytes
- [ok] initialized: the proxy's initializer slot holds 1, so initialize cannot run again
    {"storage": "0xead050515e10fdb3540ccd6f8236c46790508a76", "slot": "0x32", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] factory: factory() is set at the proxy, so it is initialized
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "factory()(address)", "is": "0x85b0F66E83515ff4e825DfCAa58E040E08278EF9"}
    found: 0x85b0f66e83515ff4e825dfcaa58e040e08278ef9
- [ok] weth: WETH9() is set at the proxy, so it is initialized
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "WETH9()(address)", "is": "0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2"}
    found: 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
- [ok] paused: swaps are not paused at the block
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] single-check: exactInputSingle requires a valid widget fee signature
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "lines": [165, 167], "has": "if (!verifyWidgetFeeSignature(params, params.widgetFeeSignature)) { revert InvalidWidgetFeeSignature(); }"}
    found: contracts/NativeRouter.sol lines 165-167: if (!verifyWidgetFeeSignature(params, params.widgetFeeSignature)) { revert InvalidWidgetFeeSignature(); }
- [ok] input-check: exactInput requires a valid widget fee signature
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "lines": [215, 217], "has": "if (!verifyWidgetFeeSignature(params, params.widgetFeeSignature)) { revert InvalidWidgetFeeSignature(); }"}
    found: contracts/NativeRouter.sol lines 215-217: if (!verifyWidgetFeeSignature(params, params.widgetFeeSignature)) { revert InvalidWidgetFeeSignature(); }
- [ok] rfq-check: tradeRFQT validates the RFQ quote with verifyRfqWidgetFeeSignature
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "lines": [487, 489], "has": "if (!verifyRfqWidgetFeeSignature(quote)) { revert InvalidWidgetFeeSignature(); }"}
    found: contracts/NativeRouter.sol lines 487-489: if (!verifyRfqWidgetFeeSignature(quote)) { revert InvalidWidgetFeeSignature(); }
- [ok] wfs-rec: verifyWidgetFeeSignature recovers with ECDSA and compares the result with the stored signer
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "lines": [380, 383], "has": "bytes32 digest = _hashTypedDataV4(getExactInputMessageHash(params)); address recoveredSigner = ECDSAUpgradeable.recover(digest, signature); return widgetFeeSigner == recoveredSigner;"}
    found: contracts/NativeRouter.sol lines 380-383: bytes32 digest = _hashTypedDataV4(getExactInputMessageHash(params)); address recoveredSigner = ECDSAUpgradeable.recover(
- [ok] rfq-rec: verifyRfqWidgetFeeSignature recovers the quote signature with ECDSA and compares it with the stored signer
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "lines": [523, 524], "has": "address recoveredSigner = ECDSAUpgradeable.recover(digest, quote.widgetFeeSignature); return widgetFeeSigner == recoveredSigner;"}
    found: contracts/NativeRouter.sol lines 523-524: address recoveredSigner = ECDSAUpgradeable.recover(digest, quote.widgetFeeSignature); return widgetFeeSigner == recovere
- [ok] ecdsa-recover: ECDSA recover calls tryRecover and throws the recovery error
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [88, 92], "has": "(address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered;"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 88-92: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] ecdsa-ecrecover: ECDSA recovery calls ecrecover and treats an empty result as an invalid signature
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [139, 142], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 139-142: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-throw: an invalid recovery reverts with ECDSA: invalid signature
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] set-fn: setWidgetFeeSigner replaces the stored signer and is restricted to the owner
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "line": 99, "has": "function setWidgetFeeSigner(address _widgetFeeSigner) public onlyOwner {"}
    found: contracts/NativeRouter.sol lines 99-99: function setWidgetFeeSigner(address _widgetFeeSigner) public onlyOwner {
- [ok] set-write: setWidgetFeeSigner writes the stored widgetFeeSigner
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "line": 103, "has": "widgetFeeSigner = _widgetFeeSigner;"}
    found: contracts/NativeRouter.sol lines 103-103: widgetFeeSigner = _widgetFeeSigner;
- [ok] only-owner: onlyOwner requires the caller to be owner()
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "lines": [55, 56], "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 55-56: function _checkOwner() internal view virtual { require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] signer: the stored widgetFeeSigner at the block
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "widgetFeeSigner()(address)", "is": "0x5ef3bB5f92C66B6089c1B6df86f844F34a1041ae"}
    found: 0x5ef3bb5f92c66b6089c1b6df86f844f34a1041ae
- [ok] signer-code: the stored signer account holds no code at the block
    {"code": "0x5ef3bb5f92c66b6089c1b6df86f844f34a1041ae", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the stored signer account has never sent a transaction
    {"nonce": "0x5ef3bb5f92c66b6089c1b6df86f844f34a1041ae", "is": 0}
    found: 0
- [ok] owner: owner() at the block
    {"call": "0xead050515e10fdb3540ccd6f8236c46790508a76", "fn": "owner()(address)", "is": "0x83fc28e6962E41e38F7854308eFF827E3f6b906B"}
    found: 0x83fc28e6962e41e38f7854308eff827e3f6b906b
- [ok] owner-code: the owner is a 171-byte contract at the block
    {"code": "0x83fc28e6962e41e38f7854308eff827e3f6b906b", "is": "contract", "bytes": 171}
    found: contract, 171 bytes
- [ok] safe-impl: the owner proxy's masterCopy is the Safe singleton
    {"call": "0x83fc28e6962e41e38f7854308eff827e3f6b906b", "fn": "masterCopy()(address)", "is": "0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552"}
    found: 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- [ok] safe-version: the owner Safe reports version 1.3.0
    {"call": "0x83fc28e6962e41e38f7854308eff827e3f6b906b", "fn": "VERSION()(string)", "is": "1.3.0"}
    found: 1.3.0
- [ok] safe-threshold: the owner Safe requires 3 signatures
    {"call": "0x83fc28e6962e41e38f7854308eff827e3f6b906b", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
- [ok] safe-owners: the owner Safe has five owners at the block
    {"call": "0x83fc28e6962e41e38f7854308eff827e3f6b906b", "fn": "getOwners()(address[])", "is": ["0x3F1DC467a002504030c0402E1B544A447Be9D1E1", "0x6044EEf7179034319E2C8636ea885B37cBFa9aBa", "0xb3e1859E64A0001f7812017652F7Ca0087398621", "0x861c373ea4e04b1736e2aEaDf68cd42fC0aF28EE", "0x011C99220db1b61d535e4615710cAcf158f9911f"]}
    found: ('0x3f1dc467a002504030c0402e1b544a447be9d1e1', '0x6044eef7179034319e2c8636ea885b37cbfa9aba', '0xb3e1859e64a0001f7812017652f7ca0087398621', '0x861c373ea4e04b1736e2aeadf68cd42fc0af28ee', '0x011c99220db1
- [ok] safe-nonce: the owner Safe has executed 214 transactions
    {"call": "0x83fc28e6962e41e38f7854308eff827e3f6b906b", "fn": "nonce()(uint256)", "is": 214}
    found: 214
- [ok] no-1271: the implementation runtime code has no ERC-1271 selector
    {"bytecode": "0x94febdf8d9813928ea15bc99d80632d59c190810", "has": "1626ba7e", "absent": true}
    found: absent in 22,873 bytes
- [ok] no-1271-legacy: the implementation runtime code has no legacy ERC-1271 selector
    {"bytecode": "0x94febdf8d9813928ea15bc99d80632d59c190810", "has": "20c13b0b", "absent": true}
    found: absent in 22,873 bytes
- [skip] eip8151: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] sweep-fn: the owner can sweep token balances with sweepToken
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "line": 386, "has": "function sweepToken(address token, uint256 amountMinimum, address recipient) public payable onlyOwner {"}
    found: contracts/NativeRouter.sol lines 386-386: function sweepToken(address token, uint256 amountMinimum, address recipient) public payable onlyOwner {
- [ok] sweep-xfer: sweepToken sends the token's whole balance to the recipient the owner names
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "lines": [392, 394], "has": "if (balanceToken > 0) { TransferHelper.safeTransfer(token, recipient, balanceToken); }"}
    found: contracts/NativeRouter.sol lines 392-394: if (balanceToken > 0) { TransferHelper.safeTransfer(token, recipient, balanceToken); }
- [ok] refund-eth: the owner can send the router's ETH to a recipient
    {"source": "0x94febdf8d9813928ea15bc99d80632d59c190810", "file": "contracts/NativeRouter.sol", "lines": [397, 400], "has": "function refundETHRecipient(address recipient, uint256 amount) public payable onlyOwner"}
    found: contracts/NativeRouter.sol lines 397-400: function refundETHRecipient(address recipient, uint256 amount) public payable onlyOwner { if (address(this).balance > 0)
- [ok] usdt-bal: the router holds 537,363 USDT raw units at the block
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xead050515e10fdb3540ccd6f8236c46790508a76"], "is": 537363}
    found: 537363
- [ok] pool-router-1: a Native RFQ pool names this address as its router
    {"call": "0x22b1a53ac4be63cdc1f47c99572290eff1edd802", "fn": "router()(address)", "is": "0xead050515e10fdb3540ccd6f8236c46790508a76"}
    found: 0xead050515e10fdb3540ccd6f8236c46790508a76
- [ok] pool-router-2: a second Native RFQ pool names this address as its router
    {"call": "0x363860d30cb88e5987174ccd4c875a25b6800f64", "fn": "router()(address)", "is": "0xead050515e10fdb3540ccd6f8236c46790508a76"}
    found: 0xead050515e10fdb3540ccd6f8236c46790508a76
