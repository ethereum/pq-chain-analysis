# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SushiFarmToken uninitialized; rotate admin keys before accounts take real code

Contract: SushiFarmToken 0x9914ef2bf261301aaef4dd807c21174c60118abc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#code)

Why this severity: Uninitialized; once set up, an admin account with real code is refused until the owner replaces it.

What happens: SushiFarmToken's buy takes ECDSA-signed quotes from any key in its admins set. It is uninitialized: owner and admins are unset, supply is zero, and anyone can initialize it. An admin with real code stops recovering, so its quotes fail until the owner replaces it; an EIP-7702 delegation still works.

What the team can do: Call initialize, then replace any admin key with setAdminPermission before that key's account takes real code.

Evidence:
- [buy](https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#code) recovers the signer with ECDSA and requires admins[recovered] to be true.
- [setAdminPermission](https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#code) is onlyOwner and sets or clears any admin key.
- At the block [the contract](https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#readContract) has no owner, zero supply and an unset initializer; initialize succeeds from any caller.

# Sentences of What happens

- what-1: SushiFarmToken's buy takes ECDSA-signed quotes from any key in its admins set.  (checks: buy-decl, buy-ecdsa, admin-gate, admins-decl)
- what-2: It is uninitialized: owner and admins are unset, supply is zero, and anyone can initialize it.  (checks: init-slot, init-decl, init-guard, init-fn, init-admin, owner-zero, owner-init, only-owner, admins-decl, set-admin, set-admin-arr, admin-known, total-supply, init-open, name-empty)
- what-3: An admin with real code stops recovering, so its quotes fail until the owner replaces it; an EIP-7702 delegation still works.  (checks: buy-ecdsa, admin-gate, set-admin, set-admin-arr, only-owner, owner-init, init-open, spec)

# Other parts and their checks

- evidence-1: checks buy-ecdsa, admin-gate
- evidence-2: checks set-admin, set-admin-arr, only-owner, admins-decl
- evidence-3: checks owner-zero, total-supply, init-slot, init-open, init-guard
- justification: checks buy-ecdsa, admin-gate, set-admin, only-owner, init-slot, init-open, owner-zero, spec
- action: checks init-open, init-fn, set-admin, only-owner, spec
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"upgradeable": "no"}

# The author's checks, as run

- [ok] code: the address holds 12,827 bytes of contract code
    {"code": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "is": "contract", "bytes": 12827}
    found: contract, 12,827 bytes
- [ok] not-proxy: the EIP-1967 implementation slot is zero: this address is not a proxy
    {"storage": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the runtime code has no upgradeTo selector
    {"selector": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] init-slot: the initializer flag in slot 0 is zero: the contract was never initialized
    {"storage": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-decl: Initializable keeps its initialized flag in storage
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "line": 21, "has": "bool private initialized;"}
    found: SushiFarmToken.sol lines 21-21: bool private initialized;
- [ok] init-guard: the initializer modifier runs once and sets the flag
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "lines": [31, 32], "has": "require(initializing || isConstructor() || !initialized, \"Contract instance has already been initialized\");"}
    found: SushiFarmToken.sol lines 31-32: modifier initializer() { require(initializing || isConstructor() || !initialized, "Contract instance has already been in
- [ok] init-fn: the token is set up through a public initializer
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "line": 942, "has": "function initialize(address payable newOwner) public initializer {"}
    found: SushiFarmToken.sol lines 942-942: function initialize(address payable newOwner) public initializer {
- [ok] init-admin: the initializer sets one hard-coded admin
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "line": 947, "has": "admins[0x4d3ff3D6C79a3ad20314B0cf86A32D15277AAb85] = true;"}
    found: SushiFarmToken.sol lines 947-947: admins[0x4d3ff3D6C79a3ad20314B0cf86A32D15277AAb85] = true;
- [ok] init-open: initialize(address) succeeds from an arbitrary caller at the block: the initializer is open
    {"call": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "fn": "initialize(address)()", "args": ["0x0000000000000000000000000000000000000009"], "from": "0x0000000000000000000000000000000000000009", "is": []}
    found: 
- [ok] owner-zero: owner() is the zero address: no owner is set
    {"call": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner-init: the initializer sets the owner
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "lines": [572, 574], "has": "function initialize(address payable newOwner) public initializer { owner = newOwner; }"}
    found: SushiFarmToken.sol lines 572-574: function initialize(address payable newOwner) public initializer { owner = newOwner; }
- [ok] only-owner: onlyOwner requires the caller to be the stored owner
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "lines": [561, 564], "has": "modifier onlyOwner { require(msg.sender == owner, \"Permission denied\"); _; }"}
    found: SushiFarmToken.sol lines 561-564: modifier onlyOwner { require(msg.sender == owner, "Permission denied"); _; }
- [ok] total-supply: total supply is zero at the block
    {"call": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] name-empty: name() is empty: the token was never initialized
    {"call": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "fn": "name()(string)", "is": ""}
    found: 
- [ok] admin-known: the admin the initializer would set is not an admin at the block
    {"call": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "fn": "admins(address)(bool)", "args": ["0x4d3ff3D6C79a3ad20314B0cf86A32D15277AAb85"], "is": false}
    found: False
- [ok] admins-decl: admins is a stored mapping of trusted signers
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "line": 589, "has": "mapping(address => bool) public admins;"}
    found: SushiFarmToken.sol lines 589-589: mapping(address => bool) public admins;
- [ok] set-admin: setAdminPermission replaces an admin key and is restricted to the owner
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "lines": [606, 608], "has": "function setAdminPermission(address _admin, bool _status) public onlyOwner { admins[_admin] = _status; }"}
    found: SushiFarmToken.sol lines 606-608: function setAdminPermission(address _admin, bool _status) public onlyOwner { admins[_admin] = _status; }
