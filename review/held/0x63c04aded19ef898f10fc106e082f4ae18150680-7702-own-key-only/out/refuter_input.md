# The author proposes: not-affected

This address is EIP-7702 delegate code, not an account in use: its own functions revert with NotDelegated when called at it, it holds no ETH, its own configuration is empty (no owners, nonce 0), and no account delegates to it at the block (the reader's code-diff history), so no account runs this logic and no card applies.

It rests on: not-in-use. Live addresses that run this code: none.

# The author's checks, as run

- [ok] code: the address holds 3,611 bytes of contract code, not a delegation
    {"code": "0x63c04aded19ef898f10fc106e082f4ae18150680", "is": "contract", "bytes": 3611}
    found: contract, 3,611 bytes
- [ok] notdelegated: the owner functions refuse to run at the delegate's own address
    {"call": "0x63c04aded19ef898f10fc106e082f4ae18150680", "data": "0x7065cb480000000000000000000000000000000000000000000000000000000000000001", "reverts_with": "0x9ccd6d76"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x9ccd6d76'})
- [ok] config: at its own address the logic has no owners and nonce 0, only the default Permit2
    {"call": "0x63c04aded19ef898f10fc106e082f4ae18150680", "data": "0xc3f909d4", "is": "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022d473030f116ddee9f6b43ac78ba300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022d473030f116ddee9f6b43ac78ba3000000000000000000000000000000000000000000000000000000000000000000000000
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x63c04aded19ef898f10fc106e082f4ae18150680"], "is": "0"}
    found: 0
