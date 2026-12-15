# The author proposes: not-affected

This Marketplace is implementation code that is not used on its own: at the block its signer, owner and treasury are all zero. A voucher passes only if the recovered address equals the stored signer, which a zero signer never does, and only the owner, here zero, can set a signer. Its proxy 0x9eb5d23979c9827e1f4baa119bd54f9af88f3ad3 runs it at the block and is its own row.

# The author's checks, as run

- [ok] signer-zero: no signer is set at this address
    {"call": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "fn": "getSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner-zero: the owner is zero, so no owner-only function can be called here
    {"call": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] treasury-zero: no treasury is set either
    {"call": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "fn": "getTreasury()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] compare: a voucher passes only if the recovered address equals the stored signer
    {"source": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "file": "contracts/Marketplace.sol", "lines": [255, 258], "has": "if (_signer != signatureSigner) {"}
    found: contracts/Marketplace.sol lines 255-258: address signatureSigner = digest.recover(signature); if (_signer != signatureSigner) { revert InvalidSigner(signatureSig
- [ok] zero-recover: a recovery that yields the zero address is reported as an invalid signature, which recover turns into a revert
    {"source": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "file": "@openzeppelin/contracts-upgradeable-v4/utils/cryptography/ECDSAUpgradeable.sol", "lines": [140, 141], "has": "return (address(0), RecoverError.InvalidSignature);"}
    found: @openzeppelin/contracts-upgradeable-v4/utils/cryptography/ECDSAUpgradeable.sol lines 140-141: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
- [ok] setter: only the owner can set the signer
    {"source": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "file": "contracts/Marketplace.sol", "line": 230, "has": "function setSigner(address signer) external onlyOwner {"}
    found: contracts/Marketplace.sol lines 230-230: function setSigner(address signer) external onlyOwner {
- [ok] only-proxy: an upgrade runs only through a proxy, never at the implementation itself
    {"source": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "file": "@openzeppelin/contracts-upgradeable-v4/proxy/utils/UUPSUpgradeable.sol", "line": 74, "has": "function upgradeTo(address newImplementation) public virtual onlyProxy {"}
    found: @openzeppelin/contracts-upgradeable-v4/proxy/utils/UUPSUpgradeable.sol lines 74-74: function upgradeTo(address newImplementation) public virtual onlyProxy {
- [ok] not-proxy: the address points to no implementation: it is the logic contract, not a proxy
    {"storage": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] proxy-now: the proxy's implementation slot at the block
    {"storage": "0x9eb5d23979c9827e1f4baa119bd54f9af88f3ad3", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000001c919d9155417669d7a55aa7eedfb8529df48e50"}
    found: 0x0000000000000000000000001c919d9155417669d7a55aa7eedfb8529df48e50
