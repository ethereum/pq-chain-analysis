# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant NFT floor oracle's fixed message signer cannot move to real code

Contract: NFTFloorOracle 0x84a30ee3a5801479f58a61106a811eb85b1153d9 · project paraspace
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x84a30ee3a5801479f58a61106a811eb85b1153d9#code)

Why this severity: Signed price messages stop if the fixed signer's account takes real code; only a new deployment changes the signer.

What happens: This oracle takes NFT floor prices over Chainlink CCIP only with a signature from one key fixed at deploy. It is dormant: no message since 2025-09-07, so price reads revert as expired; it restarts if the sender sends again. A signer with real code is asked via ERC-1271 with only a 65-byte signature.

What the team can do: Deploy a new oracle with a new signer before the current signer's account takes real code, if this dormant oracle is to resume.

Evidence:
- [validateMessageIdSignature](https://etherscan.io/address/0x84a30ee3a5801479f58a61106a811eb85b1153d9#code) checks each price message against the immutable messageIdSigner, set only in the constructor.
- [SignatureChecker.verify](https://etherscan.io/address/0x84a30ee3a5801479f58a61106a811eb85b1153d9#code) asks a signer with code isValidSignature with abi.encodePacked(r, s, v): 65 bytes.

# Sentences of What happens

- what-1: This oracle takes NFT floor prices over Chainlink CCIP only with a signature from one key fixed at deploy.  (checks: gate, verify, fixed, set)
- what-2: It is dormant: no message since 2025-09-07, so price reads revert as expired; it restarts if the sender sends again.  (checks: lastid, msg-before, msg-at, bayc-ts, bayc-expired, mayc-expired)
- what-3: A signer with real code is asked via ERC-1271 with only a 65-byte signature.  (checks: erc1271, vrs, stub, stub-longer)

# Other parts and their checks

- evidence-1: checks verify, gate, fixed, set
- evidence-2: checks erc1271, stub
- justification: checks fixed, set, gate, erc1271, stub
- action: checks fixed, set, emergency, admin-role, admin-safe
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "paraspace"}

# The author's checks, as run

- [ok] fixed: the signer is an immutable value
    {"source": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "file": "contracts/misc/NFTFloorOracle.sol", "line": 54, "has": "address private immutable messageIdSigner;"}
    found: contracts/misc/NFTFloorOracle.sol lines 54-54: address private immutable messageIdSigner;
- [ok] set: the signer is set in the constructor
    {"source": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "file": "contracts/misc/NFTFloorOracle.sol", "line": 86, "has": "messageIdSigner = _messageIdSigner;"}
    found: contracts/misc/NFTFloorOracle.sol lines 86-86: messageIdSigner = _messageIdSigner;
- [ok] verify: validateMessageIdSignature checks the signature against messageIdSigner
    {"source": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "file": "contracts/misc/NFTFloorOracle.sol", "lines": [109, 117], "has": "messageIdSigner,"}
    found: contracts/misc/NFTFloorOracle.sol lines 109-117: return SignatureChecker.verify( getMessageIdHash(messageId), messageIdSigner, signature.v, signature.r, signature.s, DOM
- [ok] gate: a CCIP price message is accepted only with a valid message signature
    {"source": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "file": "contracts/misc/NFTFloorOracle.sol", "lines": [137, 140], "has": "validateMessageIdSignature(message.messageId, message.signature)"}
    found: contracts/misc/NFTFloorOracle.sol lines 137-140: require( validateMessageIdSignature(message.messageId, message.signature), "invalid message id signature" );
- [ok] vrs: the message signature carries only v, r and s
    {"source": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "file": "contracts/misc/NFTFloorOracle.sol", "lines": [36, 40], "has": "struct MessageIdSignature {"}
    found: contracts/misc/NFTFloorOracle.sol lines 36-40: struct MessageIdSignature { uint8 v; bytes32 r; bytes32 s; }
- [ok] erc1271: a signer with code is asked through ERC-1271 with r, s, v packed
    {"source": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "file": "contracts/dependencies/looksrare/contracts/libraries/SignatureChecker.sol", "lines": [62, 66], "has": "isValidSignature(digest, abi.encodePacked(r, s, v))"}
    found: contracts/dependencies/looksrare/contracts/libraries/SignatureChecker.sol lines 62-66: if (Address.isContract(signer)) { // 0x1626ba7e is the interfaceId for signature contracts (see IERC1271) return IERC127
- [ok] stub: a stub at 0x9d80 accepting only 0xc4 bytes of calldata makes it true: that is the signer, and ERC-1271 gets 65 bytes
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "data": "0x808a61470000000000000000000000000000000000000000000000000000000000000336000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111", "override": {"0x9d80f33ecdab2515c3abcdd11e1dc3c7f7681ee7": {"code": "0x3660c4147f1626ba7e000000000000000000000000000000000000000000000000000000000260005260206000f3"}}, "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] stub-longer: the same stub wanting 0xc5 bytes of calldata is refused: the ERC-1271 call is not longer
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "data": "0x808a61470000000000000000000000000000000000000000000000000000000000000336000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111", "override": {"0x9d80f33ecdab2515c3abcdd11e1dc3c7f7681ee7": {"code": "0x3660c5147f1626ba7e000000000000000000000000000000000000000000000000000000000260005260206000f3"}}, "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] signer-code: the signer has no code at the block
    {"code": "0x9d80f33ecdab2515c3abcdd11e1dc3c7f7681ee7", "is": "empty"}
    found: empty, 0 bytes
- [ok] lastid: the last accepted message id
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "fn": "receivedMessageId()(uint256)", "is": 822}
    found: 822
- [ok] emergency: setEmergencyPrice sets prices for an admin role holder without a signature
    {"source": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "file": "contracts/misc/NFTFloorOracle.sol", "lines": [157, 160], "has": "onlyRole(DEFAULT_ADMIN_ROLE)"}
    found: contracts/misc/NFTFloorOracle.sol lines 157-160: function setEmergencyPrice( address[] calldata _asset, uint256[] calldata _twap ) external onlyRole(DEFAULT_ADMIN_ROLE) 
- [ok] team: the EIP-712 domain name is ParaSpace
    {"source": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "file": "contracts/misc/NFTFloorOracle.sol", "line": 91, "has": "ParaSpace"}
    found: contracts/misc/NFTFloorOracle.sol lines 91-91: //keccak256("ParaSpace"),
- [ok] admin-role: the Safe 0x1929 holds DEFAULT_ADMIN_ROLE
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x19293fbec52f94165f903708a74513dd6dfedd0a"], "is": true}
    found: True
- [ok] old-admin: the deployer 0xf2b1 no longer holds DEFAULT_ADMIN_ROLE
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xf2b18c20ed5e5a6abb15377d619c1879639339ad"], "is": false}
    found: False
- [ok] role-admin: DEFAULT_ADMIN_ROLE is administered by itself
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin-code: the admin role holder is a contract
    {"code": "0x19293fbec52f94165f903708a74513dd6dfedd0a", "is": "contract"}
    found: contract, 171 bytes
- [ok] admin-safe: the admin is a Safe needing 3 owner signatures
    {"call": "0x19293fbec52f94165f903708a74513dd6dfedd0a", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
- [ok] admin-version: the admin Safe runs version 1.3.0
    {"call": "0x19293fbec52f94165f903708a74513dd6dfedd0a", "fn": "VERSION()(string)", "is": "1.3.0"}
    found: 1.3.0
- [ok] admin-nonce: the admin Safe account's nonce at the block
    {"nonce": "0x19293fbec52f94165f903708a74513dd6dfedd0a", "is": 1}
    found: 1
- [ok] admin-used: the admin Safe has executed transactions
    {"call": "0x19293fbec52f94165f903708a74513dd6dfedd0a", "fn": "nonce()(uint256)", "is": 297}
    found: 297
- [ok] msg-before: the message id before the last delivery
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "fn": "receivedMessageId()(uint256)", "at": 23311001, "is": 821}
    found: 821
- [ok] msg-at: message 822, the last accepted, arrived in block 23,311,002 (2025-09-07)
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "fn": "receivedMessageId()(uint256)", "at": 23311002, "is": 822}
    found: 822
- [ok] bayc-ts: the BAYC price was last updated at 1757245299 (2025-09-07)
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "fn": "assetPriceMap(address)(uint128,uint128)", "args": ["0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d"], "is": [12764833333397968366, 1757245299]}
    found: 12764833333397968366, 1757245299
- [ok] bayc-expired: the BAYC price read reverts as expired
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "fn": "getPrice(address)(uint256)", "args": ["0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d"], "reverts_with": "NFTOracle: asset price expired"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: NFTOracle: asset price expired', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000)
- [ok] mayc-expired: the MAYC price read reverts as expired
    {"call": "0x84a30ee3a5801479f58a61106a811eb85b1153d9", "fn": "getPrice(address)(uint256)", "args": ["0x60e4d786628fea6478f785a6d7e704777c86a7c6"], "reverts_with": "NFTOracle: asset price expired"}
    found: reverted (eth_call: {'message': 'execution reverted: NFTOracle: asset price expired', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
