# The author proposes: not-affected

This address is the implementation code behind the proxy 0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9, whose EIP-1967 slot points here and which holds an EntryPoint deposit. The implementation answers proxiableUUID directly (it is not a proxy), holds no ETH, has no EntryPoint deposit and has used no nonce of key 0, so it is not an account in use on its own. The signer check runs at the proxy, which needs its own row.

# The author's checks, as run

- [ok] impl-slot: the proxy's EIP-1967 implementation slot names this address
    {"storage": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000101deab893c3eef3e705e771edc2a0245addec73"}
    found: 0x000000000000000000000000101deab893c3eef3e705e771edc2a0245addec73
- [ok] proxy-deposit: the proxy holds an EntryPoint deposit: it is the account in use
    {"call": "0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9", "fn": "getDeposit()(uint256)", "is": "3835160821601022"}
    found: 3835160821601022
- [ok] proxy-created: the same deployer created the proxy one block after this implementation
    {"tx": "0x370e9ff71c8d2ef6c11db4fc659a1a2301ded550c794e60976747c33a0468e8b", "ok": true}
    found: block 24,720,796, to None, succeeded
- [ok] deployed: this address was deployed in block 24,720,795
    {"tx": "0x027f781d48a46db8220804e08206d5a28f160ce528e71e2f366881145cc5a3b4", "ok": true}
    found: block 24,720,795, to None, succeeded
- [ok] uuid: proxiableUUID answers here, which UUPS allows only outside a delegate call: this is implementation code
    {"call": "0x101deab893c3eef3e705e771edc2a0245addec73", "fn": "proxiableUUID()(bytes32)", "is": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
- [ok] eth: the implementation holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x101deab893c3eef3e705e771edc2a0245addec73"], "is": "0"}
    found: 0
- [ok] deposit: the implementation has no EntryPoint deposit to pay for user operations
    {"call": "0x0000000071727De22E5E9d8BAf0edAc6f37da032", "fn": "balanceOf(address)(uint256)", "args": ["0x101deab893c3eef3e705e771edc2a0245addec73"], "is": "0"}
    found: 0
- [ok] ep-nonce: no user operation with nonce key 0 ever ran with the implementation as sender
    {"call": "0x0000000071727De22E5E9d8BAf0edAc6f37da032", "fn": "getNonce(address,uint192)(uint256)", "args": ["0x101deab893c3eef3e705e771edc2a0245addec73", "0"], "is": "0"}
    found: 0
