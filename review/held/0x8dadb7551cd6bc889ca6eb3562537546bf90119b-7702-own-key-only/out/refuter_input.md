# The author proposes: not-affected

This address is a module of EIP-7702 account logic deployed as a contract, not an account. Its signed path requires the recovered signer to be the running address; here that is the contract itself, whose key nobody holds, and it holds no ETH. It runs only inside accounts that delegate to the router 0x8830b461, which delegate-calls it for selector 0x8f80a59a; those accounts have a card, on 0x06448497.

It rests on: not-in-use. Live addresses that run this code: 0x0644849739ffe5e30d1b3731d211bb11285dd411.

# The author's checks, as run

- [ok] code: the address holds 2,927 bytes of real contract code, not an EIP-7702 delegation
    {"code": "0x8dadb7551cd6bc889ca6eb3562537546bf90119b", "is": "contract", "bytes": 2927}
    found: contract, 2,927 bytes
- [ok] nonce: the address has the nonce of a deployed contract that never created anything
    {"nonce": "0x8dadb7551cd6bc889ca6eb3562537546bf90119b", "is": 1}
    found: 1
- [ok] self: the recovered address is compared with ADDRESS (the running account itself) and the call reverts when they differ
    {"bytecode": "0x8dadb7551cd6bc889ca6eb3562537546bf90119b", "has": "5b306001600160a01b0390911603610354"}
    found: present in 2,927 bytes
- [ok] ecrecover: the code calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0x8dadb7551cd6bc889ca6eb3562537546bf90119b", "has": "60015afa"}
    found: present in 2,927 bytes
- [ok] eth: the address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8dadb7551cd6bc889ca6eb3562537546bf90119b"], "is": "0"}
    found: 0
- [ok] acct-deleg: the account delegates by EIP-7702 to router 0x8830b461
    {"code": "0x0644849739ffe5e30d1b3731d211bb11285dd411", "is": "delegation", "target": "0x8830b4616ed800dc57ecf382ad10c644ddb07906"}
    found: delegation, 23 bytes, delegated to 0x8830b4616ed800dc57ecf382ad10c644ddb07906
- [ok] router-map: the router maps selector 0x8f80a59a to this module
    {"call": "0x8830b4616ed800dc57ecf382ad10c644ddb07906", "data": "0x456f1c718f80a59a00000000000000000000000000000000000000000000000000000000", "is": "0x0000000000000000000000008dadb7551cd6bc889ca6eb3562537546bf90119b"}
    found: 0x0000000000000000000000008dadb7551cd6bc889ca6eb3562537546bf90119b
- [ok] router-dcall: the router's fallback delegate-calls the module with all remaining gas
    {"bytecode": "0x8830b4616ed800dc57ecf382ad10c644ddb07906", "has": "565b03915af4"}
    found: present in 2,680 bytes
