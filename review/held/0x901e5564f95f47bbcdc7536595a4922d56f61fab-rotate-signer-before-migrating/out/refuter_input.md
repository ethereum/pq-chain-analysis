# The author proposes: not-affected

Not affected at this address: this is an upgradeable implementation template (RewardPoolTemplate_R0, in the project's contracts/upgrades/ folder, built on OpenZeppelin Initializable, OwnableUpgradeable, ERC20Upgradeable, PausableUpgradeable and ReentrancyGuardUpgradeable), not a proxy and not a standalone contract in use. It was never initialized at its own address: the Initializable flags in storage slot 0 are false, getTransactionNotary(), getMultiSigWallet() and owner() return the zero address, name() is empty, totalSupply() is 0 and the address holds 0 ETH. The only signed function, claimTokensFor, requires ECDSAUpgradeable.recover(messageHash, signature) == _transactionNotary (RewardPoolTemplate_R0.sol line 176). With the notary zero this can never pass: recover reverts when the recovered address is zero (ECDSAUpgradeable.sol line 80), and a well-formed signature that recovers another address reverts with 'bad signature'. The old claim that the owner key can be handed over is wrong: transferOwnership writes _owner (OwnableUpgradeable.sol line 72), which claimTokensFor never reads; _transactionNotary is written only in __RewardPool_init, called from the one-time initialize (RewardPoolTemplate_R0.sol lines 47-58), and no function replaces it after initialization. The setup function initialize is still open: whoever calls it becomes owner and chooses the notary, starting a fresh empty reward pool in this address's own storage. The study's runs table lists no proxy, copy, delegate or 7702 account running this code at the block (proxies_here 0, copies_direct 0, copies_same_deployer 0, run_by_proxy/delegate/7702 0), so it is implementation code never used on its own; initializing it would only start a new instance with the caller's own keys.

# The author's checks, as run

- [ok] uninit: the Initializable flag in slot 0 is false, so initialize() has never run
    {"storage": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "slot": "0x0", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] notary: the stored transaction notary, the key claimTokensFor compares against, is the zero address
    {"call": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "fn": "getTransactionNotary()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] multisig: the multi-sig wallet is unset (zero address)
    {"call": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "fn": "getMultiSigWallet()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner: owner() is the zero address, so no owner key exists
    {"call": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] name: the token name is empty, as on an uninitialized template
    {"call": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "fn": "name()(string)", "is": ""}
    found: 
- [ok] supply: total supply is 0; no tokens exist
    {"call": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] eth: the address holds 0 ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x901e5564f95f47bbcdc7536595a4922d56f61fab"], "is": 0}
    found: 0
- [ok] compare: claimTokensFor compares the ECDSA-recovered address with the stored transaction notary
    {"source": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "file": "contracts/upgrades/RewardPoolTemplate_R0.sol", "line": 176, "has": "require(ECDSAUpgradeable.recover(messageHash, signature) == _transactionNotary, \"bad signature\");"}
    found: /contracts/upgrades/RewardPoolTemplate_R0.sol lines 176-176: require(ECDSAUpgradeable.recover(messageHash, signature) == _transactionNotary, "bad signature");
- [ok] recover-zero: recover reverts instead of returning the zero address
    {"source": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "line": 80, "has": "require(signer != address(0), \"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 80-80: require(signer != address(0), "ECDSA: invalid signature");
- [ok] claim-reverts: a well-formed signature recovers a non-notary address and reverts with bad signature
    {"call": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "fn": "claimTokensFor(uint256,uint256,uint256,address,bytes)", "args": [1, 1, 999999999, "0x000000000000000000000000000000000000dEaD", "0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b"], "reverts_with": "bad signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: bad signature', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] owner-write: transferOwnership writes _owner, which claimTokensFor never reads
    {"source": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "line": 72, "has": "_owner = newOwner;"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 72-72: _owner = newOwner;
- [ok] notary-write: the notary is written only inside __RewardPool_init, called from initialize
    {"source": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "file": "contracts/upgrades/RewardPoolTemplate_R0.sol", "line": 58, "has": "_transactionNotary = transactionNotary;"}
    found: /contracts/upgrades/RewardPoolTemplate_R0.sol lines 58-58: _transactionNotary = transactionNotary;
- [ok] init-initializer: initialize is guarded by the initializer modifier, so it runs at most once
    {"source": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "file": "contracts/upgrades/RewardPoolTemplate_R0.sol", "line": 47, "has": "external initializer"}
    found: /contracts/upgrades/RewardPoolTemplate_R0.sol lines 47-47: function initialize(string calldata symbol, string calldata name, uint8 decimals_, address transactionNotary, address mu
- [ok] init-once: the initializer modifier passes only while _initialized is false
    {"source": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 34, "has": "require(_initializing || !_initialized, \"Initializable: contract is already initialized\");"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 34-34: require(_initializing || !_initialized, "Initializable: contract is already initialized");
- [ok] code: the address is a plain contract of 14,261 bytes, not a 7702 delegation
    {"code": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "is": "contract", "bytes": 14261}
    found: contract, 14,261 bytes
- [ok] eip1967: the EIP-1967 implementation slot is zero; the address is not a proxy
    {"storage": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-open: a simulated initialize call from an arbitrary sender succeeds, so initialize is still open
    {"call": "0x901e5564f95f47bbcdc7536595a4922d56f61fab", "fn": "initialize(string,string,uint8,address,address,address,uint16)()", "args": ["SYM", "NAME", 18, "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003", 1], "from": "0x000000000000000000000000000000000000dEaD", "is": "0x"}
    found: 
