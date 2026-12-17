# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Lista holders lose permit when their account takes real code

Contract: ListaOFTv2 0xaabdb19633ee1af7200d8a1fcc20c803130f23ba · project lista-dao
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9a44a846dfe98b78ac1fd4060acea09079df743d#code)

Why this severity: A holder whose account takes real code loses the gasless permit path; a direct approve still works, so nothing locks.

What happens: This bridged LISTA token lets holders grant spending rights with a signature (permit) or by calling approve directly. permit recovers the signer and requires it to equal the holder. A holder whose account takes real code loses permit (an EIP-7702 delegation still works); approve keeps working.

What the team can do: Grant spender allowances by calling approve directly once your account takes real code; permit no longer accepts your key.

Evidence:
- permit() recovers the signer with ecrecover and requires it to equal the holder ([verified source](https://etherscan.io/address/0x9a44a846dfe98b78ac1fd4060acea09079df743d#code)).
- approve() grants the same allowance by a direct call, with no signature ([verified source](https://etherscan.io/address/0x9a44a846dfe98b78ac1fd4060acea09079df743d#code)).

# Sentences of What happens

- what-1: This bridged LISTA token lets holders grant spending rights with a signature (permit) or by calling approve directly.  (checks: permit-path, approve)
- what-2: permit recovers the signer and requires it to equal the holder.  (checks: permit-path, permit-holder)
- what-3: A holder whose account takes real code loses permit (an EIP-7702 delegation still works); approve keeps working.  (checks: ecrecover-precompile, permit-holder, approve)

# Other parts and their checks

- evidence-1: checks permit-path, permit-holder
- evidence-2: checks approve
- justification: checks permit-path, permit-holder, approve
- action: checks approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "lista-dao"}

# The author's checks, as run

- [ok] permit-path: permit() recovers a signer from the signature (the function starts at line 56, the recovery at line 71)
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "lines": [56, 72], "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 56-72: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public
- [ok] permit-holder: the recovered signer must equal the holder named in the call, or permit reverts
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 72, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 72-72: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] ecrecover-precompile: the recovery is the ecrecover precompile, which EIP-8151 makes return nothing when the recovered account has real code
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "line": 139, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 139-139: address signer = ecrecover(hash, v, r, s);
- [ok] approve: approve() grants the same allowance from the caller directly, with no signature
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol", "lines": [141, 145], "has": "address owner = _msgSender();"}
    found: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 141-145: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] no1271: the runtime code never handles the ERC-1271 contract-signature selector
    {"bytecode": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "has": "1626ba7e", "absent": true}
    found: absent in 23,709 bytes
- [ok] pause-gate: pause() needs the PAUSER role and unpause() the MANAGER role
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "contracts/oft/v2/ListaOFTv2.sol", "lines": [115, 123], "has": "function pause() external onlyRole(PAUSER)"}
    found: contracts/oft/v2/ListaOFTv2.sol lines 115-123: /// @notice Pause the bridge. Callable by PAUSER. function pause() external onlyRole(PAUSER) { _pause(); } /// @notice U
- [ok] pause-reach: the pause guard sits on the bridge's burn and mint (lines 138 and 153), not on permit or approve
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "contracts/oft/v2/ListaOFTv2.sol", "lines": [136, 154], "has": "whenNotPaused"}
    found: contracts/oft/v2/ListaOFTv2.sol lines 136-154: uint256 _minAmountLD, uint32 _dstEid ) internal virtual override whenNotPaused returns (uint256 amountSentLD, uint256 am
- [ok] domain-init: the domain's name and version are written only by the initializer
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol", "lines": [63, 65], "has": "_version = version;"}
    found: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol lines 63-65: function __EIP712_init_unchained(string memory name, string memory version) internal onlyInitializing { _name = name; _v
- [ok] domain-build: the domain separator is built from the name, version, chain id and this address
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol", "line": 80, "has": "block.chainid, address(this)"}
    found: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol lines 80-80: return keccak256(abi.encode(_TYPE_HASH, _EIP712NameHash(), _EIP712VersionHash(), block.chainid, address(this)));
- [ok] domain-version: the permit domain's version is "1" and its name is the token name passed to the initializer
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 48, "has": "__EIP712_init_unchained(name, \"1\");"}
    found: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 48-48: __EIP712_init_unchained(name, "1");
- [ok] upgrade: only the DEFAULT_ADMIN_ROLE can upgrade the implementation, the one way to change the permit path or its domain
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "contracts/oft/v2/ListaOFTv2.sol", "line": 199, "has": "function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}"}
    found: contracts/oft/v2/ListaOFTv2.sol lines 199-199: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
- [ok] token-name: the token's name at the block is "Lista DAO" (also the permit domain's name)
    {"call": "0xaabdb19633ee1af7200d8a1fcc20c803130f23ba", "fn": "name()(string)", "is": "Lista DAO"}
    found: Lista DAO
- [ok] decimals: the token has 18 decimals, so the 5e17 raw supply is 0.5 LISTA
    {"call": "0xaabdb19633ee1af7200d8a1fcc20c803130f23ba", "fn": "decimals()(uint8)", "is": 18}
    found: 18
- [ok] supply: the token is live at the block with a 5e17 raw supply
    {"call": "0xaabdb19633ee1af7200d8a1fcc20c803130f23ba", "fn": "totalSupply()(uint256)", "is": 500000000000000000}
    found: 500000000000000000
- [ok] not-paused: the bridge is not paused at the block
    {"call": "0xaabdb19633ee1af7200d8a1fcc20c803130f23ba", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] team-src: the verified source names the token Lista (LISTA), bridged from BNB Chain, whose issuer the token names on chain
    {"source": "0x9a44a846dfe98b78ac1fd4060acea09079df743d", "file": "contracts/oft/v2/ListaOFTv2.sol", "line": 15, "has": "Lista (LISTA)"}
    found: contracts/oft/v2/ListaOFTv2.sol lines 15-15: * @notice Upgradeable LayerZero V2 OFT representing Lista (LISTA) on remote
