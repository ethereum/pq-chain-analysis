# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ghost mint signers must be replaced before they move to real code

Contract: unnamed 0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0#code)

Why this severity: Works until a listed signer moves to real code; the owner can then add a new signer key.

What happens: Ghost mints a token to the caller only with an ECDSA signature from an address on its signer list. Minting is paused at this block; its owner can resume it. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addSigner and remove the old one before moving any signer's account to real code.

Evidence:
- [mint](https://etherscan.io/address/0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0#code) refuses a signature that does not recover a listed signer, and the code has no ERC-1271 path.
- Minting is [paused](https://etherscan.io/address/0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0#readProxyContract); the owner, an externally owned account, can unpause it and add or remove signers.

# Sentences of What happens

- what-1: Ghost mints a token to the caller only with an ECDSA signature from an address on its signer list. Minting is paused at this block; its owner can resume it.  (checks: mint-ok, mint-bad, paused, mint-paused, unpause-owner)
- what-2: A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.  (checks: mint-bad, no1271)

# Other parts and their checks

- evidence-1: checks mint-bad, mint-ok, no1271, allgas
- evidence-2: checks paused, unpause-owner, add-owner, add-other, owner, owner-eoa, owner-nonce
- justification: checks mint-ok, add-owner, remove-owner
- action: checks add-owner, remove-owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] paused: minting is paused at the block
    {"call": "0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0", "fn": "paused()(bool)", "is": true}
    found: True
- [ok] owner: the owner at the block
    {"call": "0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0", "fn": "owner()(address)", "is": "0x2aA1EcCb2dcB0c1fFD44aBc6C92FCDD4d26Fdc10"}
    found: 0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10
- [ok] owner-eoa: the owner is an externally owned account
    {"code": "0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent transactions
    {"nonce": "0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10", "min": 15}
    found: 15
- [ok] unpause-owner: the owner can unpause
    {"call": "0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0", "from": "0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10", "data": "0x3f4ba83a", "is": "0x"}
    found: 0x
- [ok] add-owner: the owner can add a signer
    {"call": "0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0", "from": "0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10", "data": "0xeb12d61e00000000000000000000000000000000000000000000000000000000000a11ce", "is": "0x"}
    found: 0x
- [ok] remove-owner: the owner can remove a signer
    {"call": "0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0", "from": "0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10", "data": "0x0e316ab700000000000000000000000000000000000000000000000000000000000a11ce", "is": "0x"}
    found: 0x
- [ok] add-other: no one else can add a signer
    {"call": "0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0", "from": "0x00000000000000000000000000000000000a11ce", "data": "0xeb12d61e00000000000000000000000000000000000000000000000000000000000a11ce", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] mint-paused: mint is closed by the pause at the block
    {"call": "0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0", "from": "0x00000000000000000000000000000000000a11ce", "data": "0xdb7fd408000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041aee066351ee86d9bed3753c9277cffc14bff9e766529701c89b56ed5218844b94bf60717f32c2f7f3af54e1985816876ef1d1236e0f3f1bc541bea9939cc8f701c00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Pausable: paused"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Pausable: paused', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000)
- [ok] mint-ok: with the pause lifted and the test key listed, mint accepts that key's ECDSA signature
    {"call": "0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0", "from": "0x00000000000000000000000000000000000a11ce", "data": "0xdb7fd408000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041aee066351ee86d9bed3753c9277cffc14bff9e766529701c89b56ed5218844b94bf60717f32c2f7f3af54e1985816876ef1d1236e0f3f1bc541bea9939cc8f701c00000000000000000000000000000000000000000000000000000000000000", "override": {"0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000097": "0x0000000000000000000000000000000000000000000000000000000000000000", "0x02b6c18c7f5b944be16940a7a42f031f3312149abb4be3a87879d94fdedd8a7c": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "is": "0x"}
    found: 0x
- [ok] mint-bad: with the pause lifted, the same signature from an unlisted key is refused
    {"call": "0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0", "from": "0x00000000000000000000000000000000000a11ce", "data": "0xdb7fd408000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041aee066351ee86d9bed3753c9277cffc14bff9e766529701c89b56ed5218844b94bf60717f32c2f7f3af54e1985816876ef1d1236e0f3f1bc541bea9939cc8f701c00000000000000000000000000000000000000000000000000000000000000", "override": {"0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000097": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}, "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] no1271: the code never asks a signer through ERC-1271
    {"selector": "0x17dfb09194ab77dcf318839cfdd01f587a73a77e", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] allgas: the recovery STATICCALL forwards all gas
    {"bytecode": "0x17dfb09194ab77dcf318839cfdd01f587a73a77e", "has": "5afa"}
    found: present in 16,583 bytes
