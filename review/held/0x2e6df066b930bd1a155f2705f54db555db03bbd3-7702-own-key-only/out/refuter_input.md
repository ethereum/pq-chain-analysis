# The author proposes: not-affected

This address is EIP-7702 delegate code at its own address, not an account that uses it: it holds real code, no ETH, and its upgrade function refuses to run in its own context (error 0x9f03a026), as delegate code does. Its code names its own address as a constant to tell itself apart from the accounts that run it. The reader's read of the chain's code history finds no account delegating to it and no other contract with its code hash at the block, so the code is not in use anywhere.

It rests on: not-in-use. Live addresses that run this code: none.

# The author's checks, as run

- [ok] code: the address holds real contract code (23,777 bytes), not an EIP-7702 delegation: it is not itself a delegating account
    {"code": "0x2e6df066b930bd1a155f2705f54db555db03bbd3", "is": "contract"}
    found: contract, 23,777 bytes
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2e6df066b930bd1a155f2705f54db555db03bbd3"], "is": "0"}
    found: 0
- [ok] self-context: upgradeToAndCall, sent by the address to itself, reverts with the call-context error: the code refuses to act as an account at its own address
    {"call": "0x2e6df066b930bd1a155f2705f54db555db03bbd3", "data": "0x4f1ef286000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000", "from": "0x2e6df066b930bd1a155f2705f54db555db03bbd3", "reverts_with": "0x9f03a026"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x9f03a026'})
- [ok] self-const: the runtime code holds its own address as a constant, which it compares with address(this) to tell its own context from a delegating account's
    {"bytecode": "0x2e6df066b930bd1a155f2705f54db555db03bbd3", "has": "2e6df066b930bd1a155f2705f54db555db03bbd3"}
    found: present in 23,777 bytes
