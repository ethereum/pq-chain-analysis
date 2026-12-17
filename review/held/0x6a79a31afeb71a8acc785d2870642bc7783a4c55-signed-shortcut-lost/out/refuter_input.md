# The author proposes: not-affected

This address is implementation code, not used on its own: it is the code behind the ERC-1967 proxy 0xb7b46df6358eb6def618f11d0825648bee205519. The proxy's implementation slot names this address, its code carries the EIP-1967 implementation slot constant, and through this code the proxy answers the token name "Superstate Crypto Carry Fund" and symbol "USCC". This address is not itself a proxy and its own token supply is zero. The permit and direct approve the row is about are in this code, but the token's state belongs to the proxy, which the reader adds as a row of its own; nothing is affected at this address.

# The author's checks, as run

- [ok] code: this address holds the token's verified runtime code, 11,690 bytes, not a delegation
    {"code": "0x6a79a31afeb71a8acc785d2870642bc7783a4c55", "is": "contract", "bytes": 11690}
    found: contract, 11,690 bytes
- [ok] proxy-slot: the proxy's implementation slot names this address: the proxy runs this code
    {"storage": "0xb7b46df6358eb6def618f11d0825648bee205519", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000006a79a31afeb71a8acc785d2870642bc7783a4c55"}
    found: 0x0000000000000000000000006a79a31afeb71a8acc785d2870642bc7783a4c55
- [ok] proxy-code: the proxy's code holds the EIP-1967 implementation slot constant
    {"bytecode": "0xb7b46df6358eb6def618f11d0825648bee205519", "has": "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: present in 3,152 bytes
- [ok] proxy-name: through this code the proxy answers the token name Superstate Crypto Carry Fund
    {"call": "0xb7b46df6358eb6def618f11d0825648bee205519", "fn": "name()(string)", "is": "Superstate Crypto Carry Fund"}
    found: Superstate Crypto Carry Fund
- [ok] proxy-symbol: through this code the proxy answers the token symbol USCC
    {"call": "0xb7b46df6358eb6def618f11d0825648bee205519", "fn": "symbol()(string)", "is": "USCC"}
    found: USCC
- [ok] not-a-proxy: this address is not itself a proxy
    {"storage": "0x6a79a31afeb71a8acc785d2870642bc7783a4c55", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-supply: this address's own token supply is zero: no holder balance is stored here
    {"call": "0x6a79a31afeb71a8acc785d2870642bc7783a4c55", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] permit: permit is the signed shortcut in this code: it approves the spender named by the owner
    {"source": "0x6a79a31afeb71a8acc785d2870642bc7783a4c55", "file": "src/SuperstateToken.sol", "lines": [306, 317], "has": "if (isValidSignature(owner, digest, v, r, s))"}
    found: src/SuperstateToken.sol lines 306-317: function permit(address owner, address spender, uint256 amount, uint256 expiry, uint8 v, bytes32 r, bytes32 s) external 
- [ok] ecdsa: permit recovers the signer with ECDSA only
    {"source": "0x6a79a31afeb71a8acc785d2870642bc7783a4c55", "file": "src/SuperstateToken.sol", "line": 444, "has": "ECDSA.tryRecover(digest, v, r, s);"}
    found: src/SuperstateToken.sol lines 444-444: (address recoveredSigner, ECDSA.RecoverError recoverError) = ECDSA.tryRecover(digest, v, r, s);
- [ok] match: the recovered address must equal the owner named in the call
    {"source": "0x6a79a31afeb71a8acc785d2870642bc7783a4c55", "file": "src/SuperstateToken.sol", "line": 448, "has": "if (recoveredSigner != signer) revert BadSignatory();"}
    found: src/SuperstateToken.sol lines 448-448: if (recoveredSigner != signer) revert BadSignatory();
- [ok] approve: approve sets the caller's allowance by a direct call, beside permit
    {"source": "0x6a79a31afeb71a8acc785d2870642bc7783a4c55", "file": "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol", "lines": [141, 145], "has": "_approve(owner, spender, amount);"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol lines 141-145: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
