# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Referral payouts stop if the claim signer's account takes real code

Contract: unnamed 0x71534e930c7c16f1e374a21386ed378e15f2788b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x71534e930c7c16f1e374a21386ed378e15f2788b#code)

Why this severity: Breaks only if the signer moves its account to real code; the admin can set a new signer first.

What happens: This proxy pays USDT claims to callers holding an ECDSA signature of its stored signer, a plain key account. If that account takes real code, claims fail until the admin sets a new signer; an EIP-7702 delegation keeps working. It is not paused and holds no USDT or ETH.

What the team can do: Set a new signer with setSigner before the current signer key's account moves to real code.

Evidence:
- The [implementation](https://etherscan.io/address/0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba#code) recovers the claim signature with ecrecover and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x71534e930c7c16f1e374a21386ed378e15f2788b#code) replaces the signer; only the admin role may call it, and the signer address holds that role.

# Sentences of What happens

- what-1: This proxy pays USDT claims to callers holding an ECDSA signature of its stored signer, a plain key account.  (checks: ecrec, cmp, sigok, signer, signereoa, usdt)
- what-2: If that account takes real code, claims fail until the admin sets a new signer; an EIP-7702 delegation keeps working.  (checks: ecrec, cmp, rotate)
- what-3: It is not paused and holds no USDT or ETH.  (checks: paused, usdtbal, ethbal)

# Other parts and their checks

- evidence-1: checks ecrec, cmp, sigbad, sigok
- evidence-2: checks rotate, rotateguard, admin
- justification: checks ecrec, cmp, rotate
- action: checks rotate, admin
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] ecrec: a STATICCALL to precompile 1 (ecrecover) forwarding all remaining gas
    {"bytecode": "0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 10,081 bytes
- [ok] cmp: the recovered address is compared with storage slot 1 and a mismatch reverts with InvalidSignature (0x8baa579f)
    {"bytecode": "0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba", "has": "5b6001549091506001600160a01b03808316911614610e5157604051638baa57"}
    found: present in 10,081 bytes
- [ok] no1271: the implementation never asks a signer through ERC-1271
    {"selector": "0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] signer: the stored signer
    {"call": "0x71534e930c7c16f1e374a21386ed378e15f2788b", "fn": "signer()(address)", "is": "0x50bf024684b02223fc07e7be03c1036ffec55543"}
    found: 0x50bf024684b02223fc07e7be03c1036ffec55543
- [ok] signereoa: the signer is a plain key account with no code
    {"code": "0x50bf024684b02223fc07e7be03c1036ffec55543", "is": "empty"}
    found: empty, 0 bytes
- [ok] usdt: the token paid out is USDT
    {"call": "0x71534e930c7c16f1e374a21386ed378e15f2788b", "fn": "usdt()(address)", "is": "0xdac17f958d2ee523a2206206994597c13d831ec7"}
    found: 0xdac17f958d2ee523a2206206994597c13d831ec7
- [ok] sigbad: a claim signed by a key that is not the signer reverts with InvalidSignature
    {"call": "0x71534e930c7c16f1e374a21386ed378e15f2788b", "from": "0x1111111111111111111111111111111111111111", "data": "0x5eddd15700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041249c2af1b39559a9d2b0924f73fcfa5787b6147898daba4b275dfbc4b89186c069b177d44196ab449865cdb62936b4f63aff9ab433c7695dd6071d49d361bfec1c00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0x8baa579f"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x8baa579f', 'code': 3})
- [ok] sigok: with the signer slot set to a test key and 1 USDT given to the proxy, the same claim signed by that key pays out
    {"call": "0x71534e930c7c16f1e374a21386ed378e15f2788b", "from": "0x1111111111111111111111111111111111111111", "data": "0x5eddd15700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041249c2af1b39559a9d2b0924f73fcfa5787b6147898daba4b275dfbc4b89186c069b177d44196ab449865cdb62936b4f63aff9ab433c7695dd6071d49d361bfec1c00000000000000000000000000000000000000000000000000000000000000", "override": {"0x71534e930c7c16f1e374a21386ed378e15f2788b": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000001": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"}}, "0xdac17f958d2ee523a2206206994597c13d831ec7": {"stateDiff": {"0xab0b33254a7a4542dcb5ad82fc420f415d6b389ac206c97f2a95dc0de39da253": "0x00000000000000000000000000000000000000000000000000000000000f4240"}}}, "is": ""}
    found: 0x
- [ok] paused: claims are not paused
    {"call": "0x71534e930c7c16f1e374a21386ed378e15f2788b", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] usdtbal: the proxy holds no USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x71534e930c7c16f1e374a21386ed378e15f2788b"], "is": 0}
    found: 0
- [ok] ethbal: the proxy holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x71534e930c7c16f1e374a21386ed378e15f2788b"], "is": 0}
    found: 0
- [ok] admin: the signer address holds the default admin role
    {"call": "0x71534e930c7c16f1e374a21386ed378e15f2788b", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x50bf024684b02223fc07e7be03c1036ffec55543"], "is": true}
    found: True
- [ok] rotate: the admin can replace the signer with setSigner
    {"call": "0x71534e930c7c16f1e374a21386ed378e15f2788b", "from": "0x50bf024684b02223fc07e7be03c1036ffec55543", "data": "0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266", "is": ""}
    found: 0x
- [ok] rotateguard: an address without the admin role cannot call setSigner (AccessControlUnauthorizedAccount)
    {"call": "0x71534e930c7c16f1e374a21386ed378e15f2788b", "from": "0x1111111111111111111111111111111111111111", "data": "0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266", "reverts_with": "0xe2517d3f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f00000000000000000000000011111111111111111111111111111111111111110000000000000000000000)
