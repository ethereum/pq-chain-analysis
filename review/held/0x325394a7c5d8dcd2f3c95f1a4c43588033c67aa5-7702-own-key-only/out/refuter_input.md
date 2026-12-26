# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
This account's logic stops working if the account moves to real code

Contract: unnamed 0x325394a7c5d8dcd2f3c95f1a4c43588033c67aa5
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x325394a7c5d8dcd2f3c95f1a4c43588033c67aa5#code)

Why this severity: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.

What happens: This account runs unverified logic through an EIP-7702 delegation, which keeps working. Its one function makes a call only on a signature that recovers the account itself. As real code the account could neither sign for that function nor send transactions.

What the team can do: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.

Evidence:
- [The logic](https://etherscan.io/address/0xb8a63f07d599f67c41440246f401bc6adbefcad7#code) runs a call only when the signature recovers the account; a test with another key is refused.
- [The account](https://etherscan.io/address/0x325394a7c5d8dcd2f3c95f1a4c43588033c67aa5) delegates to this logic and holds no ETH.

# Sentences of What happens

- what-1: This account runs unverified logic through an EIP-7702 delegation, which keeps working.  (checks: deleg, eip)
- what-2: Its one function makes a call only on a signature that recovers the account itself.  (checks: one-fn, self-eq, own-key, other-key)
- what-3: As real code the account could neither sign for that function nor send transactions.  (checks: no1271, eip, eip3607)

# Other parts and their checks

- evidence-1: checks self-eq, own-key, other-key, standin
- evidence-2: checks deleg, bal
- justification: checks deleg, self-eq, eip
- action: checks self-eq, own-key, other-key, eip
- pattern PQ-20, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] deleg: the account's code is an EIP-7702 delegation to the unverified logic at 0xb8a63f07
    {"code": "0x325394a7c5d8dcd2f3c95f1a4c43588033c67aa5", "is": "delegation", "target": "0xb8a63f07d599f67c41440246f401bc6adbefcad7"}
    found: delegation, 23 bytes, delegated to 0xb8a63f07d599f67c41440246f401bc6adbefcad7
- [ok] self-eq: the logic compares the recovered address with the account's own address and reverts InvalidSignature otherwise
    {"bytecode": "0xb8a63f07d599f67c41440246f401bc6adbefcad7", "has": "6001600160a01b038116301461011857604051638baa579f"}
    found: present in 1,283 bytes
- [ok] prefix: the logic recovers an Ethereum signed message
    {"bytecode": "0xb8a63f07d599f67c41440246f401bc6adbefcad7", "has": "7f19457468657265756d205369676e6564204d6573736167653a0a3332"}
    found: present in 1,283 bytes
- [ok] one-fn: the logic's dispatcher matches one selector, 0xda0980c7, the signed call entry
    {"bytecode": "0xb8a63f07d599f67c41440246f401bc6adbefcad7", "has": "5f3560e01c8063da0980c714"}
    found: present in 1,283 bytes
- [ok] no1271: the logic has no ERC-1271 isValidSignature
    {"selector": "0xb8a63f07d599f67c41440246f401bc6adbefcad7", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] own-key: with this logic delegated at a stand-in account, a call signed by that account's own key runs
    {"call": "0xee482e959b1d8c33327763cf8bc0f576486b3168", "data": "0xda0980c7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d089c14eb457a1576aca5fa1f475e32ad862b70da30edc8041a23b2a89f673e47eb13ef9d988e641c55e4751a7a02472e56bee5eee4864243a581e5a27cfb6ae1c00000000000000000000000000000000000000000000000000000000000000", "override": {"0xee482e959b1d8c33327763cf8bc0f576486b3168": {"code": "0xef0100b8a63f07d599f67c41440246f401bc6adbefcad7"}}, "is": "0x"}
    found: 0x
- [ok] other-key: the same call signed by another key reverts with InvalidSignature
    {"call": "0xee482e959b1d8c33327763cf8bc0f576486b3168", "data": "0xda0980c7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417f0054471e7b7974752845658d6ed699bdde308eef2a95628f6693fd44a0e1477b93a4f3f02e198a8b37421db64b0af40f2357e1859ab18619bad9ce58471bfc1c00000000000000000000000000000000000000000000000000000000000000", "override": {"0xee482e959b1d8c33327763cf8bc0f576486b3168": {"code": "0xef0100b8a63f07d599f67c41440246f401bc6adbefcad7"}}, "reverts_with": "0x8baa579f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x8baa579f'})
- [ok] standin: the stand-in account of these runs has no code at the block; its key is a throwaway
    {"code": "0xee482e959b1d8c33327763cf8bc0f576486b3168", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the account holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x325394a7c5d8dcd2f3c95f1a4c43588033c67aa5"], "is": 0}
    found: 0
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [skip] eip3607: an account with real code cannot send transactions
    {"ref": "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"}
    found: a written record, not re-run
