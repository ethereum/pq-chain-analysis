# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Claims stop validating if the issuer's management key takes real code

Contract: ClaimIssuer 0xbaf948657daf4315098644c9b7c880146174ff4e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbaf948657daf4315098644c9b7c880146174ff4e#code)

Why this severity: A 7702 delegation keeps working; an account taking real code breaks the claims it signs, and a key can be added first.

What happens: A claim is valid only when its signature recovers to a key this issuer holds for signing claims. Its one key is a management key whose account holds an EIP-7702 delegation. If that account takes real code, the claims it signs stop validating; a new key can be added first.

What the team can do: Add a separate claim key with addKey from the management account before it takes real code, and re-sign the claims it issued.

Evidence:
- [isClaimValid](https://eth.blockscout.com/address/0xbaf948657daf4315098644c9b7c880146174ff4e?tab=contract) recovers the signer with ecrecover, requires claim purpose 3 and an unrevoked signature.
- [The account of its one key](https://etherscan.io/address/0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea) holds an EIP-7702 delegation, so its claims still validate, and it can add a replacement key.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns nothing for an account with real code; an EIP-7702 delegation still recovers.

# Sentences of What happens

- what-1: A claim is valid only when its signature recovers to a key this issuer holds for signing claims.  (checks: claim-hash, claim-prefix, claim-recover, claim-hashaddr, ecrecover, purpose, claim-check)
- what-2: Its one key is a management key whose account holds an EIP-7702 delegation.  (checks: keys1, keys2, keys3, keys4, mgmt-claim, purpose, key-code)
- what-3: If that account takes real code, the claims it signs stop validating; a new key can be added first.  (checks: ref-eip, ecrecover, zero-claim, claim-check, onlymgr, addkey, mgmt-adds)

# Other parts and their checks

- evidence-1: checks claim-recover, claim-hashaddr, purpose, claim-check, ecrecover
- evidence-2: checks key-code, key-nonce, keys1, mgmt-claim, mgmt-adds, onlymgr, addkey
- evidence-3: checks ref-eip
- justification: checks key-code, ref-eip, addkey, mgmt-adds
- action: checks addkey, onlymgr, mgmt-adds, claim-check, ecrecover
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"name": "ClaimIssuer"}

# The author's checks, as run

- [ok] name: the verified contract is ClaimIssuer
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/ClaimIssuer.sol", "line": 7, "has": "contract ClaimIssuer is IClaimIssuer, Identity {"}
    found: @onchain-id/solidity/contracts/ClaimIssuer.sol lines 7-7: contract ClaimIssuer is IClaimIssuer, Identity {
- [ok] claim-hash: the claim hash covers the identity, the topic and the data
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/ClaimIssuer.sol", "lines": [53, 55], "has": "bytes32 dataHash = keccak256(abi.encode(_identity, claimTopic, data));"}
    found: @onchain-id/solidity/contracts/ClaimIssuer.sol lines 53-55: bytes32 dataHash = keccak256(abi.encode(_identity, claimTopic, data)); // Use abi.encodePacked to concatenate the messag
- [ok] claim-prefix: the hash is prefixed as an Ethereum signed message before recovery
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/ClaimIssuer.sol", "line": 55, "has": "Ethereum Signed Message"}
    found: @onchain-id/solidity/contracts/ClaimIssuer.sol lines 55-55: bytes32 prefixedHash = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash));
- [ok] claim-recover: isClaimValid recovers the signer from the signature
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/ClaimIssuer.sol", "line": 58, "has": "address recovered = getRecoveredAddress(sig, prefixedHash);"}
    found: @onchain-id/solidity/contracts/ClaimIssuer.sol lines 58-58: address recovered = getRecoveredAddress(sig, prefixedHash);
- [ok] claim-hashaddr: the recovered address is hashed and looked up as a key
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/ClaimIssuer.sol", "line": 61, "has": "bytes32 hashedAddr = keccak256(abi.encode(recovered));"}
    found: @onchain-id/solidity/contracts/ClaimIssuer.sol lines 61-61: bytes32 hashedAddr = keccak256(abi.encode(recovered));
- [ok] claim-check: a claim passes only for a claim-purpose key and an unrevoked signature
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/ClaimIssuer.sol", "line": 65, "has": "if (keyHasPurpose(hashedAddr, 3) && (isClaimRevoked(sig) == false)) {"}
    found: @onchain-id/solidity/contracts/ClaimIssuer.sol lines 65-65: if (keyHasPurpose(hashedAddr, 3) && (isClaimRevoked(sig) == false)) {
- [ok] ecrecover: the signer is recovered with ecrecover
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/Identity.sol", "line": 563, "has": "address recoveredAddress = ecrecover(dataHash, va, ra, sa);"}
    found: @onchain-id/solidity/contracts/Identity.sol lines 563-563: address recoveredAddress = ecrecover(dataHash, va, ra, sa);
- [ok] purpose: a management key passes the claim-purpose test
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/Identity.sol", "lines": [477, 493], "has": "if (purpose == 1 || purpose == _purpose) return true;"}
    found: @onchain-id/solidity/contracts/Identity.sol lines 477-493: function keyHasPurpose(bytes32 _key, uint256 _purpose) public override view returns(bool result) { Key memory key = _key
- [ok] onlymgr: addKey admits the identity itself or a caller whose address holds a management key
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/Identity.sol", "lines": [28, 32], "has": "require(msg.sender == address(this) || keyHasPurpose(keccak256(abi.encode(msg.sender)), 1)"}
    found: @onchain-id/solidity/contracts/Identity.sol lines 28-32: modifier onlyManager() { require(msg.sender == address(this) || keyHasPurpose(keccak256(abi.encode(msg.sender)), 1) , "P
- [ok] addkey: addKey stores a key with a purpose
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/Identity.sol", "lines": [181, 187], "has": "function addKey(bytes32 _key, uint256 _purpose, uint256 _type)"}
    found: @onchain-id/solidity/contracts/Identity.sol lines 181-187: function addKey(bytes32 _key, uint256 _purpose, uint256 _type) public delegatedOnly onlyManager override returns (bool s
- [ok] revoke: a management key can revoke a claim signature
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/ClaimIssuer.sol", "lines": [16, 22], "has": "function revokeClaimBySignature(bytes calldata signature) external override delegatedOnly onlyManager {"}
    found: @onchain-id/solidity/contracts/ClaimIssuer.sol lines 16-22: function revokeClaimBySignature(bytes calldata signature) external override delegatedOnly onlyManager { require(!revoked
- [ok] keys1: the issuer holds one management key
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "getKeysByPurpose(uint256)(bytes32[])", "args": [1], "is": ["0x0c083f4842fdbf3d8c253cb7a10d5dc9eee0b77b54ddef51dc2863485454c8a5"]}
    found: (b'\x0c\x08?HB\xfd\xbf=\x8c%<\xb7\xa1\r]\xc9\xee\xe0\xb7{T\xdd\xefQ\xdc(cHTT\xc8\xa5',)
- [ok] keys2: no action key is held
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "getKeysByPurpose(uint256)(bytes32[])", "args": [2], "is": []}
    found: ()
- [ok] keys3: no claim-signing key is held
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "getKeysByPurpose(uint256)(bytes32[])", "args": [3], "is": []}
    found: ()
- [ok] keys4: no encryption key is held
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "getKeysByPurpose(uint256)(bytes32[])", "args": [4], "is": []}
    found: ()
- [ok] mgmt-claim: the management key passes the claim-purpose test
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "keyHasPurpose(bytes32,uint256)(bool)", "args": ["0x0c083f4842fdbf3d8c253cb7a10d5dc9eee0b77b54ddef51dc2863485454c8a5", 3], "is": true}
    found: True
- [ok] zero-claim: the hash of the zero address holds no purpose, so a failed recovery matches nothing
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "keyHasPurpose(bytes32,uint256)(bool)", "args": ["0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563", 3], "is": false}
    found: False
- [ok] mgmt-adds: the account 0x5979d0e5... is accepted as a management key by addKey
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "addKey(bytes32,uint256,uint256)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000001", 3, 1], "from": "0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea", "is": true}
    found: True
- [ok] mgmt-only: no other sender can add a key
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "addKey(bytes32,uint256,uint256)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000001", 3, 1], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "Permissions: Sender does not have management key"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Permissions: Sender does not have management key', 'data': '0x08c379a0000000000000000000000000000000000000)
- [ok] execute: the identity acts through execute only for a management or action key
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/Identity.sol", "lines": [79, 102], "has": "if (keyHasPurpose(keccak256(abi.encode(msg.sender)), 1)) {"}
    found: @onchain-id/solidity/contracts/Identity.sol lines 79-102: function execute(address _to, uint256 _value, bytes memory _data) external delegatedOnly override payable returns (uint2
- [ok] approve: approve needs a management key for a call to the identity itself
    {"source": "0xbaf948657daf4315098644c9b7c880146174ff4e", "file": "@onchain-id/solidity/contracts/Identity.sol", "lines": [220, 234], "has": "require(keyHasPurpose(keccak256(abi.encode(msg.sender)), 1), \"Sender does not have management key\");"}
    found: @onchain-id/solidity/contracts/Identity.sol lines 220-234: function approve(uint256 _id, bool _approve) public delegatedOnly override returns (bool success) { require(_id < _execu
- [ok] key-code: the key's account holds an EIP-7702 delegation, not real code
    {"code": "0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea", "is": "delegation", "target": "0xdab6351800f3b48ebb518259950303dbffc2ad18"}
    found: delegation, 23 bytes, delegated to 0xdab6351800f3b48ebb518259950303dbffc2ad18
- [ok] key-nonce: the key's account has sent 22 transactions, so it is live
    {"nonce": "0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea", "is": 22}
    found: 22
- [ok] slot6: the issuer is initialized and open to interaction
    {"storage": "0xbaf948657daf4315098644c9b7c880146174ff4e", "slot": 6, "is": 257}
    found: 0x0000000000000000000000000000000000000000000000000000000000000101
- [ok] version: the runtime code reports ONCHAINID version 2.2.1
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "version()(string)", "is": "2.2.1"}
    found: 2.2.1
- [ok] code-bytes: the address runs its own 11,687-byte code
    {"code": "0xbaf948657daf4315098644c9b7c880146174ff4e", "is": "contract", "bytes": 11687}
    found: contract, 11,687 bytes
- [ok] no-1271: the ERC-1271 selector is absent, so a signer contract is never asked
    {"bytecode": "0xbaf948657daf4315098644c9b7c880146174ff4e", "has": "1626ba7e", "absent": true}
    found: absent in 11,687 bytes
- [ok] no-1271-legacy: the legacy isValidSignature selector is absent
    {"bytecode": "0xbaf948657daf4315098644c9b7c880146174ff4e", "has": "20c13b0b", "absent": true}
    found: absent in 11,687 bytes
- [ok] ec-all-gas: the STATICCALL to precompile 1 is given all remaining gas
    {"bytecode": "0xbaf948657daf4315098644c9b7c880146174ff4e", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 11,687 bytes
- [ok] init-reverts: the issuer cannot be re-initialized with another key
    {"call": "0xbaf948657daf4315098644c9b7c880146174ff4e", "fn": "initialize(address)()", "args": ["0x1111111111111111111111111111111111111111"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "Initial key was already setup."}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initial key was already setup.', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000)
- [skip] ref-eip: ecrecover returns nothing for real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] bal: the issuer holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xbaf948657daf4315098644c9b7c880146174ff4e"], "is": 0}
    found: 0
- [ok] keyadded: the constructor added the one key with purpose 1
    {"logs": "0xbaf948657daf4315098644c9b7c880146174ff4e", "topic": "0x480000bb1edad8ca1470381cc334b1917fbd51c6531f3a623ea8e0ec7e38a6e9", "topics": ["0x0c083f4842fdbf3d8c253cb7a10d5dc9eee0b77b54ddef51dc2863485454c8a5", "0x0000000000000000000000000000000000000000000000000000000000000001"], "from": 25536435, "to": 25536435, "count": 1, "has": "0x0c083f4842fdbf3d8c253cb7a10d5dc9eee0b77b54ddef51dc2863485454c8a5"}
    found: 1 logs in blocks 25,536,435 to 25,536,435, the last in block 25,536,435
