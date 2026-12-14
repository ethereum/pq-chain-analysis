# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Mock USDC permit stops working for holders whose accounts take real code

Contract: unnamed 0x36d0dff9b1c119b9489947bf12306c689d3fc3b2
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x36d0dff9b1c119b9489947bf12306c689d3fc3b2#code)

Why this severity: Permit needs the holder's ECDSA signature; a holder with real code can still approve by a direct call.

What happens: Mock USDC lets a holder approve a spender by signed permit or by a direct approve call. Permit accepts only an ECDSA signature by the holder's key and never asks the account. It is live and was used in February 2026. Holders whose accounts take real code lose permit; an EIP-7702 delegation keeps it.

What the team can do: Tell holders to approve spenders by a direct approve call, not a permit signature, once their accounts take real code.

Evidence:
- The [code](https://etherscan.io/address/0x36d0dff9b1c119b9489947bf12306c689d3fc3b2#code) calls the ecrecover precompile and rejects a permit whose recovered signer is not the named holder.
- [A permit](https://etherscan.io/tx/0x4bd0b5f7e041bb6029872c04cee3ade40814498451dc4808d0bca898428e9651) set an allowance for a holder in a transaction another account sent.

# Sentences of What happens

- what-1: Mock USDC lets a holder approve a spender by signed permit or by a direct approve call.  (checks: name, permit-sel, approve)
- what-2: Permit accepts only an ECDSA signature by the holder's key and never asks the account.  (checks: ecrec, good-permit, bad-permit, no-1271)
- what-3: It is live and was used in February 2026.  (checks: good-permit, used-log, used-tx)
- what-4: Holders whose accounts take real code lose permit; an EIP-7702 delegation keeps it.  (checks: ecrec, no-1271)

# Other parts and their checks

- evidence-1: checks ecrec, bad-permit
- evidence-2: checks used-tx, used-log
- justification: checks bad-permit, no-1271, approve
- action: checks approve, bad-permit
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] code: the address holds 3,310 bytes of contract code
    {"code": "0x36d0dff9b1c119b9489947bf12306c689d3fc3b2", "is": "contract", "bytes": 3310}
    found: contract, 3,310 bytes
- [ok] name: the token names itself Mock USDC
    {"call": "0x36d0dff9b1c119b9489947bf12306c689d3fc3b2", "fn": "name()(string)", "is": "Mock USDC"}
    found: Mock USDC
- [ok] permit-sel: the code has a permit function
    {"selector": "0x36d0dff9b1c119b9489947bf12306c689d3fc3b2", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] ecrec: the code calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0x36d0dff9b1c119b9489947bf12306c689d3fc3b2", "has": "60015afa"}
    found: present in 3,310 bytes
- [ok] good-permit: a permit signed by the owner's own ECDSA key passes at the block
    {"call": "0x36d0dff9b1c119b9489947bf12306c689d3fc3b2", "data": "0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cf41b54da44788604e7c82fc8bd101eb6da06b1354bc386aa68ce9fcad718221c706f522e76dc56164603d773516abffe292f9340f00950225fb7abfb3caaf0e6", "is": "0x"}
    found: 0x
- [ok] bad-permit: the same signature for another owner reverts with ERC2612InvalidSigner: the recovered key must be the owner
    {"call": "0x36d0dff9b1c119b9489947bf12306c689d3fc3b2", "data": "0xd505accf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cf41b54da44788604e7c82fc8bd101eb6da06b1354bc386aa68ce9fcad718221c706f522e76dc56164603d773516abffe292f9340f00950225fb7abfb3caaf0e6", "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e4600000000000000000000000027c46b7232df25be8d405b45231d5b16dbf0ca820000000000000000000000)
- [ok] no-1271: the code never asks an account through ERC-1271 isValidSignature
    {"bytecode": "0x36d0dff9b1c119b9489947bf12306c689d3fc3b2", "has": "1626ba7e", "absent": true}
    found: absent in 3,310 bytes
- [ok] approve: approve sets an allowance by a direct call from the holder, with no signature
    {"call": "0x36d0dff9b1c119b9489947bf12306c689d3fc3b2", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000dEaD", "1000"], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "is": true}
    found: True
- [ok] used-tx: a transaction sent to another contract, not by the holder, succeeded in February 2026
    {"tx": "0x4bd0b5f7e041bb6029872c04cee3ade40814498451dc4808d0bca898428e9651", "to": "0x602b243a637f192ee32d4bd50105bcffd7473ddb", "ok": true}
    found: block 24,371,675, to 0x602b243a637f192ee32d4bd50105bcffd7473ddb, succeeded
- [ok] used-log: the token logged an Approval from holder 0xbd40…ae5e to that contract, which the holder did not call
    {"logs": "0x36d0dff9b1c119b9489947bf12306c689d3fc3b2", "topic": "0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925", "from": 24371675, "to": 24371675, "topics": ["0x000000000000000000000000bd4030dffd8f4742267f0e7b279ca5648c46ae5e"], "has": "602b243a637f192ee32d4bd50105bcffd7473ddb"}
    found: 1 logs in blocks 24,371,675 to 24,371,675, the last in block 24,371,675
