# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Prover set refuses prover keys whose accounts move to real code

Contract: unnamed 0xecec5421a81dec20e32494d0b47a8509dd7e90cf
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xecec5421a81dec20e32494d0b47a8509dd7e90cf#code)

Why this severity: Breaks only if a listed prover moves its account to real code; the admin can enable a new prover key first.

What happens: It answers ERC-1271 for ECDSA signatures from its prover list; a key whose account has real code stops counting; EIP-7702 delegations work. Its admin is a listed prover. Dormant: the Taiko inbox it resolves asks no ERC-1271; its owner can upgrade it, and the proxy owner can upgrade this contract.

What the team can do: Enable a new prover key with enableProver from the admin account, and disable the old one, before a prover's account moves to real code.

Evidence:
- The [implementation](https://etherscan.io/address/0x92151948e0e024a626bfb9219763e9906d32d3aa#code) recovers the signer with ECDSA and accepts a hash only from a key on its prover list.
- Only the [admin](https://etherscan.io/address/0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09), an account without code, can call enableProver; it is a listed prover and the owner who can upgrade.
- The inbox it resolves has no ERC-1271 selector; its [owner](https://etherscan.io/address/0x75ba76403b13b26ad1bec70d6ee937314eeacd0a), a contract, can upgrade the inbox.

# Sentences of What happens

- what-1: It answers ERC-1271 for ECDSA signatures from its prover list; a key whose account has real code stops counting; EIP-7702 delegations work.  (checks: sel-1271, ecrecover, secp, slot-read, recover-off, recover-on, recover-wrong)
- what-2: Its admin is a listed prover.  (checks: admin, isprover-admin)
- what-3: Dormant: the Taiko inbox it resolves asks no ERC-1271; its owner can upgrade it, and the proxy owner can upgrade this contract.  (checks: resolve, inbox-impl, inbox-no1271, inbox-owner, inbox-owner-code, inbox-upgrade-ok, owner, proxiable, upgrade-ok)

# Other parts and their checks

- evidence-1: checks sel-1271, ecrecover, secp, slot-read, recover-off, recover-on, recover-wrong
- evidence-2: checks admin, admin-code, admin-nonce, isprover-admin, enable-admin, enable-random, sel-enable, owner, proxiable, upgrade-ok, upgrade-random
- evidence-3: checks resolve, inbox-impl, inbox-no1271, inbox-owner, inbox-owner-code, inbox-owner-impl, inbox-upgrade-sel, inbox-proxiable, inbox-upgrade-ok, inbox-upgrade-random
- justification: checks isprover-admin, recover-on, sel-enable, enable-admin, admin, admin-code
- action: checks sel-enable, enable-admin, enable-random, admin, admin-code, admin-nonce, isprover-admin
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] impl-slot: the proxy's EIP-1967 implementation slot points to 0x9215...
    {"storage": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000092151948e0e024a626bfb9219763e9906d32d3aa"}
    found: 0x00000000000000000000000092151948e0e024a626bfb9219763e9906d32d3aa
- [ok] sel-1271: the implementation has an ERC-1271 isValidSignature function
    {"selector": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] sel-enable: the implementation has an enableProver function
    {"selector": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "enableProver(address,bool)"}
    found: 0xcb4cd0a4 present
- [ok] sel-isprover: the implementation has an isProver function
    {"selector": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "isProver(address)"}
    found: 0x0a245924 present
- [ok] sel-upgrade: the implementation has a UUPS upgradeTo function
    {"selector": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "upgradeTo(address)"}
    found: 0x3659cfe6 present
- [ok] ecrecover: the signature check calls the ecrecover precompile with GAS, so it forwards all gas
    {"bytecode": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 13,432 bytes
- [ok] secp: the recovery enforces the secp256k1 half-order bound of ECDSA
    {"bytecode": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "has": "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"}
    found: present in 13,432 bytes
- [ok] slot-read: isValidSignature reads the slot-251 prover mapping for the recovered address
    {"bytecode": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "has": "6001600160a01b038216600090815260fb602052604090205460ff16"}
    found: present in 13,432 bytes
- [ok] enable-write: enableProver rewrites the low byte of the slot-251 prover mapping
    {"bytecode": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "has": "805460ff1916851515908117909155"}
    found: present in 13,432 bytes
- [ok] recover-off: a signature by key 1, not on the prover list, is refused
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x1111111111111111111111111111111111111111111111111111111111111111", "0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c"], "is": "0x00000000"}
    found: 0x00000000
- [ok] recover-on: with key 1 set in the prover mapping, the same signature is accepted
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x1111111111111111111111111111111111111111111111111111111111111111", "0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c"], "override": {"0xecec5421a81dec20e32494d0b47a8509dd7e90cf": {"stateDiff": {"0xbb5d9e14ba567a82dd9e66ab4584e5281084219f29667eee81f5cb927214c5c2": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "is": "0x1626ba7e"}
    found: 0x1626ba7e
- [ok] recover-wrong: with key 1 enabled, a signature by another key is refused
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x1111111111111111111111111111111111111111111111111111111111111111", "0x144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c"], "override": {"0xecec5421a81dec20e32494d0b47a8509dd7e90cf": {"stateDiff": {"0xbb5d9e14ba567a82dd9e66ab4584e5281084219f29667eee81f5cb927214c5c2": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "is": "0x00000000"}
    found: 0x00000000
- [ok] isprover-admin: the admin is an enabled prover at the block
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "isProver(address)(bool)", "args": ["0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09"], "is": true}
    found: True
- [ok] admin: the admin at the block
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "admin()(address)", "is": "0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09"}
    found: 0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09
- [ok] owner: the owner at the block
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "owner()(address)", "is": "0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09"}
    found: 0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09
- [ok] paused: the contract is not paused at the block
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] admin-code: the admin is an account without code
    {"code": "0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-nonce: the admin key is live, with 53,343 transactions sent
    {"nonce": "0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09", "is": 53343}
    found: 53343
- [ok] enable-admin: the admin can call enableProver at the block
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "data": "0xcb4cd0a40000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001", "from": "0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09", "is": "0x"}
    found: 0x
