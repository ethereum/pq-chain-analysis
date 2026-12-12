# The author proposes: not-affected

Not affected at this address. It is the implementation that three 44-byte proxy contracts delegate to: 0xb070fca3c1dcd6cdb3fa18481056ef44e058ddb1, 0x63f86b4d62556d771a3ee89b51c5a9aa18b5181f and 0xe8f0635591190fb626f9d13c49b60626561ed145. It was never set up on its own, and it cannot be: its constructor disables the initializers, so the initializable slot holds the highest version, initialize reverts InvalidInitialization, and no owner can ever be set. Every function that writes the cosigner, the mintable flag, the supply cap or the mint stages needs that owner, and an outsider's setCosigner and setMintable revert Unauthorized. The stored cosigner, the mintable flag, the supply cap, the stages, the supply and the token name are all empty at the block. The cosign check therefore never runs here: it needs a stored cosigner, a call to the cosign check itself reverts CosignerNotSet, and mint reverts NotMintable before any signature is read. The signed path is closed for good at this address, which holds no ETH. The code is in use only through the three proxies: each has its own owner, is mintable and has minted tokens (1, 38 and 2,000), and none has a cosigner set at the block, so the signed path is dormant in them until an owner sets one. The three are the copies in use, and each needs its own row. The cosign check would also ask a signer whose account has real code through ERC-1271 after the recovery fails, so the code is not ECDSA-only; no signer is ever set here in any case.

# The author's checks, as run

- [ok] impl-code: this address holds 20,034 bytes of contract code
    {"code": "0x00000000b55a1126458841cc756e565c50759484", "is": "contract", "bytes": 20034}
    found: contract, 20,034 bytes
- [ok] impl-init-slot: the initializable slot holds the highest version with nothing initializing: the initializers are disabled for good
    {"storage": "0x00000000b55a1126458841cc756e565c50759484", "slot": "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf601132", "is": "0x000000000000000000000000000000000000000000000001fffffffffffffffe"}
    found: 0x000000000000000000000000000000000000000000000001fffffffffffffffe
- [ok] impl-erc721a-slot: the ERC721A initializer's own slot is empty: it never ran here either
    {"storage": "0x00000000b55a1126458841cc756e565c50759484", "slot": "0xee151c8401928dc223602bb187aff91b9a56c7cae5476ef1b3287b085a16c85f", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-init-reverts: a call to initialize is refused with InvalidInitialization
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "initialize(string,string,address)()", "args": ["x", "y", "0x0000000000000000000000000000000000000001"], "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] impl-name: the token name is empty: no collection was ever set up here
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-owner: no owner is stored at this address
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-owner-slot: the owner slot itself is empty, so nobody holds the owner role
    {"storage": "0x00000000b55a1126458841cc756e565c50759484", "slot": "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-cosigner: no cosigner is set at this address
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "getCosigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-mintable: the contract is not mintable
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "getMintable()(bool)", "is": false}
    found: False
- [ok] impl-max-supply: the maximum supply is zero
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "getMaxMintableSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-stages: there are no mint stages
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "getNumberStages()(uint256)", "is": 0}
    found: 0
