# The author proposes: not-affected

0x66cf392d1627404311ee126292c4c949bccb3025 is implementation code, not used on its own: it is what the ERC-1967 proxy 0x90e9d7189d605a824c2481fe88a1d9a7ddfaf71d runs. The proxy's implementation slot reads this address and its code holds the EIP-1967 implementation slot constant; through this code the proxy answers the token's name "Tolani Utility Token", symbol "TUT" and total supply of 100,000,000 TUT (18 decimals). This address is not itself a proxy, its own total supply is 0, it holds no ETH, and its transaction count is 1, its deployment. The permit and delegateBySig shortcuts the row is about are in this code, but the token's supply lives in the proxy's storage, so the row belongs to the proxy 0x90e9d7189d605a824c2481fe88a1d9a7ddfaf71d, which the reader files as its own row.

# The author's checks, as run

- [ok] code-here: this address holds the 15,885-byte TUTTokenSmart implementation code
    {"code": "0x66cf392d1627404311ee126292c4c949bccb3025", "is": "contract", "bytes": 15885}
    found: contract, 15,885 bytes
- [ok] proxy-slot: the proxy's implementation slot reads this address: the proxy runs this code
    {"storage": "0x90e9d7189d605a824c2481fe88a1d9a7ddfaf71d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x66cf392d1627404311ee126292c4c949bccb3025"}
    found: 0x00000000000000000000000066cf392d1627404311ee126292c4c949bccb3025
- [ok] proxy-erc1967: the proxy's code holds the EIP-1967 implementation slot constant: it is an ERC-1967 proxy
    {"bytecode": "0x90e9d7189d605a824c2481fe88a1d9a7ddfaf71d", "has": "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: present in 170 bytes
- [ok] proxy-name: the proxy answers the token name Tolani Utility Token through this code
    {"call": "0x90e9d7189d605a824c2481fe88a1d9a7ddfaf71d", "fn": "name()(string)", "is": "Tolani Utility Token"}
    found: Tolani Utility Token
- [ok] proxy-symbol: the proxy answers the token symbol TUT through this code
    {"call": "0x90e9d7189d605a824c2481fe88a1d9a7ddfaf71d", "fn": "symbol()(string)", "is": "TUT"}
    found: TUT
- [ok] proxy-supply: the proxy holds the token supply: 100,000,000 TUT at 18 decimals
    {"call": "0x90e9d7189d605a824c2481fe88a1d9a7ddfaf71d", "fn": "totalSupply()(uint256)", "is": "100000000000000000000000000"}
    found: 100000000000000000000000000
- [ok] not-a-proxy: this address is not itself a proxy
    {"storage": "0x66cf392d1627404311ee126292c4c949bccb3025", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-supply: no token supply exists at this address itself
    {"call": "0x66cf392d1627404311ee126292c4c949bccb3025", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x66cf392d1627404311ee126292c4c949bccb3025"], "is": 0}
    found: 0
- [ok] impl-nonce: its transaction count is 1, its deployment: it never created a contract
    {"nonce": "0x66cf392d1627404311ee126292c4c949bccb3025", "is": 1}
    found: 1
- [ok] permit-recover: permit checks the user's ECDSA signature against the token owner in this code
    {"source": "0x66cf392d1627404311ee126292c4c949bccb3025", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 64, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 64-64: address signer = ECDSA.recover(hash, v, r, s);
- [ok] delegate-recover: delegateBySig checks the user's ECDSA signature in this code
    {"source": "0x66cf392d1627404311ee126292c4c949bccb3025", "file": "@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol", "lines": [166, 180], "has": "address signer = ECDSA.recover("}
    found: @openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol lines 166-180: function delegateBySig( address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s ) public virtual
