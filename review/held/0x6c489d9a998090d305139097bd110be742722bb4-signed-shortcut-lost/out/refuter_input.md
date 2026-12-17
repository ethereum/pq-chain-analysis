# The author proposes: not-affected

0x6c489d9a998090d305139097bd110be742722bb4 is the StandardToken implementation that the EIP-1167 clone 0x6d76f2a7d4622d782140865c877f941c7f761111 delegatecalls; it is not used on its own. Its own total supply is 0 and it holds no ETH, so no token or holder lives at this address. The clone is the token in use: it reads name Duck, symbol DUCK and a total supply of 1,000,000 DUCK. The code's signed path is permit's ECDSA recovery beside the direct approve, so the clone in use is the address whose holders can lose permit; the reader adds it as a row of its own.

# The author's checks, as run

- [ok] impl-code: this address holds 10,712 bytes of the StandardToken code and is not a delegation
    {"code": "0x6c489d9a998090d305139097bd110be742722bb4", "is": "contract", "bytes": 10712}
    found: contract, 10,712 bytes
- [ok] impl-slot: the EIP-1967 implementation slot is empty: this address is not a proxy
    {"storage": "0x6c489d9a998090d305139097bd110be742722bb4", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-supply: this address's own total supply is 0: no token supply lives here
    {"call": "0x6c489d9a998090d305139097bd110be742722bb4", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-eth: this address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6c489d9a998090d305139097bd110be742722bb4"], "is": 0}
    found: 0
- [ok] clone-code: the clone's runtime code is the EIP-1167 minimal proxy that delegatecalls this address
    {"bytecode": "0x6d76f2a7d4622d782140865c877f941c7f761111", "has": "363d3d373d3d3d363d736c489d9a998090d305139097bd110be742722bb45af43d82803e903d91602b57fd5bf3"}
    found: present in 45 bytes
- [ok] clone-size: the clone runs 45 bytes of contract code
    {"code": "0x6d76f2a7d4622d782140865c877f941c7f761111", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] clone-name: the clone's token name is Duck
    {"call": "0x6d76f2a7d4622d782140865c877f941c7f761111", "fn": "name()(string)", "is": "Duck"}
    found: Duck
- [ok] clone-symbol: the clone's symbol is DUCK
    {"call": "0x6d76f2a7d4622d782140865c877f941c7f761111", "fn": "symbol()(string)", "is": "DUCK"}
    found: DUCK
- [ok] clone-supply: the clone has a minted total supply of 1,000,000 DUCK: it is the token in use
    {"call": "0x6d76f2a7d4622d782140865c877f941c7f761111", "fn": "totalSupply()(uint256)", "is": 1000000000000000000000000}
    found: 1000000000000000000000000
- [ok] permit-recover: permit recovers the holder's signature with the ecrecover precompile
    {"source": "0x6c489d9a998090d305139097bd110be742722bb4", "file": "contracts/tokens/StandardToken.sol", "line": 191, "has": "address signer = ecrecover("}
    found: contracts/tokens/StandardToken.sol lines 191-191: address signer = ecrecover(
- [ok] permit-match: the recovered address must equal the holder named in the call
    {"source": "0x6c489d9a998090d305139097bd110be742722bb4", "file": "contracts/tokens/StandardToken.sol", "line": 195, "has": "if (signer == address(0) || signer != owner_) revert InvalidSignature();"}
    found: contracts/tokens/StandardToken.sol lines 195-195: if (signer == address(0) || signer != owner_) revert InvalidSignature();
- [ok] approve-direct: approve sets the caller's own allowance by a direct call, with no signature
    {"source": "0x6c489d9a998090d305139097bd110be742722bb4", "file": "contracts/tokens/StandardToken.sol", "lines": [128, 131], "has": "function approve(address spender, uint256 amount) external override returns (bool) { _approve(msg.sender, spender, amount); return true; }"}
    found: contracts/tokens/StandardToken.sol lines 128-131: function approve(address spender, uint256 amount) external override returns (bool) { _approve(msg.sender, spender, amoun
