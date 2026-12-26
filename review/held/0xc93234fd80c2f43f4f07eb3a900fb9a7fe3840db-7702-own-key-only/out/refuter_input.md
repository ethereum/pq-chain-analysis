# The author proposes: not-affected

This address is the account logic itself, deployed as real code, not an account that delegates to it. Its signed path recovers a 65-byte signature over an EIP-712 digest and accepts it only when the recovered address equals this address, which holds real code and has no key, so no signature is accepted here today and nothing changes under EIP-8151. It holds no ETH. The reader's read of the full history of code changes to the block finds no account that delegates to it and no other contract with the same code, so the code is not in use anywhere.

It rests on: not-in-use. Live addresses that run this code: none.

# The author's checks, as run

- [ok] code: the address holds real contract code, not an EIP-7702 delegation
    {"code": "0xc93234fd80c2f43f4f07eb3a900fb9a7fe3840db", "is": "contract"}
    found: contract, 14,672 bytes
- [ok] recover: the code calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0xc93234fd80c2f43f4f07eb3a900fb9a7fe3840db", "has": "60015afa"}
    found: present in 14,672 bytes
- [ok] self: the recovered address must be non-zero and equal to this account's own address, else it reverts with 0x5cd5d233
    {"bytecode": "0xc93234fd80c2f43f4f07eb3a900fb9a7fe3840db", "has": "801561189357300361189357565b635cd5d233"}
    found: present in 14,672 bytes
- [ok] eth: the address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc93234fd80c2f43f4f07eb3a900fb9a7fe3840db"], "is": 0}
    found: 0
