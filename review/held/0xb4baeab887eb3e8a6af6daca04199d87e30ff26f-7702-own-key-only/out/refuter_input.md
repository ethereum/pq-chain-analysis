# The author proposes: not-affected

This address is EIP-7702 delegate code at its own address (6,756 bytes of real code, not a delegation), not an account that runs it. It holds no ETH. Its signature check (isValidSignature) compares a signature with the account the code runs in; here that account is the code itself, which has no key, so nothing relies on a signature of this address. Per the reader's read of XATU code diffs to block 26,438,999, no account delegates to it and no other contract shares its code hash, so the code is not in use anywhere.

It rests on: not-in-use. Live addresses that run this code: none.

# The author's checks, as run

- [ok] code: the address holds 6,756 bytes of real contract code, not an EIP-7702 delegation
    {"code": "0xb4baeab887eb3e8a6af6daca04199d87e30ff26f", "is": "contract", "bytes": 6756}
    found: contract, 6,756 bytes
- [ok] isvalid: the code exposes the ERC-1271 signature check used as account logic
    {"selector": "0xb4baeab887eb3e8a6af6daca04199d87e30ff26f", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xb4baeab887eb3e8a6af6daca04199d87e30ff26f"], "is": "0"}
    found: 0
- [ok] nonce: the contract's nonce is 1: it has deployed nothing and is not an account that sends transactions
    {"nonce": "0xb4baeab887eb3e8a6af6daca04199d87e30ff26f", "is": 1}
    found: 1
