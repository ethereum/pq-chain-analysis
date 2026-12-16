# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bridge never set up; validators moving to real code could not sign

Contract: ForeignBridgeErcToNative 0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#code)

Why this severity: Breaks only if a validator moves its account to real code; the bridge has no validators set yet.

What happens: This bridge is uninitialized: no validator contract, owner or token is set; it holds no ETH. Anyone can initialize it with their own validator contract. Withdrawals then need ecrecover signatures from listed validators; a validator with real code stops counting, a 7702 delegation still works.

What the team can do: Set up the bridge with a validator contract whose validators can be replaced, before relying on it.

Evidence:
- [executeSignatures](https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#code) checks each signature with ecrecover and requires a listed validator.
- [initialize](https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#code) is callable by anyone while uninitialized and sets the validator contract and owner.
- [The bridge](https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#readContract) reports isInitialized false, and its validator contract, owner and token are zero.

# Sentences of What happens

- what-1: This bridge is uninitialized: no validator contract, owner or token is set; it holds no ETH.  (checks: uninit, vc, owner, token, deployed, eth)
- what-2: Anyone can initialize it with their own validator contract.  (checks: init-open, src-init-guard, src-relevant, src-init-vc, src-init-set)
- what-3: Withdrawals then need ecrecover signatures from listed validators; a validator with real code stops counting, a 7702 delegation still works.  (checks: src-exec, src-ecdsa, src-vc)

# Other parts and their checks

- evidence-1: checks src-exec, src-ecdsa
- evidence-2: checks init-open, src-init-guard, src-init-vc, src-init-set
- evidence-3: checks uninit, vc, owner, token
- justification: checks uninit, src-ecdsa, src-init-open
- action: checks init-open, src-init-vc, src-ecdsa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code: the address holds the 17,357-byte bridge code
    {"code": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "is": "contract", "bytes": 17357}
    found: contract, 17,357 bytes
- [ok] uninit: the bridge was never initialized
    {"call": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "fn": "isInitialized()(bool)", "is": false}
    found: False
- [ok] vc: no validator contract is set
    {"call": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "fn": "validatorContract()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner: no owner is set
    {"call": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] token: no bridge token is set
    {"call": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "fn": "erc20token()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] deployed: initialize never ran: the deployment block is zero
    {"call": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "fn": "deployedAtBlock()(uint256)", "is": 0}
    found: 0
- [ok] req: requiredSignatures reverts on the zero validator contract
    {"call": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "fn": "requiredSignatures()(uint256)", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] exec: the signed entry point reverts before any signature is checked
    {"call": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "fn": "executeSignatures(bytes,bytes)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"], "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] eth: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b"], "is": 0}
    found: 0
- [ok] init-open: anyone can call initialize with valid arguments and it succeeds
    {"call": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "fn": "initialize(address,address,uint256,uint256,uint256[],uint256[],address,uint256,address)(bool)", "args": ["0xb289f0e6fbdff8eee340498a56e1787b303f1b6d", "0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359", 1, 1, [1000000000000000000, 100000000000000000, 10000000000000000], [1000000000000000000, 100000000000000000], "0x0000000000000000000000000000000000000001", 0, "0x0000000000000000000000000000000000000001"], "from": "0x0000000000000000000000000000000000000002", "is": true}
    found: True
- [ok] src-exec: executeSignatures checks signatures against the validator contract
    {"source": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "file": "ForeignBridgeErcToNative.sol", "line": 745, "has": "Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);"}
    found: ForeignBridgeErcToNative.sol lines 745-745: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
- [ok] src-vc: the validator contract address is read from storage
    {"source": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "file": "ForeignBridgeErcToNative.sol", "line": 88, "has": "return IBridgeValidators(addressStorage[VALIDATOR_CONTRACT]);"}
    found: ForeignBridgeErcToNative.sol lines 88-88: return IBridgeValidators(addressStorage[VALIDATOR_CONTRACT]);
- [ok] src-ecdsa: the signature is recovered with ecrecover and must be a listed validator
    {"source": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "file": "ForeignBridgeErcToNative.sol", "lines": [244, 245], "has": "address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));"}
    found: ForeignBridgeErcToNative.sol lines 244-245: address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));
- [ok] src-init-guard: initialize is guarded only by the one-shot initialized flag
    {"source": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "file": "ForeignBridgeErcToNative.sol", "line": 1230, "has": "require(!isInitialized());"}
    found: ForeignBridgeErcToNative.sol lines 1230-1230: require(!isInitialized());
- [ok] src-init-vc: initialize writes the validator contract address
    {"source": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "file": "ForeignBridgeErcToNative.sol", "line": 1243, "has": "addressStorage[VALIDATOR_CONTRACT] = _validatorContract;"}
    found: ForeignBridgeErcToNative.sol lines 1243-1243: addressStorage[VALIDATOR_CONTRACT] = _validatorContract;
- [ok] src-init-set: initialize sets the owner and marks the bridge initialized
    {"source": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "file": "ForeignBridgeErcToNative.sol", "lines": [1254, 1256], "has": "setOwner(_owner); _setBridgeContractOnOtherSide(_bridgeOnOtherSide); setInitialize();"}
    found: ForeignBridgeErcToNative.sol lines 1254-1256: setOwner(_owner); _setBridgeContractOnOtherSide(_bridgeOnOtherSide); setInitialize();
- [ok] src-relevant: onlyRelevantSender passes when the address has no upgradeabilityOwner() function, so anyone can initialize it
    {"source": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "file": "ForeignBridgeErcToNative.sol", "lines": [364, 370], "has": "modifier onlyRelevantSender() {"}
    found: ForeignBridgeErcToNative.sol lines 364-370: modifier onlyRelevantSender() { // proxy owner if used through proxy, address(0) otherwise require( !address(this).call(
- [ok] src-init-open: initialize is external and guarded only by onlyRelevantSender and the initialized flag
    {"source": "0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b", "file": "ForeignBridgeErcToNative.sol", "line": 1229, "has": "external onlyRelevantSender returns (bool) {"}
    found: ForeignBridgeErcToNative.sol lines 1229-1229: ) external onlyRelevantSender returns (bool) {
