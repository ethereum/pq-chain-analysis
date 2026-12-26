# The author proposes: not-affected

This address is EIP-7702 delegate code, not an account that uses it. Its signed function recovers the signer with ecrecover and accepts it only when it equals the running account's own address. Run here, that is this contract, a deployed contract that no private key signs for, and it holds no ETH; the reader's code diffs show no account delegating to it and no other contract with its code at the block.

It rests on: not-in-use. Live addresses that run this code: none.

# The author's checks, as run

- [ok] code: the address holds 4,831 bytes of real code (not a delegation): it is the delegate code itself
    {"code": "0xb9dab0bcbeedb5a37e3fd865b510dc3f6bee5822", "is": "contract", "bytes": 4831}
    found: contract, 4,831 bytes
- [ok] self: the signed function compares the recovered signer with ADDRESS (the running account) and reverts when they differ
    {"bytecode": "0xb9dab0bcbeedb5a37e3fd865b510dc3f6bee5822", "has": "3061035a61035361034e876104ed565b61079a565b85856107e0565b6001600160a01b0316146103815760405163"}
    found: present in 4,831 bytes
- [ok] ecrecover: the signer is recovered by a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0xb9dab0bcbeedb5a37e3fd865b510dc3f6bee5822", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 4,831 bytes
- [ok] eth: the address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xb9dab0bcbeedb5a37e3fd865b510dc3f6bee5822"], "is": "0"}
    found: 0
- [ok] nonce: the contract's nonce is 1: it has created nothing and is a plain deployed contract
    {"nonce": "0xb9dab0bcbeedb5a37e3fd865b510dc3f6bee5822", "is": 1}
    found: 1
