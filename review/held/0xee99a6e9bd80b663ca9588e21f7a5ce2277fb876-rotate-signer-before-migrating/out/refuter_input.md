# The author proposes: not-affected

This address is implementation code, not in use on its own: its constructor disables initializers (slot 2 holds 0xff), and its owner, churn approver and ejector are zero with no quorum, so nobody can set a key or register here. The code runs behind the proxy 0xe20c2ae4f43ebd3c5f87e0918156be3a90806761, whose implementation() answers this address to its admin 0x7140e8e3997d46c828764c21f4857c1a499f64d6 (found through the serviceManager immutable's registryCoordinator()); that proxy has its own churn approver and one quorum. In the code itself the only signature check, the churn approver's, asks a signer that has code through ERC-1271 and recovers with ECDSA only for an account without code.

# The author's checks, as run

- [ok] disabled: the constructor disables initializers at this address
    {"source": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "file": "lib/eigenlayer-middleware/src/RegistryCoordinator.sol", "line": 65, "has": "_disableInitializers();"}
    found: lib/eigenlayer-middleware/src/RegistryCoordinator.sol lines 65-65: _disableInitializers();
- [ok] init: the Initializable flag is 0xff: initializers are disabled, the address was never initialized
    {"storage": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "slot": "0x2", "is": "0x00000000000000000000000000000000000000000000000000000000000000ff"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] owner: no owner at this address, so nobody can call setChurnApprover here
    {"call": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] approver: the churn approver key is unset at this address
    {"call": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "fn": "churnApprover()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] ejector: no ejector at this address
    {"call": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "fn": "ejector()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] quorums: no quorum exists at this address, so no operator can register here
    {"call": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "fn": "quorumCount()(uint8)", "is": "0"}
    found: 0
- [ok] sm: the service manager set as an immutable in this code
    {"call": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "fn": "serviceManager()(address)", "is": "0x3dcb1a8D35C421DbA316d0E2d71a9a7d1e22bf24"}
    found: 0x3dcb1a8d35c421dba316d0e2d71a9a7d1e22bf24
- [ok] smrc: that service manager names 0xe20c...6806761 as its registry coordinator
    {"call": "0x3dcb1a8D35C421DbA316d0E2d71a9a7d1e22bf24", "fn": "registryCoordinator()(address)", "is": "0xE20C2AE4F43ebd3C5F87e0918156be3A90806761"}
    found: 0xe20c2ae4f43ebd3c5f87e0918156be3a90806761
- [ok] proxyimpl: the transparent proxy, asked by its admin, runs this address's code
    {"call": "0xE20C2AE4F43ebd3C5F87e0918156be3A90806761", "fn": "implementation()(address)", "from": "0x7140e8e3997d46c828764c21f4857c1a499f64d6", "is": "0xEE99a6E9bD80b663cA9588e21F7a5ce2277fb876"}
    found: 0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876
- [ok] proxyapprover: the proxy in use has its own churn approver
    {"call": "0xE20C2AE4F43ebd3C5F87e0918156be3A90806761", "fn": "churnApprover()(address)", "is": "0xd866A497d06C9eD73d4ba5d2A89c01456c792113"}
    found: 0xd866a497d06c9ed73d4ba5d2a89c01456c792113
- [ok] proxyquorum: the proxy in use has one quorum
    {"call": "0xE20C2AE4F43ebd3C5F87e0918156be3A90806761", "fn": "quorumCount()(uint8)", "is": "1"}
    found: 1
- [ok] churncall: the churn approver's signature is checked through the ERC-1271 helper
    {"source": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "file": "lib/eigenlayer-middleware/src/RegistryCoordinator.sol", "line": 702, "has": "EIP1271SignatureUtils.checkSignature_EIP1271("}
    found: lib/eigenlayer-middleware/src/RegistryCoordinator.sol lines 702-702: EIP1271SignatureUtils.checkSignature_EIP1271(
- [ok] codebranch: the helper branches on whether the signer has code
    {"source": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "file": "lib/eigenlayer-contracts/src/contracts/libraries/EIP1271SignatureUtils.sol", "line": 29, "has": "if (signer.code.length > 0) {"}
    found: lib/eigenlayer-contracts/src/contracts/libraries/EIP1271SignatureUtils.sol lines 29-29: if (signer.code.length > 0) {
- [ok] erc1271: a signer with code is asked through ERC-1271
    {"source": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "file": "lib/eigenlayer-contracts/src/contracts/libraries/EIP1271SignatureUtils.sol", "line": 31, "has": "IERC1271(signer).isValidSignature(digestHash, signature) == EIP1271_MAGICVALUE"}
    found: lib/eigenlayer-contracts/src/contracts/libraries/EIP1271SignatureUtils.sol lines 31-31: IERC1271(signer).isValidSignature(digestHash, signature) == EIP1271_MAGICVALUE,
- [ok] ecdsa: ECDSA recovery is used only for a signer without code
    {"source": "0xee99a6e9bd80b663ca9588e21f7a5ce2277fb876", "file": "lib/eigenlayer-contracts/src/contracts/libraries/EIP1271SignatureUtils.sol", "line": 36, "has": "ECDSA.recover(digestHash, signature) == signer"}
    found: lib/eigenlayer-contracts/src/contracts/libraries/EIP1271SignatureUtils.sol lines 36-36: ECDSA.recover(digestHash, signature) == signer,
