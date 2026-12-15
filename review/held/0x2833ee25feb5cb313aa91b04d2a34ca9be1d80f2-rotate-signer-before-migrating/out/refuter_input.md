# The author proposes: not-affected

This address is the implementation behind proxy 0xf98adf5a48efefab29b73fec3e6f76c586169b95 and is not in use on its own: its own storage was never initialized (initializer version 0; owner, minter and signer key all zero; name empty; no supply; no ETH). Its initializer is still open: initialize(address,address,address,address) succeeds from any caller here, while the same call reverts on the proxy as already initialized. Anyone who initializes this address would only start a new empty token of their own: it holds no ETH and no supply, and the proxy keeps its own state. The code recovers a signer with ECDSA and compares it with the stored signer key (slot 0xca), which updateSignerAddress replaces, but here the minter and signer are zero and the signed entry point reverts 'VIMMinter only'. The live contract is the proxy, which runs this code with its own storage: it is initialized, has an owner, a signer key and 4 tokens, and has its own row. The signer key and its rotation belong to the proxy, not this address.

# The author's checks, as run

- [ok] impl-code: this address holds 12,005 bytes of contract code
    {"code": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "is": "contract", "bytes": 12005}
    found: contract, 12,005 bytes
- [ok] impl-initializer: the code has the initializer selector
    {"selector": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "fn": "initialize(address,address,address,address)"}
    found: 0xf8c8765e present
- [ok] impl-slot0: the initializer version in this address's own storage is 0: it has never been initialized
    {"storage": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-owner: no owner is set in this address's own storage
    {"call": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-minter-slot: the minter slot is zero, so the signed entry point reverts here
    {"storage": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "slot": "0xc9", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-signer: no signer key is set in this address's own storage
    {"call": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "fn": "signerAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-supply: no token supply exists at this address
    {"call": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-name: the token name is empty: the initializer has not run here
    {"call": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2"], "is": 0}
    found: 0
- [ok] impl-init-open: initialize succeeds from an arbitrary caller on this address at the block
    {"call": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "data": "0xf8c8765e0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000033333333333333333333333333333333333333330000000000000000000000004444444444444444444444444444444444444444", "from": "0x9999999999999999999999999999999999999999", "is": "0x"}
    found: 0x
- [ok] impl-init-zero-reverts: initialize executes its zero-address checks on this address
    {"call": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "data": "0xf8c8765e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0x9999999999999999999999999999999999999999", "reverts_with": "Invalid zero address"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid zero address', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020)
- [ok] impl-update-reverts: updateSignerAddress is owner-only and no owner is set here
    {"call": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "data": "0x8fa2a9f00000000000000000000000001111111111111111111111111111111111111111", "from": "0x9999999999999999999999999999999999999999", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002)
- [ok] impl-signed-reverts: the signed entry point reverts at this address because its minter is zero
    {"call": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "data": "0x462c640d00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0x9999999999999999999999999999999999999999", "reverts_with": "VIMMinter only"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: VIMMinter only', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000)
- [ok] impl-recover: the signature is recovered with a STATICCALL to the ecrecover precompile (address 1), forwarding all gas
    {"bytecode": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 12,005 bytes
- [ok] impl-signer-compare: the recovered signer is compared with the address stored in slot 0xca, and a mismatch reverts
    {"bytecode": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "has": "60ca549091506001600160a01b03808316911614610bf4"}
    found: present in 12,005 bytes
- [ok] impl-update-store: updateSignerAddress stores the new signer key in slot 0xca
    {"bytecode": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "has": "5b60ca80546001600160a01b0319166001600160a01b038316908117909155"}
    found: present in 12,005 bytes
- [ok] update-signer-selector: the code has a function that replaces the stored signer
    {"selector": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "fn": "updateSignerAddress(address)"}
    found: 0x8fa2a9f0 present
- [ok] signer-getter-selector: the code has a getter for the stored signer
    {"selector": "0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2", "fn": "signerAddress()"}
    found: 0x5b7633d0 present
- [ok] proxy-impl: proxy 0xf98adf5a... has this address in its EIP-1967 implementation slot
    {"storage": "0xf98adf5a48efefab29b73fec3e6f76c586169b95", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000002833ee25feb5cb313aa91b04d2a34ca9be1d80f2"}
    found: 0x0000000000000000000000002833ee25feb5cb313aa91b04d2a34ca9be1d80f2
- [ok] proxy-slot0: the proxy's own initializer version is 1: it is initialized
    {"storage": "0xf98adf5a48efefab29b73fec3e6f76c586169b95", "slot": "0x0", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-owner: the proxy's own storage has an owner set
    {"call": "0xf98adf5a48efefab29b73fec3e6f76c586169b95", "fn": "owner()(address)", "is": "0x11a545dc75c613d45f299fe6ef185faeb80116e3"}
    found: 0x11a545dc75c613d45f299fe6ef185faeb80116e3
- [ok] proxy-signer: the proxy's own storage has a signer key set
    {"call": "0xf98adf5a48efefab29b73fec3e6f76c586169b95", "fn": "signerAddress()(address)", "is": "0xe5322d155a021ea0fcb16c8ad84e2692720e1e7e"}
    found: 0xe5322d155a021ea0fcb16c8ad84e2692720e1e7e
- [ok] proxy-supply: the proxy has 4 tokens: it is the address in use
    {"call": "0xf98adf5a48efefab29b73fec3e6f76c586169b95", "fn": "totalSupply()(uint256)", "is": 4}
    found: 4
- [ok] proxy-name: the proxy's token name is set: the initializer ran there
    {"call": "0xf98adf5a48efefab29b73fec3e6f76c586169b95", "fn": "name()(string)", "is": "Test VIM"}
    found: Test VIM
- [ok] proxy-init-reverts: the proxy is already initialized, so the open initializer cannot set its state
    {"call": "0xf98adf5a48efefab29b73fec3e6f76c586169b95", "data": "0xf8c8765e0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000033333333333333333333333333333333333333330000000000000000000000004444444444444444444444444444444444444444", "from": "0x9999999999999999999999999999999999999999", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a00000000000000000000000000000000000000000000000000)
