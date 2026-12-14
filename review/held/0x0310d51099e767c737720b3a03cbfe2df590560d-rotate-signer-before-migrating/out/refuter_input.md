# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
CUBEING's mint signer must be replaced before that account takes real code

Contract: CUBEING 0x0310d51099e767c737720b3a03cbfe2df590560d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 4 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x0310d51099e767c737720b3a03cbfe2df590560d#code)

Why this severity: The mint's signer is one stored key; if its account takes real code, signed mints fail until the owner replaces it.

What happens: CUBEING mints NFTs in timed phases; a phase can demand a signature. That signature must recover the stored signer, which the owner can replace. A signer that takes real code stops recovering, so signed mints fail until a new key is set. No phase is open now; the owner can reopen the last window.

What the team can do: Replace the stored signer with setSigner before the signer's account takes real code.

Evidence:
- The stored signer is 0x8860293eda844b03123e640e3f9711afccec6acf, an account with no code; setSigner, owner-only, replaces it. [Code](https://etherscan.io/address/0x792e72c78c006f72be6551d72ef2bbb637042118#code)
- With a phase open and its signature flag set, a valid signature by another key reverts INVALID SIGNER; with the flag clear the same call skips the check. [Calls](https://etherscan.io/address/0x0310d51099e767c737720b3a03cbfe2df590560d#readContract)
- mint reverts with No valid phase now: every phase window has closed, and the owner can move the last one into the future. [Phases](https://etherscan.io/address/0x0310d51099e767c737720b3a03cbfe2df590560d#readContract)

# Sentences of What happens

- what-1: CUBEING mints NFTs in timed phases; a phase can demand a signature.  (checks: phases, sig-required)
- what-2: That signature must recover the stored signer, which the owner can replace.  (checks: signer, setsigner-owner, sig-required)
- what-3: A signer that takes real code stops recovering, so signed mints fail until a new key is set.  (checks: signer-eoa, sig-required)
- what-4: No phase is open now; the owner can reopen the last window.  (checks: mint-closed, phase2-end)

# Other parts and their checks

- evidence-1: checks signer, signer-eoa, setsigner-other, setsigner-owner
- evidence-2: checks sig-required, sig-skipped
- evidence-3: checks mint-closed, phases-2, phase2-end
- justification: checks signer, sig-required, setsigner-owner
- action: checks setsigner-owner, signer-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "CUBEING"}

# The author's checks, as run

- [ok] name: the collection the proxy runs is named CUBEING
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "fn": "name()(string)", "is": "CUBEING"}
    found: CUBEING
- [ok] phases: phase 0 is a closed window that demanded a signature and minted 14
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "fn": "getPhaseInfo(uint256)((uint256,uint256,uint256,uint256,uint256,uint256,bool,bool))", "args": [0], "is": [1642777200, 1642928400, 0, 1, 100, 14, true, false]}
    found: (1642777200, 1642928400, 0, 1, 100, 14, True, False)
- [ok] phases-2: the last phase has closed and does not demand a signature now
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "fn": "getPhaseInfo(uint256)((uint256,uint256,uint256,uint256,uint256,uint256,bool,bool))", "args": [2], "is": [1674489600, 1690128000, 150000000000000000, 0, 550, 0, false, false]}
    found: (1674489600, 1690128000, 150000000000000000, 0, 550, 0, False, False)
- [ok] signer: the stored signer is one address, kept in storage
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "fn": "signer()(address)", "is": "0x8860293eda844b03123e640e3f9711afccec6acf"}
    found: 0x8860293eda844b03123e640e3f9711afccec6acf
- [ok] signer-eoa: the signer is an account with no code, so it could take code later
    {"code": "0x8860293eda844b03123e640e3f9711afccec6acf", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner that can replace the signer is one address
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "fn": "owner()(address)", "is": "0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f"}
    found: 0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f
- [ok] owner-eoa: the owner is an account with no code, so a live key holds it
    {"code": "0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f", "is": "empty"}
    found: empty, 0 bytes
- [ok] setsigner-other: setSigner refuses every caller except the owner
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "fn": "setSigner(address)()", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] setsigner-owner: the owner's setSigner call goes through, so it can replace the signer
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "data": "0x6c19e7830000000000000000000000000000000000000000000000000000000000000001", "from": "0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f", "is": "0x"}
    found: 0x
- [ok] mint-closed: no phase is open, so mint stops before any signature is read
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "fn": "mint(bytes)", "args": ["0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b"], "reverts_with": "No valid phase"}
    found: reverted (eth_call: {'message': 'execution reverted: No valid phase', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000)
- [ok] sig-required: with the last phase open and its signature byte set, a valid signature by another key is refused
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "fn": "mint(bytes)", "args": ["0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b"], "reverts_with": "INVALID SIGNER", "override": {"0x0310d51099e767c737720b3a03cbfe2df590560d": {"stateDiff": {"0x83978b4c69c48dd978ab43fe30f077615294f938fb7f936d9eb340e51ea7db3d": "0x0000000000000000000000000000000000000000000000000000000077359400", "0x83978b4c69c48dd978ab43fe30f077615294f938fb7f936d9eb340e51ea7db42": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000e49)
- [ok] sig-skipped: the same call with the signature byte clear reaches the price check, so no signature was read
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "fn": "mint(bytes)", "args": ["0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b"], "reverts_with": "Mismatch msg.value and price", "override": {"0x0310d51099e767c737720b3a03cbfe2df590560d": {"stateDiff": {"0x83978b4c69c48dd978ab43fe30f077615294f938fb7f936d9eb340e51ea7db3d": "0x0000000000000000000000000000000000000000000000000000000077359400", "0x83978b4c69c48dd978ab43fe30f077615294f938fb7f936d9eb340e51ea7db42": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c4d)
- [ok] phase2-end: the owner can move the last phase's end into the future, reopening it
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "data": "0x5ef3b31f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000077359400", "from": "0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f", "is": "0x"}
    found: 0x
- [ok] phase0-end: phase 0's end cannot pass phase 1's start, so phase 0 can never reopen
    {"call": "0x0310d51099e767c737720b3a03cbfe2df590560d", "data": "0x5ef3b31f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400", "from": "0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f", "reverts_with": "Invalid timestamp between the phase"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid timestamp between the phase', 'data': '0x08c379a00000000000000000000000000000000000000000000000000)
