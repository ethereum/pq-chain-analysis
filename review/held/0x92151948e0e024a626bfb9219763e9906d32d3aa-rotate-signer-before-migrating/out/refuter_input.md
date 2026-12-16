# The author proposes: not-affected

0x92151948e0e024a626bfb9219763e9906d32d3aa is upgradeable implementation code whose initializers are disabled: calling init reverts and no owner, admin or address manager is set at this address, so it can never be set up here. Its ETH balance is zero at the block. Its code runs at 0xecec5421a81dec20e32494d0b47a8509dd7e90cf with that account's own state; that account needs its own row. Not used on its own, so not affected here. The code has no verified source; this is judged from its bytecode and state at the block.

# The author's checks, as run

- [ok] code: the address holds 13,432 bytes of contract code
    {"code": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "is": "contract", "bytes": 13432}
    found: contract, 13,432 bytes
- [ok] locked: the initializer version in slot 0 is 255: the initializers were disabled at deployment
    {"storage": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] init: the initializer reverts: this address can never be set up
    {"call": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "init(address,address,address)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] no-owner: no owner is set at this address
    {"call": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-admin: no admin is set at this address
    {"call": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "admin()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-manager: no address manager is set at this address
    {"call": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "addressManager()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-eth: the address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x92151948e0e024a626bfb9219763e9906d32d3aa"], "is": 0}
    found: 0
- [ok] not-proxy: this address is not itself a proxy: its EIP-1967 implementation slot is empty
    {"storage": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] uups: the code has the UUPS upgradeTo function, so it is upgradeable implementation code
    {"selector": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "upgradeTo(address)"}
    found: 0x3659cfe6 present
- [ok] copy: the proxy 0xecec5421a81dec20e32494d0b47a8509dd7e90cf runs this code with its own state
    {"storage": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000092151948e0e024a626bfb9219763e9906d32d3aa"}
    found: 0x00000000000000000000000092151948e0e024a626bfb9219763e9906d32d3aa
- [ok] proxy-code: the code at 0xecec5421a81dec20e32494d0b47a8509dd7e90cf reads the EIP-1967 implementation slot and delegates to the address it holds
    {"bytecode": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "has": "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: present in 170 bytes
- [ok] proxy-state: the proxy has its own state: an owner is set through it at the block
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "owner()(address)", "is": "0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09"}
    found: 0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09