- [ok] impl-total-supply: no token exists at this address
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-mint-refused: a mint from an outsider is refused with NotMintable before any signature is read
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "mint(uint32,uint32,bytes32[],uint256,bytes)()", "args": [1, 0, [], 0, "0x"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "0x12a59152"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x12a59152'})
- [ok] impl-cosign-refused: the cosign check itself reverts CosignerNotSet, so no recovery is made here
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "assertValidCosign(address,uint32,uint256,bytes,uint256)()", "args": ["0x1111111111111111111111111111111111111111", 1, 0, "0x", 0], "reverts_with": "0xa77a9f66"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xa77a9f66'})
- [ok] impl-set-cosigner: an outsider cannot set a cosigner: the setter needs the owner, and there is none
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "setCosigner(address)()", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "0x82b42900"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x82b42900'})
- [ok] impl-set-mintable: an outsider cannot make the contract mintable
    {"call": "0x00000000b55a1126458841cc756e565c50759484", "fn": "setMintable(bool)()", "args": [true], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "0x82b42900"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x82b42900'})
- [ok] impl-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x00000000b55a1126458841cc756e565c50759484"], "is": 0}
    found: 0
- [ok] src-ctor-lock: the constructor disables the initializers, so the highest version in the slot is permanent
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "line": 43, "has": "_disableInitializers();"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 43-43: _disableInitializers();
- [ok] src-initializer: initialize is the only function guarded as an initializer
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "lines": [50, 53], "has": "external initializer initializerERC721A"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 50-53: function initialize(string calldata name, string calldata symbol, address initialOwner) external initializer initializer
- [ok] src-init-owner: the initializer is the only place the owner is written
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "line": 61, "has": "_initializeOwner(initialOwner);"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 61-61: _initializeOwner(initialOwner);
- [ok] src-canmint: a mint stops at the mintable flag before any signature is read
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "line": 101, "has": "if (!_mintable) revert NotMintable();"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 101-101: if (!_mintable) revert NotMintable();
- [ok] src-supply: a mint also stops when the supply cap is zero
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "line": 108, "has": "if (totalSupply() + qty > _maxMintableSupply) revert NoSupplyLeft();"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 108-108: if (totalSupply() + qty > _maxMintableSupply) revert NoSupplyLeft();
- [ok] src-cosign-branch: the cosign check runs only when a cosigner is stored
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "line": 421, "has": "if (getCosigner() != address(0)) {"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 421-421: if (getCosigner() != address(0)) {
- [ok] src-set-cosigner: the cosigner is written only by an owner-only setter
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "line": 288, "has": "function setCosigner(address cosigner) external override onlyOwner {"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 288-288: function setCosigner(address cosigner) external override onlyOwner {
- [ok] src-set-mintable: the mintable flag is written only by an owner-only setter
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "line": 306, "has": "function setMintable(bool mintable) external onlyOwner {"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 306-306: function setMintable(bool mintable) external onlyOwner {
- [ok] src-recover: the cosign check compares the signature with the stored cosigner
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/common/Cosignable.sol", "line": 110, "has": "SignatureCheckerLib.isValidSignatureNow("}
    found: contracts/common/Cosignable.sol lines 110-110: SignatureCheckerLib.isValidSignatureNow(
- [ok] src-cosigner-zero: with no cosigner stored, the digest and the check revert CosignerNotSet
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/common/Cosignable.sol", "line": 82, "has": "if ($.cosigner == address(0)) revert CosignerNotSet();"}
    found: contracts/common/Cosignable.sol lines 82-82: if ($.cosigner == address(0)) revert CosignerNotSet();
- [ok] src-erc1271: a signer whose account has real code is also asked through ERC-1271 after the recovery fails, so the check is not ECDSA-only
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "line": 88, "has": "let f := shl(224, 0x1626ba7e)"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 88-88: let f := shl(224, 0x1626ba7e)
- [ok] src-onlyowner: every owner-only setter compares the caller with the stored owner
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "lib/solady/src/auth/Ownable.sol", "line": 155, "has": "if iszero(eq(caller(), sload(_OWNER_SLOT))) {"}
    found: lib/solady/src/auth/Ownable.sol lines 155-155: if iszero(eq(caller(), sload(_OWNER_SLOT))) {
- [ok] clone1-code: the first proxy holds 44 bytes of code
    {"code": "0xb070fca3c1dcd6cdb3fa18481056ef44e058ddb1", "is": "contract", "bytes": 44}
    found: contract, 44 bytes
- [ok] clone1-target: the first proxy pushes this address as its delegate target
    {"bytecode": "0xb070fca3c1dcd6cdb3fa18481056ef44e058ddb1", "has": "7300000000b55a1126458841cc756e565c50759484"}
    found: present in 44 bytes
- [ok] clone1-owner: the first proxy has its own owner
    {"call": "0xb070fca3c1dcd6cdb3fa18481056ef44e058ddb1", "fn": "owner()(address)", "is": "0xD259703008ED80b08A6590dd89ae329B7aEf9fA0"}
    found: 0xd259703008ed80b08a6590dd89ae329b7aef9fa0
- [ok] clone1-cosigner: no cosigner is set in the first proxy
    {"call": "0xb070fca3c1dcd6cdb3fa18481056ef44e058ddb1", "fn": "getCosigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] clone1-mintable: the first proxy is mintable
    {"call": "0xb070fca3c1dcd6cdb3fa18481056ef44e058ddb1", "fn": "getMintable()(bool)", "is": true}
    found: True
- [ok] clone1-supply: one token exists in the first proxy, so its copy of the code has minted
    {"call": "0xb070fca3c1dcd6cdb3fa18481056ef44e058ddb1", "fn": "totalSupply()(uint256)", "is": 1}
    found: 1
- [ok] clone2-code: the second proxy holds 44 bytes of code
    {"code": "0x63f86b4d62556d771a3ee89b51c5a9aa18b5181f", "is": "contract", "bytes": 44}
    found: contract, 44 bytes
- [ok] clone2-target: the second proxy pushes this address as its delegate target
    {"bytecode": "0x63f86b4d62556d771a3ee89b51c5a9aa18b5181f", "has": "7300000000b55a1126458841cc756e565c50759484"}
    found: present in 44 bytes
- [ok] clone2-owner: the second proxy has its own owner
    {"call": "0x63f86b4d62556d771a3ee89b51c5a9aa18b5181f", "fn": "owner()(address)", "is": "0xDb0c21275616eeC5D8246C7AF23b0197ebB3d8D3"}
    found: 0xdb0c21275616eec5d8246c7af23b0197ebb3d8d3
- [ok] clone2-cosigner: no cosigner is set in the second proxy
    {"call": "0x63f86b4d62556d771a3ee89b51c5a9aa18b5181f", "fn": "getCosigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] clone2-mintable: the second proxy is mintable
    {"call": "0x63f86b4d62556d771a3ee89b51c5a9aa18b5181f", "fn": "getMintable()(bool)", "is": true}
    found: True
- [ok] clone2-supply: 38 tokens exist in the second proxy, so its copy of the code has minted
    {"call": "0x63f86b4d62556d771a3ee89b51c5a9aa18b5181f", "fn": "totalSupply()(uint256)", "is": 38}
    found: 38
- [ok] clone3-code: the third proxy holds 44 bytes of code
    {"code": "0xe8f0635591190fb626f9d13c49b60626561ed145", "is": "contract", "bytes": 44}
    found: contract, 44 bytes
- [ok] clone3-target: the third proxy pushes this address as its delegate target
    {"bytecode": "0xe8f0635591190fb626f9d13c49b60626561ed145", "has": "7300000000b55a1126458841cc756e565c50759484"}
    found: present in 44 bytes
- [ok] clone3-owner: the third proxy has its own owner
    {"call": "0xe8f0635591190fb626f9d13c49b60626561ed145", "fn": "owner()(address)", "is": "0x24575925A38A60eFb08189C83796e243c27147e2"}
    found: 0x24575925a38a60efb08189c83796e243c27147e2
- [ok] clone3-cosigner: no cosigner is set in the third proxy
    {"call": "0xe8f0635591190fb626f9d13c49b60626561ed145", "fn": "getCosigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] clone3-mintable: the third proxy is mintable
    {"call": "0xe8f0635591190fb626f9d13c49b60626561ed145", "fn": "getMintable()(bool)", "is": true}
    found: True
- [ok] clone3-supply: 2,000 tokens exist in the third proxy, so its copy of the code has minted
    {"call": "0xe8f0635591190fb626f9d13c49b60626561ed145", "fn": "totalSupply()(uint256)", "is": 2000}
    found: 2000
- [ok] src-setup: setup, which writes the mintable flag, the supply cap and the stages, is owner-only
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "lines": [246, 254], "has": ") external onlyOwner {"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 246-254: function setup( uint256 maxMintableSupply, uint256 globalWalletLimit, address mintCurrency, address fundReceiver, MintSt
- [ok] src-set-stages: the mint stages are written only by an owner-only setter
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "line": 300, "has": "function setStages(MintStageInfo[] calldata newStages) external onlyOwner {"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 300-300: function setStages(MintStageInfo[] calldata newStages) external onlyOwner {
- [ok] src-set-max-supply: the supply cap is written only by an owner-only setter
    {"source": "0x00000000b55a1126458841cc756e565c50759484", "file": "contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol", "line": 321, "has": "function setMaxMintableSupply(uint256 maxMintableSupply) external virtual onlyOwner {"}
    found: contracts/nft/erc721m/ERC721MInitializableV1_0_0.sol lines 321-321: function setMaxMintableSupply(uint256 maxMintableSupply) external virtual onlyOwner {
