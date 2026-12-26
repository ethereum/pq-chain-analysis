# The author proposes: not-affected

This address is EIP-7702 delegate code, not an account that uses it: it holds real code of its own (no delegation), holds no ETH, and its one signature check accepts only a signature recovered to the running account itself (recovered address non-zero and equal to ADDRESS). At its own address that account is a contract whose address no private key controls, so nothing signed is accepted here and nobody relies on this address's own state; no account delegated to this code and no other contract ran the same code at the block (reader's history of code changes), so the code is not in use.

It rests on: not-in-use. Live addresses that run this code: none.

# The author's checks, as run

- [ok] code: the address holds 8,380 bytes of real code of its own, not an EIP-7702 delegation
    {"code": "0x88bdee37c71d3910bc7cde42b513de9234adbc51", "is": "contract", "bytes": 8380}
    found: contract, 8,380 bytes
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x88bdee37c71d3910bc7cde42b513de9234adbc51"], "is": "0"}
    found: 0
- [ok] nonce: the address is a contract with nonce 1, which never sent a transaction itself
    {"nonce": "0x88bdee37c71d3910bc7cde42b513de9234adbc51", "is": 1}
    found: 1
- [ok] ecrecover: the code calls the ecrecover precompile (address 0x01) with all remaining gas
    {"bytecode": "0x88bdee37c71d3910bc7cde42b513de9234adbc51", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 8,380 bytes
- [ok] self-only: the recovered address is masked and compared with ADDRESS, the running account itself
    {"bytecode": "0x88bdee37c71d3910bc7cde42b513de9234adbc51", "has": "6001600160a01b0381163014"}
    found: present in 8,380 bytes
