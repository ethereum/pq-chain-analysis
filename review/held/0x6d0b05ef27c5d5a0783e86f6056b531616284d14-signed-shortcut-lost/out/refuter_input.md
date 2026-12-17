# The author proposes: not-affected

This address is not used on its own: it is the implementation contract the Radcoin V2 proxy 0xddc6625f used at its deployment in block 16,557,343, and at block 26,438,999 the proxy's implementation slot points to 0xe18b697bc22f977d57170cb6c2de0d1855489944 instead. This address has no token supply at the block (totalSupply is 0), so no holder has a permit to lose here.

# The author's checks, as run

- [ok] proxy-now: at the block the proxy's implementation slot holds 0xe18b697b..., not this address
    {"storage": "0xddc6625feca10438857dd8660c021cd1088806fb", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0xe18b697bc22f977d57170cb6c2de0d1855489944"}
    found: 0x000000000000000000000000e18b697bc22f977d57170cb6c2de0d1855489944
- [ok] proxy-deploy: at block 16,557,343 the proxy's implementation slot held this address
    {"storage": "0xddc6625feca10438857dd8660c021cd1088806fb", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 16557343, "is": "0x6d0b05ef27c5d5a0783e86f6056b531616284d14"}
    found: 0x0000000000000000000000006d0b05ef27c5d5a0783e86f6056b531616284d14
- [ok] proxy-name: the proxy 0xddc6625f is the Radcoin V2 token
    {"call": "0xddc6625feca10438857dd8660c021cd1088806fb", "fn": "name()(string)", "is": "Radcoin V2"}
    found: Radcoin V2
- [ok] supply: this address has no token supply at the block
    {"call": "0x6d0b05ef27c5d5a0783e86f6056b531616284d14", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] init-reverts: calling initialize on this address reverts, so no one can set it up today
    {"call": "0x6d0b05ef27c5d5a0783e86f6056b531616284d14", "data": "0x485cc95500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] init-outer: initialize is guarded by the initializer modifier
    {"source": "0x6d0b05ef27c5d5a0783e86f6056b531616284d14", "file": "contracts/RadcoinV2.sol", "line": 181, "has": "function initialize(address _operator, address _beneficiary) public initializer {"}
    found: contracts/RadcoinV2.sol lines 181-181: function initialize(address _operator, address _beneficiary) public initializer {
- [ok] init-inner: the ERC20 init helper it calls is guarded by initializer too
    {"source": "0x6d0b05ef27c5d5a0783e86f6056b531616284d14", "file": "contracts/utils/ERC20Upgradeable.sol", "lines": [53, 57], "has": ") internal initializer {"}
    found: contracts/utils/ERC20Upgradeable.sol lines 53-57: function __ERC20Upgradeable_init( string memory _name, string memory _symbol, uint8 _decimals ) internal initializer {
- [ok] init-guard: the guard allows a nested initializer call only when the calling address has no code
    {"source": "0x6d0b05ef27c5d5a0783e86f6056b531616284d14", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 86, "has": "(isTopLevelCall && _initialized < 1) || (!AddressUpgradeable.isContract(address(this)) && _initialized == 1),"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 86-86: (isTopLevelCall && _initialized < 1) || (!AddressUpgradeable.isContract(address(this)) && _initialized == 1),