- [ok] enable-random: another account cannot call enableProver
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "data": "0xcb4cd0a40000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001", "from": "0x1111111111111111111111111111111111111111", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] resolve: the contract resolves the name taiko to the inbox 0x06a9...
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "resolve(bytes32,bool)(address)", "args": ["0x7461696b6f000000000000000000000000000000000000000000000000000000", true], "is": "0x06a9ab27c7e2255df1815e6cc0168d7755feb19a"}
    found: 0x06a9ab27c7e2255df1815e6cc0168d7755feb19a
- [ok] addr-mgr: the contract resolves names through 0x579f...
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "fn": "addressManager()(address)", "is": "0x579f40d0be111b823962043702cabe6aaa290780"}
    found: 0x579f40d0be111b823962043702cabe6aaa290780
- [ok] inbox-impl: the inbox runs implementation 0x38dd...
    {"storage": "0x06a9ab27c7e2255df1815e6cc0168d7755feb19a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187"}
    found: 0x00000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187
- [ok] inbox-no1271: the inbox implementation has no ERC-1271 selector
    {"selector": "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] inbox-no-propose: the inbox implementation has no proposeBlock
    {"selector": "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "fn": "proposeBlock(bytes,bytes)", "absent": true}
    found: 0xef16e845 absent
- [ok] inbox-no-proposev2: the inbox implementation has no proposeBlockV2
    {"selector": "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "fn": "proposeBlockV2(bytes,bytes)", "absent": true}
    found: 0x648885fb absent
- [ok] inbox-no-proposesv2: the inbox implementation has no proposeBlocksV2
    {"selector": "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "fn": "proposeBlocksV2(bytes[],bytes[])", "absent": true}
    found: 0x0c8f4a10 absent
- [ok] inbox-no-prove: the inbox implementation has no proveBlock
    {"selector": "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "fn": "proveBlock(uint64,bytes)", "absent": true}
    found: 0x10d008bd absent
- [ok] inbox-no-proves: the inbox implementation has no proveBlocks
    {"selector": "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "fn": "proveBlocks(uint64[],bytes[],bytes)", "absent": true}
    found: 0x440b6e18 absent
- [ok] proxiable: proxiableUUID returns the EIP-1967 slot, so the implementation is UUPS
    {"call": "0x92151948e0e024a626bfb9219763e9906d32d3aa", "fn": "proxiableUUID()(bytes32)", "is": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
- [ok] upgrade-ok: the owner can upgrade the implementation at the block
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "data": "0x3659cfe600000000000000000000000092151948e0e024a626bfb9219763e9906d32d3aa", "from": "0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09", "is": "0x"}
    found: 0x
- [ok] upgrade-random: another account cannot upgrade the implementation
    {"call": "0xecec5421a81dec20e32494d0b47a8509dd7e90cf", "data": "0x3659cfe600000000000000000000000092151948e0e024a626bfb9219763e9906d32d3aa", "from": "0x1111111111111111111111111111111111111111", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the)
- [ok] inbox-owner: the inbox's owner is 0x75ba... at the block
    {"call": "0x06a9ab27c7e2255df1815e6cc0168d7755feb19a", "fn": "owner()(address)", "is": "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"}
    found: 0x75ba76403b13b26ad1bec70d6ee937314eeacd0a
- [ok] inbox-owner-code: the inbox's owner is a contract
    {"code": "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a", "is": "contract"}
    found: contract, 170 bytes
- [ok] inbox-owner-impl: the inbox owner is a proxy running implementation 0x4347...
    {"storage": "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000004347df63bdc82b8835fc9ff47bc5a71a12cc0f06"}
    found: 0x0000000000000000000000004347df63bdc82b8835fc9ff47bc5a71a12cc0f06
- [ok] inbox-upgrade-sel: the inbox implementation has upgradeTo
    {"selector": "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "fn": "upgradeTo(address)"}
    found: 0x3659cfe6 present
- [ok] inbox-proxiable: proxiableUUID returns the EIP-1967 slot, so the inbox implementation is UUPS
    {"call": "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "fn": "proxiableUUID()(bytes32)", "is": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
- [ok] inbox-upgrade-ok: the inbox owner can upgrade the inbox at the block
    {"call": "0x06a9ab27c7e2255df1815e6cc0168d7755feb19a", "data": "0x3659cfe600000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "from": "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a", "is": "0x"}
    found: 0x
- [ok] inbox-upgrade-random: another account cannot upgrade the inbox
    {"call": "0x06a9ab27c7e2255df1815e6cc0168d7755feb19a", "data": "0x3659cfe600000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187", "from": "0x1111111111111111111111111111111111111111", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the)
