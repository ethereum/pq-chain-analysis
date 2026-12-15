# The author proposes: not-affected

This ForeignBridge is implementation code that is not used on its own: at the block its validator contract, owner and token are all zero, and submitSignature, the only path that recovers a signature, first asks that zero validator contract isValidator, so no signature is checked here. It holds no ETH. Its proxy 0xbedbf2d05237af8595039760d14fec731c78ac62 runs it at the block and is its own row.

# The author's checks, as run

- [ok] validators: no validator contract is set here
    {"call": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "fn": "validatorContract()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner: no owner is set here
    {"call": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] token: no bridged token is set here
    {"call": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "fn": "erc677token()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1fe164132a01281d2261e77f5f603c04b78f5359"], "is": 0}
    found: 0
- [ok] onlyvalidator: every signed entry first asks the stored validator contract
    {"source": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "file": "ForeignBridge.sol", "lines": [312, 313], "has": "require(validatorContract().isValidator(msg.sender));"}
    found: ForeignBridge.sol lines 312-313: modifier onlyValidator() { require(validatorContract().isValidator(msg.sender));
- [ok] submit: the only recovery sits behind onlyValidator
    {"source": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "file": "ForeignBridge.sol", "lines": [520, 523], "has": "function submitSignature(bytes signature, bytes message) external onlyValidator {"}
    found: ForeignBridge.sol lines 520-523: function submitSignature(bytes signature, bytes message) external onlyValidator { // ensure that `signature` is really `
- [ok] proxyadmin: the code expects to run behind an owned upgradeability proxy
    {"source": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "file": "ForeignBridge.sol", "lines": [228, 230], "has": "return IOwnedUpgradeabilityProxy(this).proxyOwner();"}
    found: ForeignBridge.sol lines 228-230: function upgradeabilityAdmin() public view returns (address) { return IOwnedUpgradeabilityProxy(this).proxyOwner(); }
- [ok] proxy-now: the eternal-storage proxy's implementation slot points to this address at the block
    {"storage": "0xbedbf2d05237af8595039760d14fec731c78ac62", "slot": "0x8", "is": "0x0000000000000000000000001fe164132a01281d2261e77f5f603c04b78f5359"}
    found: 0x0000000000000000000000001fe164132a01281d2261e77f5f603c04b78f5359
