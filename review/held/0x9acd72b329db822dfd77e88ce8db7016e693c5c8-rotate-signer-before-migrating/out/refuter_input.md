# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Metaseed whitelist minting fails once its signer's account takes real code

Contract: Metaseed 0x9acd72b329db822dfd77e88ce8db7016e693c5c8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8#code)

Why this severity: Whitelist minting stops once the signer's account takes real code; the admin can replace the signer first.

What happens: Whitelist minting compares a recovered signature over the caller and amount with a stored signer. The whitelist phase is open, and the admin can replace the signer with setSigner. If the signer's account takes real code, the signature recovers no address and whitelist mints fail until replaced.

What the team can do: Call setSigner to replace the whitelist signer with a key whose account has not taken real code before the signer's account does.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8#code) recovers an ECDSA signature over the caller and allowed amount and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8#code) lets the admin replace the signer; the admin account holds no code and has sent transactions.
- The whitelist phase is open at this block and the signer account holds no code, as [the contract](https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8) shows.

# Sentences of What happens

- what-1: Whitelist minting compares a recovered signature over the caller and amount with a stored signer.  (checks: whitelist-code, payload, ecdsa, signer-mapping, signer, signer-slot)
- what-2: The whitelist phase is open, and the admin can replace the signer with setSigner.  (checks: whitelist-open, closed-false, set-signer, only-role, admin-role, admin-code, admin-nonce, set-signer-admin)
- what-3: If the signer's account takes real code, the signature recovers no address and whitelist mints fail until replaced.  (checks: whitelist-code, ecdsa, signer-code, signer-probe, signer-mismatch, set-signer, admin-role, set-signer-admin)

# Other parts and their checks

- evidence-1: checks whitelist-code, payload, ecdsa, signer
- evidence-2: checks set-signer, only-role, admin-role, admin-code, admin-nonce, set-signer-admin
- evidence-3: checks whitelist-open, closed-false, signer-code
- justification: checks whitelist-code, ecdsa, signer-code, set-signer, admin-role, set-signer-admin
- action: checks set-signer, only-role, admin-role, admin-code, admin-nonce, set-signer-admin, whitelist-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"admin": "0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e"}

# The author's checks, as run

- [ok] whitelist-code: whitelistMint requires the recovered signature to equal signer[Phases.WHITELIST], else InvalidSignature
    {"source": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "file": "contracts/Metaseed.sol", "lines": [128, 131], "has": "if ( Signature.verify(maxAmount, msg.sender, signature) != signer[Phases.WHITELIST] ) revert InvalidSignature();"}
    found: contracts/Metaseed.sol lines 128-131: if ( Signature.verify(maxAmount, msg.sender, signature) != signer[Phases.WHITELIST] ) revert InvalidSignature();
- [ok] signer-mapping: signer is a public mapping from phase to a stored address
    {"source": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "file": "contracts/Metaseed.sol", "line": 43, "has": "mapping(Phases => address) public signer;"}
    found: contracts/Metaseed.sol lines 43-43: mapping(Phases => address) public signer;
- [ok] payload: the signed hash covers the caller address and the allowed amount
    {"source": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "file": "@sigpub/signatures-verify/Signature.sol", "lines": [6, 8], "has": "bytes32 payloadHash = keccak256(abi.encode(target, amount)); bytes32 messageHash = keccak256(abi.encodePacked(\"\\x19Ethereum Signed Message:\\n32\", payloadHash));"}
    found: @sigpub/signatures-verify/Signature.sol lines 6-8: bytes32 payloadHash = keccak256(abi.encode(target, amount)); bytes32 messageHash = keccak256(abi.encodePacked("\x19Ether
- [ok] ecdsa: the signature is recovered with the ecrecover precompile
    {"source": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "file": "@sigpub/signatures-verify/Signature.sol", "line": 15, "has": "return ecrecover(messageHash, v, r, s);"}
    found: @sigpub/signatures-verify/Signature.sol lines 15-15: return ecrecover(messageHash, v, r, s);
- [ok] set-signer: setSigner replaces a stored phase signer and requires DEFAULT_ADMIN_ROLE
    {"source": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "file": "contracts/Metaseed.sol", "lines": [170, 175], "has": "function setSigner( Phases _p, address value ) external onlyRole(DEFAULT_ADMIN_ROLE) { signer[_p] = value; }"}
    found: contracts/Metaseed.sol lines 170-175: function setSigner( Phases _p, address value ) external onlyRole(DEFAULT_ADMIN_ROLE) { signer[_p] = value; }
- [ok] only-role: onlyRole checks the caller holds the role before running the function
    {"source": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "file": "@openzeppelin/contracts/access/AccessControl.sol", "lines": [69, 72], "has": "modifier onlyRole(bytes32 role) { _checkRole(role); _; }"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 69-72: modifier onlyRole(bytes32 role) { _checkRole(role); _; }
- [ok] admin-role: 0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e holds DEFAULT_ADMIN_ROLE at the block
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e"], "is": true}
    found: True
- [ok] payee: the second payee is 0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e, the creator account
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "_payees(uint256)(address)", "args": [1], "is": "0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e"}
    found: 0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e
- [ok] admin-code: the admin account holds no code at the block
    {"code": "0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-nonce: the admin account has sent transactions
    {"nonce": "0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e", "min": 1}
    found: 53
- [ok] owner: owner() is 0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb, a different account
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "owner()(address)", "is": "0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb"}
    found: 0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb
- [ok] owner-not-admin: the owner() account does not hold DEFAULT_ADMIN_ROLE
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb"], "is": false}
    found: False
- [ok] set-signer-admin: a setSigner call from the admin account succeeds
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "data": "0x2f74c45400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e", "reverts": false}
    found: 0x
- [ok] set-signer-owner: a setSigner call from the owner account reverts missing role
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "data": "0x2f74c45400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb", "reverts_with": "AccessControl: account"}
    found: reverted (eth_call: {'message': 'execution reverted: AccessControl: account 0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb is missing role 0x000000000000000000000000000000000)
- [ok] signer: the whitelist signer stored at the block is 0x2729a377700e44925873964b232f4025674b284f
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "signer(uint8)(address)", "args": [1], "is": "0x2729a377700e44925873964b232f4025674b284f"}
    found: 0x2729a377700e44925873964b232f4025674b284f
- [ok] signer-slot: the whitelist signer storage slot holds that address
    {"storage": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "slot": "0xf36d6bc9642eb6fb6ee9998b09ce990566df752ab06e11f8de7ab633bbd57b8f", "is": "0x0000000000000000000000002729a377700e44925873964b232f4025674b284f"}
    found: 0x0000000000000000000000002729a377700e44925873964b232f4025674b284f
- [ok] signer-code: the signer account holds no code at the block
    {"code": "0x2729a377700e44925873964b232f4025674b284f", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer account has sent no transactions
    {"nonce": "0x2729a377700e44925873964b232f4025674b284f", "is": 0}
    found: 0
- [ok] whitelist-open: the whitelist phase is open at the block
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "phase(uint8)(bool)", "args": [1], "is": true}
    found: True
- [ok] closed-false: the closed flag is false at the block
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "phase(uint8)(bool)", "args": [0], "is": false}
    found: False
