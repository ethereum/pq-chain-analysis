# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed calls through this wallet stop if its fixed operator key takes real code

Contract: unnamed 0x2c6f01799fa9db1e7f2797e5ba892b72b865571d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 101 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x2c6f01799fa9db1e7f2797e5ba892b72b865571d#code)

Why this severity: Only the operator's signed path stops if its account takes real code; each account can still act by calling itself.

What happens: This is the code EIP-7702 accounts run. Its functions that send the account's tokens, NFTs or ETH need a signature from a key fixed in the code. That key has no real code, so the path is live. The account's own call skips the check, so nothing locks. If the key takes real code, those calls revert.

What the team can do: Keep the operator key's account free of real code, or deploy new code with another key before that key migrates.

Evidence:
- The [bytecode](https://etherscan.io/address/0x2c6f01799fa9db1e7f2797e5ba892b72b865571d#code) skips the signature when the caller is the address itself, else requires a recovery equal to the key written into it.
- Accounts [0x04bb…34c2](https://etherscan.io/address/0x04bb8a7b2e48ee7e88ddc84ced20145d1f2c34c2) and [0x2daa…8fdc](https://etherscan.io/address/0x2daae24682082436d09ebbc7867fb76089868fdc) run this code as an EIP-7702 delegation.
- The fixed [key](https://etherscan.io/address/0x135e7a48d77953da1f973602e0af24108de56bfb) holds no code and has never sent a transaction.

# Sentences of What happens

- what-1: This is the code EIP-7702 accounts run.  (checks: code, deleg-1, deleg-2)
- what-2: Its functions that send the account's tokens, NFTs or ETH need a signature from a key fixed in the code.  (checks: gated-token, gated-nft, gated-eth, op-cmp)
- what-3: That key has no real code, so the path is live.  (checks: op-code, bad-sig)
- what-4: The account's own call skips the check, so nothing locks.  (checks: self-guard, self-call)
- what-5: If the key takes real code, those calls revert.  (checks: eip-ref, op-code)

# Other parts and their checks

- evidence-1: checks self-guard, op-cmp, ecr-gas, op-getter
- evidence-2: checks deleg-1, deleg-2
- evidence-3: checks op-code, op-nonce
- justification: checks op-code, eip-ref, self-guard, self-call
- action: checks op-code, eip-ref
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] code: the address holds the full 17,382-byte code itself, not a delegation indicator
    {"code": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "is": "contract", "bytes": 17382}
    found: contract, 17,382 bytes
- [ok] deleg-1: this account's code is an EIP-7702 delegation to the code at this address
    {"code": "0x04bb8a7b2e48ee7e88ddc84ced20145d1f2c34c2", "is": "delegation", "target": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d"}
    found: delegation, 23 bytes, delegated to 0x2c6f01799fa9db1e7f2797e5ba892b72b865571d
- [ok] deleg-2: a second account's code is an EIP-7702 delegation to this address
    {"code": "0x2daae24682082436d09ebbc7867fb76089868fdc", "is": "delegation", "target": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d"}
    found: delegation, 23 bytes, delegated to 0x2c6f01799fa9db1e7f2797e5ba892b72b865571d
- [ok] op-getter: the contract reports 0x135e…6bfb as the key its signed calls must recover
    {"call": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "data": "0x40e3529d", "is": "0x000000000000000000000000135e7a48d77953da1f973602e0af24108de56bfb"}
    found: 0x000000000000000000000000135e7a48d77953da1f973602e0af24108de56bfb
- [ok] op-cmp: the recovered signer is compared with the constant 0x135e…6bfb written into the code
    {"bytecode": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "has": "73135e7a48d77953da1f973602e0af24108de56bfb73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 17,382 bytes
- [ok] self-guard: the check is skipped when the caller is the address the code runs at
    {"bytecode": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "has": "3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff160315611a5857"}
    found: present in 17,382 bytes
- [ok] ecr-gas: the signer is recovered by the ecrecover precompile with all remaining gas, not a fixed amount
    {"bytecode": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "has": "6020604051602081039080840390855afa"}
    found: present in 17,382 bytes
- [ok] gated-token: a function runs the check and then transfers tokens from the account's own address
    {"bytecode": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "has": "61190f565b8573ffffffffffffffffffffffffffffffffffffffff166323b872dd3087876040518463ffffffff1660e01b8152600401611449"}
    found: present in 17,382 bytes
- [ok] gated-nft: a function runs the check and then transfers an NFT from the account's own address
    {"bytecode": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "has": "61190f565b8573ffffffffffffffffffffffffffffffffffffffff166323b872dd3087876040518463ffffffff1660e01b81526004016105cc"}
    found: present in 17,382 bytes
- [ok] gated-eth: a function runs the check and then sends the account's own ETH
    {"bytecode": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "has": "61190f565b5f5f85146110ab57846110ad565b47"}
    found: present in 17,382 bytes
- [ok] bad-sig: a call from another address with no valid key signature reverts BAD_SIG at the block
    {"call": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "data": "0x833a488800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "BAD_SIG"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: BAD_SIG', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000)
- [ok] self-call: the same call from the address itself skips the signature and succeeds
    {"call": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "data": "0x833a488800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000", "from": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "is": "0x"}
    found: 0x
- [ok] op-code: the key's account holds no code, so a recovery returns it today
    {"code": "0x135e7a48d77953da1f973602e0af24108de56bfb", "is": "empty"}
    found: empty, 0 bytes
- [ok] op-nonce: the key's account has never sent a transaction
    {"nonce": "0x135e7a48d77953da1f973602e0af24108de56bfb", "is": 0}
    found: 0
- [ok] eth-bal: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2c6f01799fa9db1e7f2797e5ba892b72b865571d"], "is": "0"}
    found: 0
- [ok] no-1271: the code holds no ERC-1271 selector, so a key with code is never asked through it
    {"selector": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] pay-tx: a payment call to this address succeeded in block 26,071,537
    {"tx": "0x0c8445367c3f8e9afbc6b1ee9a580c999b518749e0055fae4815aa3b8491dfbb", "to": "0x2c6f01799fa9db1e7f2797e5ba892b72b865571d", "ok": true}
    found: block 26,071,537, to 0x2c6f01799fa9db1e7f2797e5ba892b72b865571d, succeeded
- [skip] eip-ref: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
