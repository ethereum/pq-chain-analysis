# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Auth manager signers must be replaced before their accounts take real code

Contract: unnamed 0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b#code)

Why this severity: Breaks only if a listed signer's account takes real code; the governor can replace that signer first.

What happens: This auth manager accepts transferOrClaim and one other signed request only when the ECDSA signature recovers to a listed signer. Its one listed signer, 0x269bc057, has no code; if it takes real code it stops counting, while an EIP-7702 delegation keeps working. The governor can replace it.

What the team can do: Replace a listed signer with addSigner and deleteSigner before that signer's account takes real code.

Evidence:
- [Unverified bytecode](https://etherscan.io/address/0x1cd10f5b654613d48410014e946946794e865ecc#code) of the implementation: the ecrecover call, the signer-list lookup and the governor-only signer setters.
- [AddSigner](https://etherscan.io/tx/0x90b34438e8a7a3a10400615e2fa68d9f093a3a96e589e543f58013527d5707ac) lists 0x269bc057 as a signer; its entry is still set at the block.

# Sentences of What happens

- what-1: This auth manager accepts transferOrClaim and one other signed request only when the ECDSA signature recovers to a listed signer.  (checks: name, ecrecover, sel-toc, toc-site, second-site, invalid-signer)
- what-2: Its one listed signer, 0x269bc057, has no code; if it takes real code it stops counting, while an EIP-7702 delegation keeps working.  (checks: ecrecover, no-1271, signer-listed, signer-added, signer-code)
- what-3: The governor can replace it.  (checks: add-signer, delete-signer, governor, governor-eoa)

# Other parts and their checks

- evidence-1: checks ecrecover, toc-site, add-signer, delete-signer
- evidence-2: checks signer-added, signer-listed
- justification: checks ecrecover, toc-site, add-signer, delete-signer, governor, governor-eoa, signer-listed, signer-code
- action: checks add-signer, delete-signer, sel-add, sel-delete, governor, governor-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the proxy names itself Eternal Token Auth Manager (ethereum)
    {"call": "0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b", "fn": "name()(string)", "is": "Eternal Token Auth Manager (ethereum)"}
    found: Eternal Token Auth Manager (ethereum)
- [ok] ecrecover: the recovery calls precompile 1 with all gas and looks the recovered address up in mapping slot 0x38
    {"bytecode": "0x1cd10f5b654613d48410014e946946794e865ecc", "has": "60015afa156109bf57516001600160a01b031660009081526038602052604090205460ff169056"}
    found: present in 9,537 bytes
- [ok] sel-toc: the dispatcher matches selector 0x006e1093, transferOrClaim(address,uint256,uint256,uint256,address,uint256,bytes)
    {"bytecode": "0x1cd10f5b654613d48410014e946946794e865ecc", "has": "626e10931461"}
    found: present in 9,537 bytes
- [ok] toc-site: transferOrClaim calls the recovery helper and then the signer require
    {"bytecode": "0x1cd10f5b654613d48410014e946946794e865ecc", "has": "5b61233e565b61217a56"}
    found: present in 9,537 bytes
- [ok] second-site: a second function calls the same recovery helper and signer require
    {"bytecode": "0x1cd10f5b654613d48410014e946946794e865ecc", "has": "61233e565b6117209061217a56"}
    found: present in 9,537 bytes
- [ok] invalid-signer: the require reverts with NftManager: invalid signer
    {"bytecode": "0x1cd10f5b654613d48410014e946946794e865ecc", "has": "4e66744d616e616765723a20696e76616c6964207369676e6572"}
    found: present in 9,537 bytes
- [ok] no-1271: no ERC-1271 selector in the code
    {"bytecode": "0x1cd10f5b654613d48410014e946946794e865ecc", "has": "1626ba7e", "absent": true}
    found: absent in 9,537 bytes
- [ok] add-signer: addSigner reverts unless the caller is the governor in slot 0x33
    {"bytecode": "0x1cd10f5b654613d48410014e946946794e865ecc", "has": "5b6033546001600160a01b0390811633036101dc57"}
    found: present in 9,537 bytes
- [ok] delete-signer: deleteSigner clears the signer's entry in mapping slot 0x38
    {"bytecode": "0x1cd10f5b654613d48410014e946946794e865ecc", "has": "5b808252603860205260408220805460ff19169055"}
    found: present in 9,537 bytes
- [ok] sel-add: addSigner's selector is in the code
    {"selector": "0x1cd10f5b654613d48410014e946946794e865ecc", "fn": "addSigner(address)"}
    found: 0xeb12d61e present
- [ok] sel-delete: deleteSigner's selector is in the code
    {"selector": "0x1cd10f5b654613d48410014e946946794e865ecc", "fn": "deleteSigner(address)"}
    found: 0x54c4633e present
- [ok] governor: the governor is 0x78da3529
    {"call": "0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b", "fn": "governor()(address)", "is": "0x78dA352911b6Fdea29B12bd44Ff28f1d462DD925"}
    found: 0x78da352911b6fdea29b12bd44ff28f1d462dd925
- [ok] governor-eoa: the governor account has no code
    {"code": "0x78da352911b6fdea29b12bd44ff28f1d462dd925", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-listed: the signer-list entry (mapping slot 0x38) of 0x269bc057 is set
    {"storage": "0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b", "slot": "0x00afa205fa5171172d40b28e95a5933bb740d056236cd3923d94aa791d49e9c0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] signer-added: one AddSigner event names 0x269bc057
    {"logs": "0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b", "topic": "0x637c77a2d598a51d085d4a2413332c45a235a25ee855bf3dfcdc2c8fcf02860f", "from": 20089003, "to": 20090002, "count": 1, "has": "269bc057d349f9cca452a115a7dc962a3f6ef427"}
    found: 1 logs in blocks 20,089,003 to 20,090,002, the last in block 20,089,503
- [ok] signer-code: the listed signer has no code
    {"code": "0x269bc057d349f9cca452a115a7dc962a3f6ef427", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the listed signer has sent no transaction
    {"nonce": "0x269bc057d349f9cca452a115a7dc962a3f6ef427", "is": 0}
    found: 0
