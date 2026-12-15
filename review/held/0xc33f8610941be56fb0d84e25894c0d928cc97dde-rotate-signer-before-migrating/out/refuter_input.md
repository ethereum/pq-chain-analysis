# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Market's indexer keys must be replaced before they move to real code

Contract: unnamed 0xc33f8610941be56fb0d84e25894c0d928cc97dde
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xc33f8610941be56fb0d84e25894c0d928cc97dde#code)

Why this severity: Works until an indexer account moves to real code; the admin can grant the role to a new key first.

What happens: Its bulk withdraw and bulk transfer of escrowed items need a signature from a key that holds its indexer role. Two keys hold that role. If one moves its account to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

What the team can do: Grant the indexer role to a new key and revoke the old one before an indexer account moves to real code.

Evidence:
- The [implementation's bytecode](https://etherscan.io/address/0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4#code) recovers the signer and requires that it hold the indexer role, else it reverts.
- Through the [proxy](https://etherscan.io/address/0xc33f8610941be56fb0d84e25894c0d928cc97dde#readProxyContract), two keys hold the indexer role and one admin key can grant and revoke it.

# Sentences of What happens

- what-1: Its bulk withdraw and bulk transfer of escrowed items need a signature from a key that holds its indexer role.  (checks: wd, tr, role, wrongsig)
- what-2: Two keys hold that role. If one moves its account to real code, its signatures stop counting; an EIP-7702 delegation keeps working.  (checks: count, indexer0, indexer1, code0, code1)

# Other parts and their checks

- evidence-1: checks role, wrongsig, gas
- evidence-2: checks count, indexer0, indexer1, admin0, roleadmin
- justification: checks role, indexer0, indexer1, admin0, grant, revoke
- action: checks grant, revoke, roleadmin, admin0, adminnonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] wd: the implementation has bulkWithdrawItems, which takes the item data and a signature (deadline, v, r, s)
    {"selector": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "bulkWithdrawItems((address,address,uint256[]),(uint256,uint8,bytes32,bytes32))"}
    found: 0xeaa2fcda present
- [ok] tr: the implementation has bulkTransferItems, which takes the item data and a signature (deadline, v, r, s)
    {"selector": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "bulkTransferItems((address,address,uint256[]),(uint256,uint8,bytes32,bytes32))"}
    found: 0xf28396cf present
- [ok] role: the recovered address is looked up in the role keccak256('INDEXER_ROLE')
    {"bytecode": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "has": "7f6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad8361086e56"}
    found: present in 6,860 bytes
- [ok] wrongsig: the code reverts with 'EM: wrong sig' when the recovered address lacks the role
    {"bytecode": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "has": "454d3a2077726f6e6720736967"}
    found: present in 6,860 bytes
- [ok] gas: the one STATICCALL forwards all remaining gas
    {"bytecode": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "has": "855afa"}
    found: present in 6,860 bytes
- [ok] count: two keys hold the indexer role through the proxy
    {"call": "0xc33f8610941be56fb0d84e25894c0d928cc97dde", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad"], "is": "2"}
    found: 2
- [ok] indexer0: the first indexer key
    {"call": "0xc33f8610941be56fb0d84e25894c0d928cc97dde", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad", "0"], "is": "0x5dEa8369776d279bB812C93C3b095Cf593724069"}
    found: 0x5dea8369776d279bb812c93c3b095cf593724069
- [ok] indexer1: the second indexer key
    {"call": "0xc33f8610941be56fb0d84e25894c0d928cc97dde", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad", "1"], "is": "0x818D4B7eFDf9fE70E2eD69084B4a0dDeDb8818A2"}
    found: 0x818d4b7efdf9fe70e2ed69084b4a0ddedb8818a2
- [ok] code0: the first indexer has no code
    {"code": "0x5dea8369776d279bb812c93c3b095cf593724069", "is": "empty"}
    found: empty, 0 bytes
- [ok] code1: the second indexer has no code
    {"code": "0x818d4b7efdf9fe70e2ed69084b4a0ddedb8818a2", "is": "empty"}
    found: empty, 0 bytes
- [ok] roleadmin: the indexer role is managed by the default admin role
    {"call": "0xc33f8610941be56fb0d84e25894c0d928cc97dde", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin0: the default admin role is held by this account
    {"call": "0xc33f8610941be56fb0d84e25894c0d928cc97dde", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0"], "is": "0x92545Caf654109b354ff5BcC7b5a4343f77BF269"}
    found: 0x92545caf654109b354ff5bcc7b5a4343f77bf269
- [ok] adminnonce: the admin account has sent 390 transactions, so it is live
    {"nonce": "0x92545caf654109b354ff5bcc7b5a4343f77bf269", "is": 390}
    found: 390
- [ok] grant: the role admin can grant the indexer role to a new key
    {"selector": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "grantRole(bytes32,address)"}
    found: 0x2f2ff15d present
- [ok] revoke: the role admin can revoke an old indexer key
    {"selector": "0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4", "fn": "revokeRole(bytes32,address)"}
    found: 0xd547741f present
