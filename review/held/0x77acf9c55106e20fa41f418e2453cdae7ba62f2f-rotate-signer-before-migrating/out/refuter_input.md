# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Swap contract stops taking signed trades if its signer moves to real code

Contract: unnamed 0x77acf9c55106e20fa41f418e2453cdae7ba62f2f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x77acf9c55106e20fa41f418e2453cdae7ba62f2f#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.

What happens: This contract runs a trade only when it carries an ECDSA signature that recovers to its stored trusted signer, which is also its owner. If that signer's account takes real code, signed trades revert; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner.

What the team can do: Set a new trusted signer with setSigner before moving the current signer's account to real code.

Evidence:
- The [implementation's bytecode](https://etherscan.io/address/0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59#code) recovers the signer with ECDSA and reverts with "Invalid signature" unless it is the stored signer.
- The signer and the owner, who can call setSigner, are both [0x9ef4…0d6c](https://etherscan.io/address/0x9ef4df48a429c462e8959953c6a16cae95ae0d6c), an account without code.

# Sentences of What happens

- what-1: This contract runs a trade only when it carries an ECDSA signature that recovers to its stored trusted signer, which is also its owner.  (checks: prefix, recover, compare, compare2, signer, owner)
- what-2: If that signer's account takes real code, signed trades revert; an EIP-7702 delegation keeps working.  (checks: recover, compare, compare2, no1271)
- what-3: The owner can replace the signer with setSigner.  (checks: setter, store, onlyowner, owner)

# Other parts and their checks

- evidence-1: checks prefix, recover, compare, compare2
- evidence-2: checks signer, owner, eoa, setter, onlyowner
- justification: checks recover, compare, setter, store, onlyowner, owner
- action: checks setter, store, onlyowner, owner, signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] prefix: the signed hash is wrapped in the Ethereum signed-message prefix
    {"bytecode": "0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59", "has": "7f19457468657265756d205369676e6564204d6573736167653a0a3332000000006000908152601c91909152603c90209056"}
    found: present in 10,173 bytes
- [ok] recover: the signature is recovered by the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 10,173 bytes
- [ok] compare: the recovered address is compared with storage slot 1 and the call reverts with Invalid signature when they differ
    {"bytecode": "0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59", "has": "5b6001549091506001600160a01b0380831691161461051a5760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e617475726560"}
    found: present in 10,173 bytes
- [ok] compare2: the second signed entry point makes the same comparison with slot 1
    {"bytecode": "0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59", "has": "5b6001549091506001600160a01b03808316911614610c3d5760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e617475726560"}
    found: present in 10,173 bytes
- [ok] no1271: the code never asks a signer through ERC-1271
    {"bytecode": "0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59", "has": "1626ba7e", "absent": true}
    found: absent in 10,173 bytes
- [ok] setter: the code has setSigner
    {"selector": "0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59", "fn": "setSigner(address)"}
    found: 0x6c19e783 present
- [ok] store: setSigner writes the new address into slot 1, the trusted signer
    {"bytecode": "0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59", "has": "5b600180546001600160a01b0319166001600160a01b0392909216919091179055"}
    found: present in 10,173 bytes
- [ok] onlyowner: setSigner first runs the owner check (msg.sender against the owner) and refuses the zero address
    {"bytecode": "0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59", "has": "5b6108ad611000565b6001600160a01b03811661"}
    found: present in 10,173 bytes
- [ok] signer: the trusted signer at the block
    {"call": "0x77acf9c55106e20fa41f418e2453cdae7ba62f2f", "fn": "TrustedSigner()(address)", "is": "0x9ef4df48a429c462e8959953c6a16cae95ae0d6c"}
    found: 0x9ef4df48a429c462e8959953c6a16cae95ae0d6c
- [ok] owner: the owner at the block is the same address
    {"call": "0x77acf9c55106e20fa41f418e2453cdae7ba62f2f", "fn": "owner()(address)", "is": "0x9ef4df48a429c462e8959953c6a16cae95ae0d6c"}
    found: 0x9ef4df48a429c462e8959953c6a16cae95ae0d6c
- [ok] eoa: the signer and owner has no code at the block
    {"code": "0x9ef4df48a429c462e8959953c6a16cae95ae0d6c", "is": "empty"}
    found: empty, 0 bytes
- [ok] sent: the signer and owner has sent 44 transactions
    {"nonce": "0x9ef4df48a429c462e8959953c6a16cae95ae0d6c", "is": 44}
    found: 44
