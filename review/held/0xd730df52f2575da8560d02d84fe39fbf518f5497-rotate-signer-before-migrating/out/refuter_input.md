# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bridge relayers must be replaced before their accounts move to real code

Contract: unnamed 0xd730df52f2575da8560d02d84fe39fbf518f5497
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 24 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xd730df52f2575da8560d02d84fe39fbf518f5497#code)

Why this severity: Breaks only if relayers move their accounts to real code; the admin can replace relayers first.

What happens: The bridge accepts a batch payout only when enough of its relayers sign it with ECDSA; at the block it is not paused and needs 3 of its 4 relayers. A relayer whose account takes real code stops counting until the admin replaces it; an EIP-7702 delegation keeps working.

What the team can do: Replace a relayer with addRelayer and removeRelayer before that relayer's account takes real code.

Evidence:
- The [implementation's bytecode](https://etherscan.io/address/0x587507a6560620bf18f36ea2e2a5bd2914d03459#code) recovers each signature with ecrecover, counts stored relayers, reverts below the quorum.
- The bridge's [admin](https://etherscan.io/address/0x5d70e4dba834f82aa02258a28843eb1c9d5b394f), a contract, adds and removes relayers and sets the quorum (3 or more); the bridge is unpaused.

# Sentences of What happens

- what-1: The bridge accepts a batch payout only when enough of its relayers sign it with ECDSA; at the block it is not paused and needs 3 of its 4 relayers.  (checks: recover, isrelayer, quorum-check, safe-call, paused-guard, paused, quorum, relayers)
- what-2: A relayer whose account takes real code stops counting until the admin replaces it; an EIP-7702 delegation keeps working.  (checks: zeroed, isrelayer, no1271, no1271-shifted, add-admin, rem-admin, admin)

# Other parts and their checks

- evidence-1: checks recover, siglen, isrelayer, quorum-check
- evidence-2: checks add-admin, rem-admin, setq-admin, setq-min, admin, paused
- justification: checks recover, isrelayer, add-admin, rem-admin, admin
- action: checks add-admin, rem-admin, sel-add, sel-remove, admin, admin-code
- whose (users): checks safe-call, safe
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] recover: the signature is recovered by a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 9,334 bytes
- [ok] siglen: the recovery takes only 65-byte ECDSA signatures
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "5b600082516041146117aa57"}
    found: present in 9,334 bytes
- [ok] zeroed: the output word is set to zero before the recovery, so an empty answer reads as address(0)
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "6040805160008152"}
    found: present in 9,334 bytes
- [ok] isrelayer: each signature is recovered and kept only if the signer is in the stored relayer set
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "600061124d86838151811061123f5761123f612192565b602002602001015186611761565b905061125881610914565b61126257"}
    found: present in 9,334 bytes
- [ok] quorum-check: the batch reverts unless the counted relayers reach the quorum in slot 5
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "5b5060055482101561134c57"}
    found: present in 9,334 bytes
- [ok] paused-guard: executeTransfer first reverts when the paused flag in slot 3 is set
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "5b60035460ff161561059057"}
    found: present in 9,334 bytes
- [ok] safe-call: each transfer is paid by calling transfer(token, amount, recipient) on the safe stored in slot 0x10
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "6010546001600160a01b031663dbba0f01"}
    found: present in 9,334 bytes
- [ok] add-admin: addRelayer requires the caller to be the admin stored in slot 0
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "5b33610f256000546001600160a01b031690565b6001600160a01b031614610f4b57"}
    found: present in 9,334 bytes
- [ok] rem-admin: removeRelayer requires the caller to be the admin stored in slot 0
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "5b336109d56000546001600160a01b031690565b6001600160a01b03161461053e57"}
    found: present in 9,334 bytes
- [ok] setq-admin: setQuorum requires the caller to be the admin stored in slot 0
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "5b33610d976000546001600160a01b031690565b6001600160a01b031614610dbd57"}
    found: present in 9,334 bytes
- [ok] setq-min: setQuorum refuses a quorum below 3
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "5b6003811015610e035760"}
    found: present in 9,334 bytes
- [ok] no1271: the ERC-1271 selector is not in the code: a relayer with code is never asked
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "1626ba7e", "absent": true}
    found: absent in 9,334 bytes
- [ok] no1271-shifted: nor its shifted form
    {"bytecode": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "has": "0b135d3f", "absent": true}
    found: absent in 9,334 bytes
- [ok] sel-exec: the signed payout function
    {"selector": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "fn": "executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])"}
    found: 0x51db0518 present
- [ok] sel-add: the admin's function that adds a relayer
    {"selector": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "fn": "addRelayer(address)"}
    found: 0xdd39f00d present
- [ok] sel-remove: the admin's function that removes a relayer
    {"selector": "0x587507a6560620bf18f36ea2e2a5bd2914d03459", "fn": "removeRelayer(address)"}
    found: 0x60f0a5ac present
- [ok] paused: the bridge is not paused at the block
    {"call": "0xd730df52f2575da8560d02d84fe39fbf518f5497", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] quorum: a batch needs 3 relayer signatures
    {"call": "0xd730df52f2575da8560d02d84fe39fbf518f5497", "fn": "quorum()(uint256)", "is": 3}
    found: 3
- [ok] relayers: the stored relayer set has 4 members
    {"call": "0xd730df52f2575da8560d02d84fe39fbf518f5497", "fn": "getRelayers()(address[])", "is": ["0x9dc2c2cf86036fc88410aeb85021ece23dfd568b", "0xe8f7b14669cd243b6907096c577aed13c2416c5c", "0x9dee4e0de416a1c1c7fe4f1727fcc554800deeb6", "0xadb54b05d14f4df490fe46ad668b4fd0df4f3d04"]}
    found: ('0x9dc2c2cf86036fc88410aeb85021ece23dfd568b', '0xe8f7b14669cd243b6907096c577aed13c2416c5c', '0x9dee4e0de416a1c1c7fe4f1727fcc554800deeb6', '0xadb54b05d14f4df490fe46ad668b4fd0df4f3d04')
- [ok] admin: the admin that can add and remove relayers is 0x5d70...394f
    {"call": "0xd730df52f2575da8560d02d84fe39fbf518f5497", "fn": "admin()(address)", "is": "0x5d70e4dba834f82aa02258a28843eb1c9d5b394f"}
    found: 0x5d70e4dba834f82aa02258a28843eb1c9d5b394f
- [ok] admin-code: the admin is a 9,663-byte contract
    {"code": "0x5d70e4dba834f82aa02258a28843eb1c9d5b394f", "is": "contract", "bytes": 9663}
    found: contract, 9,663 bytes
- [ok] safe: the safe the bridge pays transfers from
    {"storage": "0xd730df52f2575da8560d02d84fe39fbf518f5497", "slot": "0x10", "is": "0x000000000000000000000000e617e604db5ef0018b11b25fdf6d62234e974b39"}
    found: 0x000000000000000000000000e617e604db5ef0018b11b25fdf6d62234e974b39
