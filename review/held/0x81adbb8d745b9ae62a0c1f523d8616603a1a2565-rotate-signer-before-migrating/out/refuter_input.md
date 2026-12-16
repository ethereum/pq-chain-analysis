# The author proposes: not-affected

EIP-8151 does not refuse a signer whose account takes real code at this contract. mint checks the stored signer through OpenZeppelin's SignatureChecker, which first tries ECDSA recovery and, when that does not return the signer, calls the signer itself with ERC-1271 isValidSignature(hash, signature) and accepts the magic value. Under EIP-8151 ecrecover returns nothing for an account with real code, so a signer with real code is asked through ERC-1271, the same act for the same party, rather than refused. At the block the stored signer has no code; an executed call with ERC-1271-answering code placed at that signer returns true.

# The author's checks, as run

- [ok] impl: the proxy runs the Badges implementation 0xda8c640af9e2321680ef8a9db01a3e0dbd33c3de
    {"storage": "0x81adbb8d745b9ae62a0c1f523d8616603a1a2565", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000da8c640af9e2321680ef8a9db01a3e0dbd33c3de"}
    found: 0x000000000000000000000000da8c640af9e2321680ef8a9db01a3e0dbd33c3de
- [ok] mint-recover: mint accepts only when recover returns true
    {"source": "0xda8c640af9e2321680ef8a9db01a3e0dbd33c3de", "file": "contracts/Badges.sol", "lines": [82, 85], "has": "recover(tokenId, validUntil, amount, price, erc20, signature) =="}
    found: contracts/Badges.sol lines 82-85: if ( recover(tokenId, validUntil, amount, price, erc20, signature) == false ) revert InvalidSignature();
- [ok] recover: recover checks the stored signer with OpenZeppelin SignatureChecker
    {"source": "0xda8c640af9e2321680ef8a9db01a3e0dbd33c3de", "file": "contracts/Badges.sol", "lines": [185, 189], "has": "SignatureChecker.isValidSignatureNow( signer, messageHash, signature )"}
    found: contracts/Badges.sol lines 185-189: SignatureChecker.isValidSignatureNow( signer, messageHash, signature );
- [ok] ecdsa: the check first accepts an ECDSA recovery that equals the signer
    {"source": "0xda8c640af9e2321680ef8a9db01a3e0dbd33c3de", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [30, 33], "has": "if (error == ECDSA.RecoverError.NoError && recovered == signer)"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 30-33: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); if (error == ECDSA.RecoverError.NoErr
- [ok] erc1271: when ECDSA does not return the signer, the signer is asked through ERC-1271
    {"source": "0xda8c640af9e2321680ef8a9db01a3e0dbd33c3de", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [35, 40], "has": "signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature) )"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 35-40: (bool success, bytes memory result) = signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash
- [ok] bytecode-1271: the runtime code carries the ERC-1271 isValidSignature selector
    {"bytecode": "0xda8c640af9e2321680ef8a9db01a3e0dbd33c3de", "has": "1626ba7e"}
    found: present in 20,763 bytes
- [ok] signer: the stored signer at the block is 0x031c31b73204a77b263e01d8a2650b707e662e53
    {"call": "0x81adbb8d745b9ae62a0c1f523d8616603a1a2565", "fn": "signer()(address)", "is": "0x031c31b73204a77b263e01d8a2650b707e662e53"}
    found: 0x031c31b73204a77b263e01d8a2650b707e662e53
- [ok] signer-no-code: the stored signer has no code at the block
    {"code": "0x031c31b73204a77b263e01d8a2650b707e662e53", "is": "empty"}
    found: empty, 0 bytes
- [ok] erc1271-control: without code at the signer the same empty signature is refused
    {"call": "0x81adbb8d745b9ae62a0c1f523d8616603a1a2565", "fn": "recover(uint256[],uint256,uint256[],uint256,address,bytes)(bool)", "args": [[], 0, [], 0, "0x0000000000000000000000000000000000000000", "0x"], "is": false}
    found: False
- [ok] erc1271-live: with ERC-1271-answering code at the signer, recover accepts an empty ECDSA signature
    {"call": "0x81adbb8d745b9ae62a0c1f523d8616603a1a2565", "fn": "recover(uint256[],uint256,uint256[],uint256,address,bytes)(bool)", "args": [[], 0, [], 0, "0x0000000000000000000000000000000000000000", "0x"], "override": {"0x031c31b73204a77b263e01d8a2650b707e662e53": {"code": "0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3"}}, "is": true}
    found: True
- [skip] eip: EIP-8151 returns nothing from ecrecover for an account with real code
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
