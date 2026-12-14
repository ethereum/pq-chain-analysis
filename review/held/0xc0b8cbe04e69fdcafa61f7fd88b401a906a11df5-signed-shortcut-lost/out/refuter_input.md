# The author proposes: not-affected

SameMoonToken at this address is the implementation its clones delegate to, and it is not set up here: its initializers are disabled at deployment, so it can never be initialized at this address. No token exists here (totalSupply is 0), no name and no owner are set, and it holds no ETH. The permit path in its code approves an allowance over that nonexistent token. Two clones run this code with their own state, 0xc192c600a1ff6ddc0d3040ae803a21d938719af3 (TEST) and 0xc32d1bf12430fa44e6efb9c80b6994039829c865 (Same Moon E2E 3), each with a supply; they are the accounts in use. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] code: the address holds 16,824 bytes of the SameMoonToken code
    {"code": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "is": "contract", "bytes": 16824}
    found: contract, 16,824 bytes
- [ok] locked: OpenZeppelin Initializable holds its highest version in its namespaced slot: the initializers are disabled at this address
    {"storage": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-src: the constructor disables the implementation's initializers
    {"source": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "file": "src/SameMoonToken.sol", "line": 20, "has": "_disableInitializers();"}
    found: src/SameMoonToken.sol lines 20-20: _disableInitializers();
- [ok] init-src: the only way to set this code up is the guarded initializer
    {"source": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "file": "src/SameMoonToken.sol", "lines": [29, 31], "has": "function initialize(string calldata name_, string calldata symbol_, address owner_, address mintTo, uint256 supply) external initializer"}
    found: src/SameMoonToken.sol lines 29-31: function initialize(string calldata name_, string calldata symbol_, address owner_, address mintTo, uint256 supply) exte
- [ok] init-reverts: calling initialize at this address reverts with InvalidInitialization, so it can never be set up here
    {"call": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "fn": "initialize(string,string,address,address,uint256)", "args": ["X", "X", "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001", 1], "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0xf92ee8a9', 'code': 3})
- [ok] no-supply: no token exists at this address
    {"call": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-name: no name is set at this address
    {"call": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "fn": "name()(string)", "is": ""}
    found: 
- [ok] no-owner: no owner is set at this address
    {"call": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5"], "is": 0}
    found: 0
- [ok] permit-src: permit recovers the holder's address with ECDSA and approves the allowance
    {"source": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "file": "../node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 64, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: ../node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 64-64: address signer = ECDSA.recover(hash, v, r, s);
- [ok] no-1271-final: the code has no final ERC-1271 selector
    {"selector": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code has no legacy ERC-1271 selector
    {"selector": "0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] clone-test: the clone at 0xc192c600 delegates to this address
    {"bytecode": "0xc192c600a1ff6ddc0d3040ae803a21d938719af3", "has": "c0b8cbe04e69fdcafa61f7fd88b401a906a11df5"}
    found: present in 45 bytes
- [ok] clone-test-supply: the clone runs this code with its own state and has a supply
    {"call": "0xc192c600a1ff6ddc0d3040ae803a21d938719af3", "fn": "totalSupply()(uint256)", "is": 1000000000000000000000000000}
    found: 1000000000000000000000000000
- [ok] clone-e2e: the clone at 0xc32d1bf1 delegates to this address
    {"bytecode": "0xc32d1bf12430fa44e6efb9c80b6994039829c865", "has": "c0b8cbe04e69fdcafa61f7fd88b401a906a11df5"}
    found: present in 45 bytes
- [ok] clone-e2e-supply: the clone runs this code with its own state and has a supply
    {"call": "0xc32d1bf12430fa44e6efb9c80b6994039829c865", "fn": "totalSupply()(uint256)", "is": 999976760961964000000000000}
    found: 999976760961964000000000000
