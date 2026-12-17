# The author proposes: not-affected

0x6cbac9b006b1ecce50b2e6d5acc1144e9ba3d30b is the implementation contract behind the proxy 0xfde62de99385b5be85e0b1587a561e52f93211d3, not used on its own. The proxy's EIP-1967 implementation slot names this address, and the proxy answers the Mantis Shrimp token's name and symbol (MTS) and its whole supply by running this code against the proxy's own storage; this address's own token state is empty (empty name, no supply) and it holds no ETH. The permit function this row is about is in this code, so the signed-shortcut loss applies where the code runs with users' state, at the proxy 0xfde62de99385b5be85e0b1587a561e52f93211d3, which the reader should give a row of its own. The row counts three addresses running this code; the others' use is left as a question.

Questions:
- The row counts three addresses running this code. Besides the proxy 0xfde62de99385b5be85e0b1587a561e52f93211d3, which other address runs this code in use, so the reader can give it its own row?

# The author's checks, as run

- [ok] code-impl: this address holds the 11,534-byte implementation code
    {"code": "0x6cbac9b006b1ecce50b2e6d5acc1144e9ba3d30b", "is": "contract", "bytes": 11534}
    found: contract, 11,534 bytes
- [ok] proxy-impl-slot: the proxy 0xfde62de99385b5be85e0b1587a561e52f93211d3 names this address in its EIP-1967 implementation slot: it runs this code
    {"storage": "0xfde62de99385b5be85e0b1587a561e52f93211d3", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000006cbac9b006b1ecce50b2e6d5acc1144e9ba3d30b"}
    found: 0x0000000000000000000000006cbac9b006b1ecce50b2e6d5acc1144e9ba3d30b
- [ok] proxy-code: the proxy's code reads the EIP-1967 implementation slot and delegates to the address it names
    {"bytecode": "0xfde62de99385b5be85e0b1587a561e52f93211d3", "has": "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: present in 170 bytes
- [ok] proxy-name: the proxy answers the Mantis Shrimp token's name by running this code
    {"call": "0xfde62de99385b5be85e0b1587a561e52f93211d3", "fn": "name()(string)", "is": "Mantis Shrimp"}
    found: Mantis Shrimp
- [ok] proxy-symbol: the proxy answers the token symbol MTS
    {"call": "0xfde62de99385b5be85e0b1587a561e52f93211d3", "fn": "symbol()(string)", "is": "MTS"}
    found: MTS
- [ok] proxy-supply: the token's whole supply is in the proxy's storage, not at this address
    {"call": "0xfde62de99385b5be85e0b1587a561e52f93211d3", "fn": "totalSupply()(uint256)", "is": 600000000000000000000000000}
    found: 600000000000000000000000000
- [ok] impl-name: this address's own token name is the empty string: the token's state is not at this address
    {"call": "0x6cbac9b006b1ecce50b2e6d5acc1144e9ba3d30b", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-supply: this address's own total supply is 0: the token's supply is not at this address
    {"call": "0x6cbac9b006b1ecce50b2e6d5acc1144e9ba3d30b", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6cbac9b006b1ecce50b2e6d5acc1144e9ba3d30b"], "is": 0}
    found: 0
- [ok] impl-nonce: this address's transaction count is 1, its deployment: it has created no contract
    {"nonce": "0x6cbac9b006b1ecce50b2e6d5acc1144e9ba3d30b", "is": 1}
    found: 1
- [ok] permit-sel: the permit function this row's signed shortcut is about is in this code
    {"selector": "0x6cbac9b006b1ecce50b2e6d5acc1144e9ba3d30b", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
