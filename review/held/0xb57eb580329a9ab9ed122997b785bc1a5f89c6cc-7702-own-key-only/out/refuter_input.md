# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
This account loses signature validation if it adopts its delegate as real code

Contract: unnamed 0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc#code)

Why this severity: Delegation keeps working. The same logic as real code cannot recover the account’s own address.

What happens: This account delegates to a wallet that validates signatures by recovering the account’s own address. EIP-8151 still allows that check under delegation. If the account installs the same logic as real code, its signatures fail validation.

What the team can do: Keep the delegation or switch to logic that accepts another key before adopting real code.

Evidence:
- [The account](https://etherscan.io/address/0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc#code) delegates under EIP-7702.
- [The delegate](https://etherscan.io/address/0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2#code) compares the recovered signer with the account address before accepting a signature.

# Sentences of What happens

- what-1: This account delegates to a wallet that validates signatures by recovering the account’s own address.  (checks: account, selector, entry, result, self, sig, recover, test)
- what-2: EIP-8151 still allows that check under delegation.  (checks: account, selector, entry, result, self, sig, recover, test)
- what-3: If the account installs the same logic as real code, its signatures fail validation.  (checks: account, selector, entry, result, self, sig, recover, test)

# Other parts and their checks

- evidence-1: checks account, selector, entry, result, self, sig, recover, test
- evidence-2: checks account, selector, entry, result, self, sig, recover, test
- justification: checks account, selector, entry, result, self, sig, recover, test
- action: checks account, selector, entry, result, self, sig, recover, test
- pattern PQ-20, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] account: This account delegates to the runtime checked below.
    {"code": "0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc", "target": "0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2
- [ok] selector: The ERC-1271 selector branches to 0x141.
    {"bytecode": "0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2", "has": "0x631626ba7e14610141"}
    found: present in 3,861 bytes
- [ok] entry: The entry calls 0x373.
    {"bytecode": "0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2", "has": "0x5b34801561014d57600080fd5b5061010b61015c366004610b8e565b61037356"}
    found: present in 3,861 bytes
- [ok] result: The function returns zero on failure and ERC-1271 magic on success.
    {"bytecode": "0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2", "has": "0x5b600061037f83836105c5565b61038a5760006103ac565b7f1626ba7e000000000000000000000000000000000000000000000000000000005b"}
    found: present in 3,861 bytes
- [ok] self: Success requires error-free recovery and equality with ADDRESS.
    {"bytecode": "0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2", "has": "0x5b60008060006105d48585610654565b50909250905060008160038111156105ee576105ee610e55565b148015610610575073ffffffffffffffffffffffffffffffffffffffff821630145b"}
    found: present in 3,861 bytes
- [ok] sig: A 65-byte signature goes to ECDSA recovery.
    {"bytecode": "0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2", "has": "0x5b6000806000835160410361068e5760208401516040850151606086015160001a6106808882858561075f56"}
    found: present in 3,861 bytes
- [ok] recover: The call forwards gas to precompile 1 and rejects a zero result.
    {"bytecode": "0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2", "has": "0x60019060a0016020604051602081039080840390855afa1580156107ee573d6000803e3d6000fd5b50506040517fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0015191505073ffffffffffffffffffffffffffffffffffffffff81166108455750600092506001915082905061084f56"}
    found: present in 3,861 bytes
- [ok] test: The account rejects an empty signature.
    {"call": "0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x"], "is": "0x00000000"}
    found: 0x00000000
