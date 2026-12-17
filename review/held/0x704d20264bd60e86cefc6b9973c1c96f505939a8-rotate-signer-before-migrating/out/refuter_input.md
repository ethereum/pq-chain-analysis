# The author proposes: not-affected

0x704d20264bd60e86cefc6b9973c1c96f505939a8 is the implementation contract, not used on its own; its proxy runs it: 0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6 (initialized, 18 tokens minted) and its proxy runs it: 0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0 (initialized, no tokens minted). Its initializers are locked, no token exists at this address, and both proxies name it as their implementation at the block.

# The author's checks, as run

- [ok] impl-code: this address holds 12,437 bytes of contract code
    {"code": "0x704d20264bd60e86cefc6b9973c1c96f505939a8", "is": "contract", "bytes": 12437}
    found: contract, 12,437 bytes
- [ok] impl-locked: the implementation's initializers are locked
    {"storage": "0x704d20264bd60e86cefc6b9973c1c96f505939a8", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that storage slot
    {"source": "0x704d20264bd60e86cefc6b9973c1c96f505939a8", "file": "@openzeppelin/contracts/proxy/utils/Initializable.sol", "line": 77, "has": "INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: @openzeppelin/contracts/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] constructor-lock: the constructor locks the implementation's initializers
    {"source": "0x704d20264bd60e86cefc6b9973c1c96f505939a8", "file": "src/WegenMigrationNFT.sol", "line": 76, "has": "_disableInitializers();"}
    found: src/WegenMigrationNFT.sol lines 76-76: _disableInitializers();
- [ok] initializer: the contract is set up through an initializer
    {"source": "0x704d20264bd60e86cefc6b9973c1c96f505939a8", "file": "src/WegenMigrationNFT.sol", "line": 79, "has": "function initialize("}
    found: src/WegenMigrationNFT.sol lines 79-79: function initialize(
- [ok] impl-not-proxy: this address is not itself a proxy
    {"storage": "0x704d20264bd60e86cefc6b9973c1c96f505939a8", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-supply: no token exists at this address
    {"call": "0x704d20264bd60e86cefc6b9973c1c96f505939a8", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-cap: the supply cap at this address is 0
    {"call": "0x704d20264bd60e86cefc6b9973c1c96f505939a8", "fn": "maxSupply()(uint256)", "is": 0}
    found: 0
- [ok] proxy-a-impl: the proxy 0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6 runs this implementation
    {"storage": "0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000704d20264bd60e86cefc6b9973c1c96f505939a8"}
    found: 0x000000000000000000000000704d20264bd60e86cefc6b9973c1c96f505939a8
- [ok] proxy-b-impl: the proxy 0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0 runs this implementation
    {"storage": "0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000704d20264bd60e86cefc6b9973c1c96f505939a8"}
    found: 0x000000000000000000000000704d20264bd60e86cefc6b9973c1c96f505939a8
- [ok] proxy-a-owner: the proxy's owner is 0x9a1624365327bc41bE80ffAc25eE272637Ca7362
    {"call": "0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6", "fn": "owner()(address)", "is": "0x9a1624365327bc41bE80ffAc25eE272637Ca7362"}
    found: 0x9a1624365327bc41be80ffac25ee272637ca7362
- [ok] proxy-a-signer: the proxy's migration signer is 0x43C2E385792D8c1C30E201132A9a910ABae59521
    {"call": "0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6", "fn": "migrationSigner()(address)", "is": "0x43C2E385792D8c1C30E201132A9a910ABae59521"}
    found: 0x43c2e385792d8c1c30e201132a9a910abae59521
- [ok] proxy-a-name: the proxy's token name is Wegen Migration Demo
    {"call": "0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6", "fn": "name()(string)", "is": "Wegen Migration Demo"}
    found: Wegen Migration Demo
- [ok] proxy-a-supply: the proxy's totalSupply() returns 18
    {"call": "0xab60e98cb7e75f37cb09fe7ee07cde909a5f0fe6", "fn": "totalSupply()(uint256)", "is": 18}
    found: 18
- [ok] proxy-b-owner: the proxy's owner is 0x9a1624365327bc41bE80ffAc25eE272637Ca7362
    {"call": "0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0", "fn": "owner()(address)", "is": "0x9a1624365327bc41bE80ffAc25eE272637Ca7362"}
    found: 0x9a1624365327bc41be80ffac25ee272637ca7362
- [ok] proxy-b-signer: the proxy's migration signer is 0x43C2E385792D8c1C30E201132A9a910ABae59521
    {"call": "0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0", "fn": "migrationSigner()(address)", "is": "0x43C2E385792D8c1C30E201132A9a910ABae59521"}
    found: 0x43c2e385792d8c1c30e201132a9a910abae59521
- [ok] proxy-b-name: the proxy's token name is Wegen Migration Demo
    {"call": "0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0", "fn": "name()(string)", "is": "Wegen Migration Demo"}
    found: Wegen Migration Demo
- [ok] proxy-b-supply: the proxy's totalSupply() returns 0
    {"call": "0xaa8b8d5ed6b0b8bedec235a2642bfd295c9823f0", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