- [ok] total-supply: 564 tokens exist at the block
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "totalSupply()(uint256)", "is": 564}
    found: 564
- [ok] signer-probe: with the signer slot set to a test key, its signature mints through whitelistMint
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "data": "0xa751a75b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419ad75a7737896129cfd7b860d7e59e8f78da164f7c29bcdbad321a538f7055eb4366c409a3b7179d41aed29e2461617f78715b75ae3cb7969b5f950201f404651b00000000000000000000000000000000000000000000000000000000000000", "from": "0x9669c6bdb5823126b5861d7cedeedf6a2661e880", "override": {"0x9acd72b329db822dfd77e88ce8db7016e693c5c8": {"stateDiff": {"0xf36d6bc9642eb6fb6ee9998b09ce990566df752ab06e11f8de7ab633bbd57b8f": "0x0000000000000000000000009669c6bdb5823126b5861d7cedeedf6a2661e880"}}}, "reverts": false}
    found: 0x
- [ok] signer-mismatch: with the stored signer, the same signature reverts InvalidSignature
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "data": "0xa751a75b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419ad75a7737896129cfd7b860d7e59e8f78da164f7c29bcdbad321a538f7055eb4366c409a3b7179d41aed29e2461617f78715b75ae3cb7969b5f950201f404651b00000000000000000000000000000000000000000000000000000000000000", "from": "0x9669c6bdb5823126b5861d7cedeedf6a2661e880", "reverts_with": "0x8baa579f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x8baa579f'})
- [ok] no-1271: the ERC-1271 selector is absent from the runtime code
    {"bytecode": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "has": "1626ba7e", "absent": true}
    found: absent in 17,275 bytes
- [ok] no-1271-legacy: the legacy ERC-1271 selector is absent from the runtime code
    {"bytecode": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "has": "20c13b0b", "absent": true}
    found: absent in 17,275 bytes
- [ok] code-here: this address runs the deployed contract code itself
    {"code": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "is": "contract", "bytes": 17275}
    found: contract, 17,275 bytes
- [ok] public-phase: the public phase is open at the block
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "phase(uint8)(bool)", "args": [2], "is": true}
    found: True
- [ok] public-price: public minting costs 0.07 ETH per token
    {"call": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "fn": "price(uint8)(uint256)", "args": [2], "is": 70000000000000000}
    found: 70000000000000000
- [ok] public-mint: mint is a payable public sale that charges price[Phases.PUBLIC] per token
    {"source": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "file": "contracts/Metaseed.sol", "lines": [106, 115], "has": "function mint( uint amount ) external payable canMint(amount, price[Phases.PUBLIC]) nonReentrant { require( phase[Phases.PUBLIC] && !phase[Phases.CLOSED], 'Public mint is not open' ); _safeMint(msg.sender, amount); }"}
    found: contracts/Metaseed.sol lines 106-115: function mint( uint amount ) external payable canMint(amount, price[Phases.PUBLIC]) nonReentrant { require( phase[Phases
- [ok] canmint: canMint requires msg.value equal to price times amount
    {"source": "0x9acd72b329db822dfd77e88ce8db7016e693c5c8", "file": "contracts/Metaseed.sol", "lines": [55, 62], "has": "modifier canMint(uint amount, uint256 p) { uint256 supply = totalSupply(); if (amount > maxPerTx) revert InvalidAmount(maxPerTx); if (msg.value != p * amount) revert InvalidOffer(p * amount, msg.value); if (supply + amount > MAX_SUPPLY) revert ExceededMaxSupply(); if (msg.sender != tx.origin) revert InvalidSource(); _; }"}
    found: contracts/Metaseed.sol lines 55-62: modifier canMint(uint amount, uint256 p) { uint256 supply = totalSupply(); if (amount > maxPerTx) revert InvalidAmount(m
