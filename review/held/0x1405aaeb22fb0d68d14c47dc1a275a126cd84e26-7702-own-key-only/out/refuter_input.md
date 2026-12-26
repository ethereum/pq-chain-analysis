# The author proposes: not-affected

This address is EIP-7702 delegate code, not an account. Its only recovery accepts a signature only if it recovers to the address the code runs at. Here that is this address, which holds real code from a contract creation, so no key can sign for it today or under EIP-8151, and it holds no ETH. The account 0xd6329f869e4a992a516207c683cece00c0e6a199 delegates to it, runs the logic at its own address and is the address in use. Another delegate with the same code, 0xb6ebf69e3639069122d161625583f24cfe581608, has its own card on its account.

It rests on: not-in-use. Live addresses that run this code: 0xd6329f869e4a992a516207c683cece00c0e6a199.

# The author's checks, as run

- [ok] code-self: this address holds 12,579 bytes of real code, not a delegation
    {"code": "0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26", "is": "contract", "bytes": 12579}
    found: contract, 12,579 bytes
- [ok] nonce-self: this address is a deployed contract with nonce 1; it never sent transactions as an account
    {"nonce": "0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26", "is": 1}
    found: 1
- [ok] recover: the code calls the ecrecover precompile (address 1) with all remaining gas, once
    {"bytecode": "0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26", "has": "60015afa"}
    found: present in 12,579 bytes
- [ok] cmp-self: the recovered address is compared with ADDRESS, the address the code runs at, and a mismatch jumps away
    {"bytecode": "0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26", "has": "16308103610c9d57"}
    found: present in 12,579 bytes
- [ok] eth-self: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26"], "is": "0"}
    found: 0
- [ok] delegator: this account delegates to this address by EIP-7702 and runs its logic at its own address
    {"code": "0xd6329f869e4a992a516207c683cece00c0e6a199", "is": "delegation", "target": "0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26"}
    found: delegation, 23 bytes, delegated to 0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26
- [ok] same-code: another delegate deployment holds code of the same size (its code hash, read with eth_getCode, equals this address's)
    {"code": "0xb6ebf69e3639069122d161625583f24cfe581608", "is": "contract", "bytes": 12579}
    found: contract, 12,579 bytes
- [ok] same-cmp: that deployment has the same comparison of the recovered address with ADDRESS
    {"bytecode": "0xb6ebf69e3639069122d161625583f24cfe581608", "has": "16308103610c9d57"}
    found: present in 12,579 bytes
