# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Art sale extension must rotate its reveal key before it takes real code

Contract: ARTBYJARTHURDRAWINGS_EXTENSION 0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e#code)

Why this severity: Nothing breaks unless the reveal key's account takes real code, and the owner can replace that key.

What happens: This extension reveals tokens for minting only with a signature from its stored randomizer key. Idle since its last reveal window closed in February 2023; the owner could restart it. If that key's account takes real code, reveals fail until the key is replaced; an EIP-7702 delegation works.

What the team can do: Replace the randomizer key with configure_contract before that key's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [rollDice](https://etherscan.io/address/0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e#code) recovers the signature with ECDSA and reverts unless it matches the stored randomizer address.
- [configure_contract](https://etherscan.io/address/0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e#code) replaces that key for the owner or an admin; giveaway lets them mint without a signature.
- The [collection](https://etherscan.io/address/0xcf9cdd5c669b10afe459cab3d75eb9ebe5d227bb#code) lists this extension; it holds no ETH and a mint costs 0.1 ETH.

# Sentences of What happens

- what-1: This extension reveals tokens for minting only with a signature from its stored randomizer key.  (checks: ecdsa, signer-slot, wired, positive, mismatch, mint-src)
- what-2: Idle since its last reveal window closed in February 2023; the owner could restart it.  (checks: last-reveal, next-unrevealed, now, owner, owner-nonce, rotate-ok)
- what-3: If that key's account takes real code, reveals fail until the key is replaced; an EIP-7702 delegation works.  (checks: ecdsa, signer-eoa, rotate-src, rotate-ok, rotate-guard)

# Other parts and their checks

- evidence-1: checks ecdsa, signer-slot, mismatch
- evidence-2: checks rotate-src, admin-src, rotate-ok, rotate-guard, giveaway-src
- evidence-3: checks wired, eth, price
- justification: checks ecdsa, rotate-src, rotate-ok, owner
- action: checks rotate-src, rotate-ok, rotate-guard
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] ecdsa: _rollDice recovers the signature with ECDSA and reverts unless it equals the stored randomizer address
    {"source": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "file": "contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol", "lines": [119, 133], "has": ") != _randomizer_address"}
    found: contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol lines 119-133: if ( ECDSA.recover( ECDSA.toEthSignedMessageHash( keccak256( abi.encodePacked( token_ids_to_reveal, currentRevealedIndex
- [ok] mint-src: mint requires the token to have been revealed
    {"source": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "file": "contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol", "lines": [166, 177], "has": "revert NotRevealed();"}
    found: contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol lines 166-177: function mint(uint256 tokenId) external payable { if (msg.value != nftPriceWei) { revert InvalidEth(); } if (tokens[toke
- [ok] rotate-src: configure_contract, guarded by adminRequired, rewrites the randomizer address
    {"source": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "file": "contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol", "lines": [71, 92], "has": "_randomizer_address = randomizer_address;"}
    found: contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol lines 71-92: function configure_contract( address creator, address owner, address artist, uint256 artist_percentage, address randomiz
- [ok] admin-src: adminRequired admits the owner or an approved admin
    {"source": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "file": "@manifoldxyz/libraries-solidity/contracts/access/AdminControl.sol", "line": 30, "has": "require(owner() == msg.sender || _admins.contains(msg.sender)"}
    found: @manifoldxyz/libraries-solidity/contracts/access/AdminControl.sol lines 30-30: require(owner() == msg.sender || _admins.contains(msg.sender), "AdminControl: Must be owner or admin");
- [ok] giveaway-src: giveaway lets the owner or an admin mint a token without a signature
    {"source": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "file": "contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol", "lines": [159, 164], "has": "_mintToken(receiver, tokenId);"}
    found: contracts/ARTBYJARTHURDRAWINGS_EXTENSION.sol lines 159-164: function giveaway( address receiver, uint256 tokenId ) external adminRequired { _mintToken(receiver, tokenId); }
- [ok] signer-slot: the stored randomizer address at the block
    {"storage": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "slot": "0x6", "is": "0x0000000000000000000000002d07c0820f8702f49b59ffc559af97fd9c616058"}
    found: 0x0000000000000000000000002d07c0820f8702f49b59ffc559af97fd9c616058
- [ok] signer-eoa: the randomizer account holds no code at the block
    {"code": "0x2d07c0820f8702f49b59ffc559af97fd9c616058", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the randomizer key signs off chain and has sent no transaction
    {"nonce": "0x2d07c0820f8702f49b59ffc559af97fd9c616058", "is": 0}
    found: 0
- [ok] owner: the owner at the block
    {"call": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "fn": "owner()(address)", "is": "0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5"}
    found: 0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5
- [ok] owner-nonce: the owner is a key that has sent transactions
    {"nonce": "0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5", "min": 1}
    found: 32
- [ok] admins: one approved admin besides the owner
    {"call": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "fn": "getAdmins()(address[])", "is": ["0xb8045a2563348a78e74beb66ca2c88a06b821ea2"]}
    found: ('0xb8045a2563348a78e74beb66ca2c88a06b821ea2',)
- [ok] rotate-ok: the owner's configure_contract call, rewriting the same settings, passes at the block with no return data
    {"call": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "from": "0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5", "reverts": false, "data": "0x246c7072000000000000000000000000cf9cdd5c669b10afe459cab3d75eb9ebe5d227bb00000000000000000000000033c9903c72752a85e2ff4b4fffaee33d4be6a3b5000000000000000000000000b8045a2563348a78e74beb66ca2c88a06b821ea200000000000000000000000000000000000000000000000000000000000000320000000000000000000000002d07c0820f8702f49b59ffc559af97fd9c616058"}
    found: 0x
- [ok] rotate-guard: other callers cannot replace the key
    {"call": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "fn": "configure_contract(address,address,address,uint256,address)()", "args": ["0xcf9cdd5c669b10afe459cab3d75eb9ebe5d227bb", "0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5", "0xb8045a2563348a78e74beb66ca2c88a06b821ea2", 50, "0x2d07c0820f8702f49b59ffc559af97fd9c616058"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "AdminControl: Must be owner or admin"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: AdminControl: Must be owner or admin', 'data': '0x08c379a0000000000000000000000000000000000000000000000000)
- [ok] mismatch: rollDiceAdmin from the owner with another key's signature reverts InvalidSignature
    {"call": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "data": "0x575616f7000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002700000000000000000000000000000000000000000000000000000000000000413554c8f98f2419e398cbfa1236647c0d8f5f9dbfa72a723ac44100cd3ebf60ce5b678a0f40e55ea9fabd619f8a3086cc8ba7e147b23afbc0052a4b32cf8ac4591b00000000000000000000000000000000000000000000000000000000000000", "from": "0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5", "reverts_with": "0x8baa579f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x8baa579f'})
- [ok] positive: with the randomizer slot pointed at a test key, that key's signature reveals a token
    {"call": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "data": "0x575616f7000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000270000000000000000000000000000000000000000000000000000000000000041430da25c4f3cb1863cbfac715d85a71bcabac95a396e28a92d48f185d978d85577b2a80ab26ca100df8b99c25f6c3484ece25227847cddc949ac9a62021378621b00000000000000000000000000000000000000000000000000000000000000", "from": "0x33c9903c72752a85e2ff4b4fffaee33d4be6a3b5", "override": {"0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000006": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"}}}, "reverts": false}
    found: 0x
- [ok] erc1271: the code has no ERC-1271 isValidSignature selector to ask a signer with code
    {"bytecode": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "has": "0x1626ba7e", "absent": true}
    found: absent in 17,102 bytes
- [ok] wired: the ArtbyJArthurDrawings collection registers this extension
    {"call": "0xcf9cdd5c669b10afe459cab3d75eb9ebe5d227bb", "fn": "getExtensions()(address[])", "is": ["0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e"]}
    found: ('0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e',)
- [ok] collection-name: the collection's on-chain name
    {"call": "0xcf9cdd5c669b10afe459cab3d75eb9ebe5d227bb", "fn": "name()(string)", "is": "ArtbyJArthurDrawings"}
    found: ArtbyJArthurDrawings
- [ok] eth: the extension holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e"], "is": 0}
    found: 0
- [ok] price: a mint costs 0.1 ETH
    {"call": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "fn": "nftPriceWei()(uint256)", "is": "100000000000000000"}
    found: 100000000000000000
- [ok] index: the stored reveal index is 39
    {"call": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "fn": "currentRevealedIndex()(uint256)", "is": 39}
    found: 39
- [ok] last-reveal: token 38's reveal deadline is 2023-02-28
    {"storage": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "slot": "0x80", "is": "0x0000000000000000000000000000000000000000000000000000000063fe5faf"}
    found: 0x0000000000000000000000000000000000000000000000000000000063fe5faf
- [ok] next-unrevealed: token 39 was never revealed
    {"storage": "0xeb3a865bbec3990ed4d0a40efe55f8abd34fd88e", "slot": "0x83", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] now: the block is in 2026, years after the last reveal window
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getCurrentBlockTimestamp()(uint256)", "is": 1794969479}
    found: 1794969479