- [ok] set-admin-arr: the batch overload also replaces admin keys and is restricted to the owner
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "lines": [610, 614], "has": "function setAdminPermission(address[] memory _admins, bool _status) public onlyOwner { for (uint i = 0; i < _admins.length; i++) { admins[_admins[i]] = _status; } }"}
    found: SushiFarmToken.sol lines 610-614: function setAdminPermission(address[] memory _admins, bool _status) public onlyOwner { for (uint i = 0; i < _admins.leng
- [ok] buy-decl: buy is the public purchase function
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "line": 953, "has": "function buy(uint price, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public {"}
    found: SushiFarmToken.sol lines 953-953: function buy(uint price, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public {
- [ok] buy-ecdsa: buy recovers the quote signer with ecrecover
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "line": 959, "has": "address src = ecrecover(keccak256(abi.encodePacked(\"\\x19Ethereum Signed Message:\\n32\", hash)), v, r, s);"}
    found: SushiFarmToken.sol lines 959-959: address src = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), v, r, s);
- [ok] admin-gate: buy accepts the signature only when the recovered address is in admins
    {"source": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "file": "SushiFarmToken.sol", "line": 960, "has": "require(admins[src] == true, \"Access denied\");"}
    found: SushiFarmToken.sol lines 960-960: require(admins[src] == true, "Access denied");
- [ok] buy-reverts: a buy with an unknown signature reverts Access denied at the block
    {"call": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "fn": "buy(uint256,uint256,uint256,uint8,bytes32,bytes32)()", "args": [1, 1, 9999999999, 27, "0x1111111111111111111111111111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222222222222222222222222222"], "from": "0x0000000000000000000000000000000000000009", "reverts_with": "Access denied"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Access denied', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "has": "1626ba7e", "absent": true}
    found: absent in 12,827 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy ERC-1271 selector
    {"bytecode": "0x9914ef2bf261301aaef4dd807c21174c60118abc", "has": "20c13b0b", "absent": true}
    found: absent in 12,827 bytes
- [ok] eth-zero: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9914ef2bf261301aaef4dd807c21174c60118abc"], "is": 0}
    found: 0
- [ok] sushi-zero: the address holds no SUSHI at the block
    {"call": "0x6b3595068778dd592e39a122f4f5a5cf09c90fe2", "fn": "balanceOf(address)(uint256)", "args": ["0x9914ef2bf261301aaef4dd807c21174c60118abc"], "is": 0}
    found: 0
- [ok] usdt-zero: the address holds no USDT at the block
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x9914ef2bf261301aaef4dd807c21174c60118abc"], "is": 0}
    found: 0
- [skip] spec: the pinned EIP text returns empty output for an account with real code, except an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
