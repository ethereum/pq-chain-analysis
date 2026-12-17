# The author proposes: not-affected

This is Othentic AvsGovernance implementation code that is not used on its own. It has never been set up here: the Initializable slot is zero, and the governance storage slot that holds the allowlist flag and the allowlist signer is zero, so no signer is stored and the signed allowlist check is switched off. It holds no ETH, and Othentic's factory does not count it as one of its governance deployments. The factory's governance beacon 0x28e06ce6b25529e736d45aff7c82ef4fc6f710be runs implementation 0xc4c93ad215064c193511d292674639a3eb349d15 at the block, not this code; proxies such as 0x75195699f659ed67083691c2c48f23d0b907b559 run that beacon and have no row yet.

# The author's checks, as run

- [ok] init-zero: the Initializable storage at this address is zero: it has never been set up here
    {"storage": "0x839b36cdeebdb70dbf97c81a5121a26f29a2e621", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-slot: this is the slot where the initializer records that it ran
    {"source": "0x839b36cdeebdb70dbf97c81a5121a26f29a2e621", "file": "lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol", "line": 77, "has": "INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] allowlist-gate: the auth token is recovered and compared with the stored allowlist signer only when the allowlist flag is set
    {"source": "0x839b36cdeebdb70dbf97c81a5121a26f29a2e621", "file": "lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol", "lines": [330, 332], "has": "if (_sd.isAllowlisted) {"}
    found: lib/contracts/src/NetworkManagement/L1/AvsGovernance.sol lines 330-332: if (_sd.isAllowlisted) { if (_authToken.length == 0) revert MissingAuthToken(_authToken); if (!_authToken.verifyAuthToke
- [ok] storage-pos: governance storage starts at keccak256("storage.avs.governance") - 1; isAllowlisted and allowlistSigner share its seventh slot
    {"source": "0x839b36cdeebdb70dbf97c81a5121a26f29a2e621", "file": "lib/contracts/src/NetworkManagement/L1/AvsGovernanceStorage.sol", "line": 51, "has": "uint256(keccak256(\"storage.avs.governance\")) - 1"}
    found: lib/contracts/src/NetworkManagement/L1/AvsGovernanceStorage.sol lines 51-51: uint256 constant private STORAGE_POSITION = uint256(keccak256("storage.avs.governance")) - 1;
- [ok] allowlist-slot-zero: the allowlist flag is off and no allowlist signer is stored at this address
    {"storage": "0x839b36cdeebdb70dbf97c81a5121a26f29a2e621", "slot": "0x3e2bfe19d7b287e1320a5adb4ca1cb62f90c30e328e073ba40443179d690e11f", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth-zero: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x839b36cdeebdb70dbf97c81a5121a26f29a2e621"], "is": "0"}
    found: 0
- [ok] factory-not-verified: Othentic's L1 AVS factory does not count this address as a governance deployment
    {"call": "0x64ea2f2dee9eed5439468e92cf8af8cd9ea0a994", "fn": "isVerifiedAvsGovernanceDeployment(address)(bool)", "args": ["0x839b36cdeebdb70dbf97c81a5121a26f29a2e621"], "is": "false"}
    found: False
- [ok] factory-verifies-proxy: the factory counts proxy 0x75195699 as one of its governance deployments
    {"call": "0x64ea2f2dee9eed5439468e92cf8af8cd9ea0a994", "fn": "isVerifiedAvsGovernanceDeployment(address)(bool)", "args": ["0x75195699f659ed67083691c2c48f23d0b907b559"], "is": "true"}
    found: True
- [ok] proxy-beacon: that governance proxy runs beacon 0x28e06ce6
    {"storage": "0x75195699f659ed67083691c2c48f23d0b907b559", "slot": "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50", "is": "0x00000000000000000000000028e06ce6b25529e736d45aff7c82ef4fc6f710be"}
    found: 0x00000000000000000000000028e06ce6b25529e736d45aff7c82ef4fc6f710be
- [ok] beacon-impl: the governance beacon runs implementation 0xc4c93ad2, not this address
    {"call": "0x28e06ce6b25529e736d45aff7c82ef4fc6f710be", "fn": "implementation()(address)", "is": "0xc4c93ad215064c193511d292674639a3eb349d15"}
    found: 0xc4c93ad215064c193511d292674639a3eb349d15
