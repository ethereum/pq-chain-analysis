# The author proposes: not-affected

At block 26,438,999 this address is the DEXVaultV1 UUPS implementation, never initialized and not in use on its own: its initializer slot is zero, owner() is the zero address, its signer list is empty and it holds no ETH. The initializer is public and still succeeds, so anyone could initialize this unused implementation; no signer is trusted at the block and every withdrawal signature reverts. The proxy that once ran this code (0xA61a...) now points to another implementation (0x69af...), not this address, and no proxy in the study's table points here.

# The author's checks, as run

- [ok] code: the address holds the 23,165-byte DEXVaultV1 contract code
    {"code": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "is": "contract", "bytes": 23165}
    found: contract, 23,165 bytes
- [ok] init: the initializer storage slot is zero, so initialize has never been called
    {"storage": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: owner() returns the zero address
    {"call": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signers: getSigners() returns an empty list
    {"call": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "fn": "getSigners()(address[])", "is": []}
    found: ()
- [ok] impl-slot: the EIP-1967 implementation slot is zero, so this address is not a proxy
    {"storage": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] beacon-slot: the EIP-1967 beacon slot is zero
    {"storage": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "slot": "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] uups: proxiableUUID() returns the EIP-1967 implementation slot, the UUPS implementation marker
    {"call": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "fn": "proxiableUUID()(bytes32)", "is": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
- [ok] eth: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2b62f1c725adc85479f0a2b383f42be09b23686f"], "is": 0}
    found: 0
- [ok] proxy-used: the proxy 0xA61a... pointed to this implementation at block 20,433,160
    {"storage": "0xa61a6e696b7c566da42b80da27d96e7104bcec99", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000002b62f1c725adc85479f0a2b383f42be09b23686f", "at": 20433160}
    found: 0x0000000000000000000000002b62f1c725adc85479f0a2b383f42be09b23686f
- [ok] proxy-now: at block 26,438,999 the same proxy points to 0x69af..., not this address
    {"storage": "0xa61a6e696b7c566da42b80da27d96e7104bcec99", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000069af6f106354737885e55aa015c1ecd66c1ebe72"}
    found: 0x00000000000000000000000069af6f106354737885e55aa015c1ecd66c1ebe72
- [ok] init-src: initialize is public and guarded by the initializer modifier
    {"source": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "file": "contracts/upgrade/DEXVaultV1.sol", "lines": [112, 117], "has": ") public initializer {"}
    found: contracts/upgrade/DEXVaultV1.sol lines 112-117: function initialize( address[] memory allowedSigners, address usdt, uint256 _withdrawUSDTLimit, uint256 _withdrawETHLimi
- [ok] init-call: initialize with three signers succeeds from an arbitrary address at the block
    {"call": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "fn": "initialize(address[],address,uint256,uint256)()", "args": [["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003"], "0x0000000000000000000000000000000000000004", 1, 1], "from": "0x000000000000000000000000000000000000dead", "is": "0x"}
    found: 
- [ok] signers-src: initialize writes the signer list from its argument
    {"source": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "file": "contracts/upgrade/DEXVaultV1.sol", "line": 137, "has": "signers = allowedSigners;"}
    found: contracts/upgrade/DEXVaultV1.sol lines 137-137: signers = allowedSigners;
- [ok] change-src: changeSigners replaces the signer list and is onlyOwner
    {"source": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "file": "contracts/upgrade/DEXVaultV1.sol", "line": 399, "has": "function changeSigners(address[] memory allowedSigners) external onlyOwner {"}
    found: contracts/upgrade/DEXVaultV1.sol lines 399-399: function changeSigners(address[] memory allowedSigners) external onlyOwner {
- [ok] withdraw-src: each recovered withdrawal signer must be in the stored signer list
    {"source": "0x2b62f1c725adc85479f0a2b383f42be09b23686f", "file": "contracts/upgrade/DEXVaultV1.sol", "lines": [226, 230], "has": "require(isAllowedSigner(signer), \"not allowed signer\");"}
    found: contracts/upgrade/DEXVaultV1.sol lines 226-230: for (uint8 index = 0; index < allSigners.length; index++) { address signer = ECDSA.recover(operationHash, signatures[ind
