# The author proposes: not-affected

This address is the GaslessExecutor logic itself, not an account in use. It is a deployed contract with real code (3,394 bytes), and no one holds a private key for a deployed contract's address. Its only path that moves anything, execute, runs only when the signature recovers to the address the code runs at (line 95). At this address that is the logic contract, so no signature can ever pass here: a valid signature by any other key is refused with BadSigner, and the executor nonce for this address is 0 at the block, so execute never succeeded here. It holds 0 ETH. EIP-8151 takes nothing away at this address: today no key signs as it, and under EIP-8151 a recovery of an address with real code returns nothing anyway. Accounts that run this logic through an EIP-7702 delegation keep recovering under EIP-8151; each such account in use is its own row. The study's scan at the block lists no account that delegates to it.

Questions:
- Which accounts delegate to 0x13090ffbfae21b34a252872b147f2677353f133b by EIP-7702 at block 26,438,999? The study's scan lists none; type-4 authorization lists that name it would show any. An account that runs it and holds value is its own own-key row (a migration notice), not this address's.

# The author's checks, as run

- [ok] code: the address holds real contract code of 3,394 bytes, not an EIP-7702 delegation
    {"code": "0x13090ffbfae21b34a252872b147f2677353f133b", "is": "contract", "bytes": 3394}
    found: contract, 3,394 bytes
- [ok] own: execute reverts unless the recovered signer is the address the code runs at
    {"source": "0x13090ffbfae21b34a252872b147f2677353f133b", "file": "src/GaslessExecutor.sol", "line": 95, "has": "if (signer != address(this)) revert BadSigner(signer);"}
    found: src/GaslessExecutor.sol lines 95-95: if (signer != address(this)) revert BadSigner(signer);
- [ok] recover: execute recovers the signer of the EIP-712 digest with ECDSA
    {"source": "0x13090ffbfae21b34a252872b147f2677353f133b", "file": "src/GaslessExecutor.sol", "line": 94, "has": "address signer = ECDSA.recover(digest, sig);"}
    found: src/GaslessExecutor.sol lines 94-94: address signer = ECDSA.recover(digest, sig); // reverts on malleable/high-s or malformed sig
- [ok] bump: a successful execute bumps the executor nonce of address(this)
    {"source": "0x13090ffbfae21b34a252872b147f2677353f133b", "file": "src/GaslessExecutor.sol", "line": 98, "has": "nonces[address(this)] = expected + 1;"}
    found: src/GaslessExecutor.sol lines 98-98: nonces[address(this)] = expected + 1;
- [ok] refuse: execute with no calls, nonce 0 and a valid signature of the digest by key 0x7e5f...5bdf reverts BadSigner(0x7e5f...5bdf) at this address
    {"call": "0x13090ffbfae21b34a252872b147f2677353f133b", "data": "0xf9d9252800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d6ac80daa50bee050356e02e8647f80f1a4944b76f9e3580b15cf36dba671d0b6e9f3c5ebc6f98f73be036feb262cc952bdac787ad9c95472531a2f0d204e6ff1c00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0x9d2e6df80000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x9d2e6df80000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'})
- [ok] execnonce: the executor nonce of this address is 0: execute never succeeded at the logic's own address
    {"call": "0x13090ffbfae21b34a252872b147f2677353f133b", "fn": "nonces(address)(uint256)", "args": ["0x13090ffbfae21b34a252872b147f2677353f133b"], "is": "0"}
    found: 0
- [ok] bal: the logic address holds 0 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x13090ffbfae21b34a252872b147f2677353f133b"], "is": "0"}
    found: 0
