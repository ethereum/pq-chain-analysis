# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
TEST holders whose accounts take real code lose permit

Contract: Test 0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct approve call still works.

What happens: The TEST token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The signed path is live: a permit signed by a fresh key is accepted.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c#code) recovers the signer with ECDSA and requires it to equal the holder; nothing asks the holder's account.
- [approve](https://etherscan.io/address/0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The TEST token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: sel-permit, sel-approve, sig-ok, direct-ok)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: no-1271, no-1271-legacy, sig-ok)
- what-3: The signed path is live: a permit signed by a fresh key is accepted.  (checks: sig-ok)

# Other parts and their checks

- evidence-1: checks sel-permit, sig-ok, sig-bad, no-1271
- evidence-2: checks sel-approve, direct-ok
- justification: checks sel-approve, direct-ok, no-1271, sig-ok
- action: checks sel-approve, direct-ok
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "Test"}

# The author's checks, as run

- [ok] sel-permit: the runtime code has the permit function
    {"selector": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] sel-approve: the runtime code has a direct approve function
    {"selector": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "has": "1626ba7e", "absent": true}
    found: absent in 7,807 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "has": "20c13b0b", "absent": true}
    found: absent in 7,807 bytes
- [ok] no-3009: the code holds no transferWithAuthorization selector
    {"bytecode": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "has": "e3ee160e", "absent": true}
    found: absent in 7,807 bytes
- [ok] no-3009-receive: the code holds no receiveWithAuthorization selector
    {"bytecode": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "has": "ef55bec6", "absent": true}
    found: absent in 7,807 bytes
- [ok] gas-forward: the precompile call is made with the GAS opcode, not a fixed amount
    {"bytecode": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "has": "0390855afa"}
    found: present in 7,807 bytes
- [ok] sig-ok: permit accepts a fresh key's ECDSA signature over this token's domain, nonce 0
    {"call": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "data": "0xd505accf000000000000000000000000ae66977c425716e838035e0901db5eda1dfd963a000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006cde4307000000000000000000000000000000000000000000000000000000000000001bf7636f90c4a7203c993d2a5cde3ad659313c7444632cf243cc6872fb9214e1357818ee38df3d48abc747bada91aced60a46915287bd62920848f199471c799fc", "is": "0x"}
    found: 0x
- [ok] sig-bad: a permit whose signature recovers another address reverts
    {"call": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "data": "0xd505accf000000000000000000000000ae66977c425716e838035e0901db5eda1dfd963a000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006cde4307000000000000000000000000000000000000000000000000000000000000001cfce5d8314bf2a22930029e43a3ccaed3f6b550143526e87e71b66c6e7f9aa2677f07794f9d282e724f9bff93102e4d5202f4a8ca32df63536dfdf02cc9e11eca", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e46000000)
- [ok] direct-ok: a direct approve call from a holder's own address succeeds without a signature
    {"call": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "data": "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000", "from": "0xae66977C425716e838035E0901DB5EDa1DFD963A", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] supply: the token has a supply at this address: it is in use
    {"call": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "fn": "totalSupply()(uint256)", "is": 1000000000000000000000000000}
    found: 1000000000000000000000000000
- [ok] symbol: the token's symbol is TEST
    {"call": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "fn": "symbol()(string)", "is": "TEST"}
    found: TEST
- [ok] name-call: the token's on-chain name is Test
    {"call": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "fn": "name()(string)", "is": "Test"}
    found: Test
- [ok] pool-balance: the Uniswap v4 pool manager holds nearly all of the token's supply
    {"call": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "fn": "balanceOf(address)(uint256)", "args": ["0x000000000004444c5dc75cB358380D2e3dE08A90"], "is": 999999999999999999999996444}
    found: 999999999999999999999996444
- [ok] code: this address runs 7,807 bytes of contract code, not a delegation
    {"code": "0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c", "is": "contract", "bytes": 7807}
    found: contract, 7,807 bytes
