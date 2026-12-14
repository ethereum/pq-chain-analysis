# The author proposes: not-affected

The signature check this row is about is the whitelist mint's: its digest must verify against a signer address set once in the code, and when recovery does not return that address, the check asks the signer's account with the full signature. At block 26,438,999 the collection is sold out, 1,555 tokens of a 1,555 cap, the cap's setter only lowers it, and the code has no public burn, so no token can be minted again: a whitelist mint with a positive quantity reverts on the sold-out check even from an unclaimed spot. A zero-quantity call still reaches the signature check, but it mints no token and needs no payment. The code cannot be updated: the address is not a proxy and has no upgrade function. The sale flag is on at the block, so the signed path is closed by the sold-out supply, not by a pause.

# The author's checks, as run

- [ok] signer-fixed: the trusted signer is one address set once in the code at deployment
    {"source": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "file": "contracts/CryptoRexNFT.sol", "line": 18, "has": "address whitelist_signer = 0x0AB414aa2A325019861CC99e200F0D41b65bda50;"}
    found: contracts/CryptoRexNFT.sol lines 18-18: address whitelist_signer = 0x0AB414aa2A325019861CC99e200F0D41b65bda50;
- [ok] verify-call: the whitelist digest is verified against that stored signer
    {"source": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "file": "contracts/CryptoRexNFT.sol", "line": 96, "has": "return SignatureChecker.isValidSignatureNow( whitelist_signer, digest, signature );"}
    found: contracts/CryptoRexNFT.sol lines 96-96: return SignatureChecker.isValidSignatureNow( whitelist_signer, digest, signature );
- [ok] recover-match: the check first accepts when ECDSA recovery returns the stored signer
    {"source": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "file": "SignatureChecker.sol", "lines": [30, 31], "has": "if (error == ECDSA.RecoverError.NoError && recovered == signer) {"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 30-31: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); if (error == ECDSA.RecoverError.NoErr
- [ok] erc1271-ask: otherwise the check asks the signer's own account with the full signature, so a signer whose account has real code is judged by that code
    {"source": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "file": "SignatureChecker.sol", "lines": [35, 37], "has": "(bool success, bytes memory result) = signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature) );"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 35-37: (bool success, bytes memory result) = signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash
- [ok] ecrecover-builtin: recovery uses the ecrecover precompile through the compiler builtin, with no gas amount fixed in the code
    {"source": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "file": "ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] soldout-supply: 1,555 tokens exist at the block
    {"call": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "fn": "totalSupply()(uint256)", "is": 1555}
    found: 1555
- [ok] soldout-cap: the minting cap is 1,555 at the block, equal to the supply
    {"call": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "fn": "MAX_SUPPLY()(uint256)", "is": 1555}
    found: 1555
- [ok] cap-only-lowers: the cap's setter requires the new value below the old one, so the sold-out check can never pass with a positive quantity again
    {"source": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "file": "contracts/CryptoRexNFT.sol", "lines": [124, 126], "has": "require(_newAmount < MAX_SUPPLY, \"Cannot Increase Supply over Max Supply\"); require(_newAmount > totalSupply(), \"New Supply has to be greater that total supply.\"); MAX_SUPPLY = _newAmount;"}
    found: contracts/CryptoRexNFT.sol lines 124-126: require(_newAmount < MAX_SUPPLY, "Cannot Increase Supply over Max Supply"); require(_newAmount > totalSupply(), "New Sup
- [ok] no-burn: the code has no public burn, so the supply never falls
    {"selector": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "fn": "burn(uint256)", "absent": true}
    found: 0x42966c68 absent
- [ok] wl-index-free: whitelist spot 3,332 is unclaimed at the block
    {"call": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "fn": "isClaimed(uint256)(bool)", "args": [3332], "is": false}
    found: False
- [ok] wl-exec-revert: a whitelist mint with a positive quantity reverts on the sold-out check even from an unclaimed spot
    {"call": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "fn": "whitelistmint(bytes,uint256,uint256)", "args": ["0x00", 3332, 1], "reverts_with": "The collection has been sold out."}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: The collection has been sold out.', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000)
- [ok] require-order: the sold-out check runs before the signature check, and quantity is not required to be positive
    {"source": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "file": "contracts/CryptoRexNFT.sol", "lines": [42, 43], "has": "require(MAX_SUPPLY >= (totalSupply() + _quantity),\"The collection has been sold out.\"); require( _verify( _whitelistHash( msg.sender, _nftIndex ), _signature), \"Signature Invalid\" );"}
    found: contracts/CryptoRexNFT.sol lines 42-43: require(MAX_SUPPLY >= (totalSupply() + _quantity),"The collection has been sold out."); require( _verify( _whitelistHash
- [ok] wl-exec-zero: a zero-quantity call passes the sold-out check and reaches the signature check, which fails on a bad signature
    {"call": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "fn": "whitelistmint(bytes,uint256,uint256)", "args": ["0x00", 3332, 0], "reverts_with": "Signature Invalid"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Signature Invalid', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] payment-mint: what a call mints and charges is scaled by quantity, so a zero-quantity call mints no token and needs no payment
    {"source": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "file": "contracts/CryptoRexNFT.sol", "lines": [44, 47], "has": "require(_mintedAmount + _quantity <= 2, \"Max Per Wallet Reached\"); require( msg.value >= wl_price *_quantity , \"ETH value isn't enough.\" ); _setClaimed( _nftIndex); _mint( msg.sender, _quantity);"}
    found: contracts/CryptoRexNFT.sol lines 44-47: require(_mintedAmount + _quantity <= 2, "Max Per Wallet Reached"); require( msg.value >= wl_price *_quantity , "ETH valu
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] sale-active: the sale flag is on at the block, so the signed path is blocked by the sold-out supply and not by a pause
    {"call": "0x4f849ee2f3fbf742f1ff932f09d9acfeb1eb93b0", "fn": "activeContract()(bool)", "is": true}
    found: True
- [ok] signer-eoa: the stored signer's account has no code at the block
    {"code": "0x0ab414aa2a325019861cc99e200f0d41b65bda50", "is": "empty"}
    found: empty, 0 bytes
