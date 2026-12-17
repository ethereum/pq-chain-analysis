# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LGArtLabMarket offerers who take real code need ERC-1271 for signed orders

Contract: LGArtLabMarket 0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5#code)

Why this severity: Breaks only if an offerer moves its account to real code without ERC-1271; a direct validate call still works.

What happens: LGArtLabMarket, a Seaport fork, fills signed orders: it tries ECDSA, then asks the offerer via ERC-1271. An offerer whose account takes real code without ERC-1271 loses signed orders; calling validate itself still lists them. An EIP-7702 delegation still works. It has no owner or pause function.

What the team can do: Tell offerers to give new account code ERC-1271 isValidSignature, or to list orders with validate from the account, before moving.

Evidence:
- [_assertValidSignature](https://etherscan.io/address/0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5#code) tries ECDSA for a 64- or 65-byte signature, then asks the offerer through ERC-1271.
- [validate](https://etherscan.io/address/0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5#code) marks an order valid without a signature when the offerer itself calls it; fills then skip the check.

# Sentences of What happens

- what-1: LGArtLabMarket, a Seaport fork, fills signed orders: it tries ECDSA, then asks the offerer via ERC-1271.  (checks: name, fork, inherit, fulfill-sel, fill-skip-basic, ecr-gas, ecdsa, fallback, erc1271-sel, erc1271-sig)
- what-2: An offerer whose account takes real code without ERC-1271 loses signed orders; calling validate itself still lists them.  (checks: zeroed, ecdsa, fallback, erc1271-sel, erc1271-sig, erc1271-revert, erc1271-fail, skip, skip-return, validate-sel, validate-src, validate-call, validate-mark, fill-skip, fill-skip-basic)
- what-3: An EIP-7702 delegation still works.  (checks: ecdsa, fallback)
- what-4: It has no owner or pause function.  (checks: owner, pause)

# Other parts and their checks

- evidence-1: checks ecdsa, ecr-gas, fallback, erc1271-sel, erc1271-sig, erc1271-revert, erc1271-fail
- evidence-2: checks skip, skip-return, validate-src, validate-call, validate-mark, fill-skip, fill-skip-basic
- justification: checks ecdsa, fallback, erc1271-revert, skip, skip-return, validate-src, validate-call
- action: checks erc1271-sel, erc1271-sig, erc1271-revert, skip, validate-src, validate-call
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code: the address holds 24,095 bytes of contract code
    {"code": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "is": "contract", "bytes": 24095}
    found: contract, 24,095 bytes
- [ok] name: the contract names itself LGArtLabMarket
    {"call": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "fn": "name()(string)", "is": "LGArtLabMarket"}
    found: LGArtLabMarket
- [ok] fork: the verified source says the contract is forked from Seaport
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "contracts/LGArtLabMarket.sol", "line": 8, "has": "@notice Forked from Seaport"}
    found: contracts/LGArtLabMarket.sol lines 8-8: * @notice Forked from Seaport
- [ok] inherit: the contract inherits Seaport's Consideration
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "contracts/LGArtLabMarket.sol", "line": 10, "has": "contract LGArtLabMarket is Consideration {"}
    found: contracts/LGArtLabMarket.sol lines 10-10: contract LGArtLabMarket is Consideration {
- [ok] info: information() reports version 1.6 and conduit controller 0x0000…Ad63
    {"call": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "fn": "information()(string,bytes32,address)", "is": ["1.6", "0x5f5628a0f901973777a41789585f22ec0532147b69d1dba66b60f9c0a283cba6", "0x00000000f9490004c11cef243f5400493c00ad63"]}
    found: 1.6, 0x5f5628a0f901973777a41789585f22ec0532147b69d1dba66b60f9c0a283cba6, 0x00000000f9490004c11cef243f5400493c00ad63
- [ok] controller: the conduit controller reported by information() holds contract code
    {"code": "0x00000000f9490004c11cef243f5400493c00ad63", "is": "contract"}
    found: contract, 8,820 bytes
- [ok] fulfill-sel: the contract exposes fulfillBasicOrder, which fills a signed order
    {"selector": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "fn": "fulfillBasicOrder((address,uint256,uint256,address,address,address,uint256,uint256,uint8,uint256,uint256,bytes32,uint256,bytes32,bytes32,uint256,(uint256,address)[],bytes))"}
    found: 0xfb0f3ee1 present
- [ok] validate-sel: the contract exposes validate
    {"selector": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "fn": "validate(((address,address,(uint8,address,uint256,uint256,uint256)[],(uint8,address,uint256,uint256,uint256,address)[],uint8,uint256,uint256,bytes32,uint256,bytes32,uint256),bytes)[])"}
    found: 0x88147732 present
- [ok] ecdsa: an ECDSA signature counts only if the recovered address is the offerer and not zero
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/SignatureVerification.sol", "line": 177, "has": "success := and(eq(signer, recoveredSigner), gt(signer, 0))"}
    found: lib/seaport-core/src/lib/SignatureVerification.sol lines 177-177: success := and(eq(signer, recoveredSigner), gt(signer, 0))
- [ok] zeroed: scratch space starts zeroed, so an empty ecrecover result leaves the recovered signer zero
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/SignatureVerification.sol", "line": 74, "has": "mstore(0, 0)"}
    found: lib/seaport-core/src/lib/SignatureVerification.sol lines 74-74: mstore(0, 0)
- [ok] ecr-gas: the recovery call gets all remaining gas, not a fixed amount
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/SignatureVerification.sol", "lines": [147, 154], "has": "Ecrecover_precompile, // Call ecrecover precompile."}
    found: lib/seaport-core/src/lib/SignatureVerification.sol lines 147-154: staticcall( gas(), Ecrecover_precompile, // Call ecrecover precompile. wordBeforeSignaturePtr, // Use data memory locati
- [ok] fallback: when ECDSA does not match, the code tries ERC-1271
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/SignatureVerification.sol", "line": 181, "has": "if iszero(success) {"}
    found: lib/seaport-core/src/lib/SignatureVerification.sol lines 181-181: if iszero(success) {
- [ok] erc1271-sel: the fallback calls the offerer with the ERC-1271 isValidSignature selector
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/SignatureVerification.sol", "line": 211, "has": "mstore(selectorPtr, EIP1271_isValidSignature_selector)"}
    found: lib/seaport-core/src/lib/SignatureVerification.sol lines 211-211: mstore(selectorPtr, EIP1271_isValidSignature_selector)
- [ok] erc1271-sig: the offerer is called with isValidSignature and the full signature
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/SignatureVerification.sol", "lines": [223, 233], "has": "originalSignatureLength, EIP1271_isValidSignature_calldata_baseLength"}
    found: lib/seaport-core/src/lib/SignatureVerification.sol lines 223-233: success := staticcall( gas(), signer, selectorPtr, add( originalSignatureLength, EIP1271_isValidSignature_calldata_baseL
- [ok] erc1271-revert: a signer with code that does not return the ERC-1271 magic value is refused
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/SignatureVerification.sol", "lines": [239, 252], "has": "if extcodesize(signer) {"}
    found: lib/seaport-core/src/lib/SignatureVerification.sol lines 239-252: if iszero(eq(mload(0), EIP1271_isValidSignature_selector)) { // Revert with bad 1271 signature if signer has code. if ex
- [ok] erc1271-fail: a failed ERC-1271 call reverts with BadContractSignature
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/SignatureVerification.sol", "lines": [337, 348], "has": "if (!success) {"}
    found: lib/seaport-core/src/lib/SignatureVerification.sol lines 337-348: if (!success) { // Revert and pass reason along if one was returned. _revertWithReasonIfOneIsReturned(); // Otherwise, r
- [ok] skip: the signature check returns early when the offerer itself is the caller
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/Verifiers.sol", "lines": [90, 104], "has": "offererIsCaller := eq(offerer, caller())"}
    found: lib/seaport-core/src/lib/Verifiers.sol lines 90-104: function _verifySignature( address offerer, bytes32 orderHash, bytes memory signature ) internal view { // Determine whe
- [ok] skip-return: the early return skips signature verification for the offerer's own call
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/Verifiers.sol", "lines": [101, 104], "has": "if (offererIsCaller) {"}
    found: lib/seaport-core/src/lib/Verifiers.sol lines 101-104: // Skip signature verification if the offerer is the caller. if (offererIsCaller) { return; }
- [ok] validate-src: the contract exposes validate, which registers an order's signature as valid
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/Consideration.sol", "lines": [677, 685], "has": "function validate("}
    found: lib/seaport-core/src/lib/Consideration.sol lines 677-685: function validate( /** * @custom:name orders */ Order[] calldata ) external override returns (bool /* validated */) { re
- [ok] validate-call: validate checks the offerer's signature, or its own call, then marks the order validated
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/OrderValidator.sol", "line": 857, "has": "_verifySignature(offerer, orderHash, order.signature);"}
    found: lib/seaport-core/src/lib/OrderValidator.sol lines 857-857: _verifySignature(offerer, orderHash, order.signature);
- [ok] validate-mark: validate marks the order validated after the signature check
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/OrderValidator.sol", "line": 860, "has": "orderStatus.isValidated = true;"}
    found: lib/seaport-core/src/lib/OrderValidator.sol lines 860-860: orderStatus.isValidated = true;
- [ok] fill-skip: fills check the signature only for an order not yet validated
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/OrderValidator.sol", "lines": [269, 276], "has": "if (!orderStatus.isValidated) {"}
    found: lib/seaport-core/src/lib/OrderValidator.sol lines 269-276: // If the order is not already validated, verify the supplied signature. if (!orderStatus.isValidated) { _verifySignatur
- [ok] fill-skip-basic: basic fills check the signature only for an order not yet validated
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/OrderValidator.sol", "lines": [115, 117], "has": "if (!orderStatus.isValidated) {"}
    found: lib/seaport-core/src/lib/OrderValidator.sol lines 115-117: // If the order is not already validated, verify supplied signature. if (!orderStatus.isValidated) { _verifySignature(
- [ok] cancel: only the offerer or zone can cancel an order
    {"source": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "file": "lib/seaport-core/src/lib/OrderValidator.sol", "lines": [736, 750], "has": "eq(caller(), offerer), eq(caller(), zone)"}
    found: lib/seaport-core/src/lib/OrderValidator.sol lines 736-750: assembly { // If caller is neither the offerer nor zone, or a contract // order is present, flag anyInvalidCallerOrContr
- [ok] owner: the contract has no owner() function
    {"call": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "fn": "owner()(address)", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] pause: the contract has no pause() function
    {"selector": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "fn": "pause()", "absent": true}
    found: 0x8456cb59 absent
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgradeTo function
    {"selector": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] live: a validate call with no orders succeeds at the block
    {"call": "0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5", "fn": "validate(((address,address,(uint8,address,uint256,uint256,uint256)[],(uint8,address,uint256,uint256,uint256,address)[],uint8,uint256,uint256,bytes32,uint256,bytes32,uint256),bytes)[])(bool)", "args": [[]], "is": true}
    found: True
