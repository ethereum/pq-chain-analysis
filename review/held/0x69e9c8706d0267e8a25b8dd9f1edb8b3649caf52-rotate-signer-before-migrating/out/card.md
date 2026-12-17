[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed transfer entry checks the signature against the token owner

Contract: unnamed 0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 3 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52#code)

Why this severity: Owner key's signature passes the signed entry, another key's reverts; the owner's direct transferFrom returns.

What happens: The entry with selector 0x38dbaf31 compares the recovered address with the owner of token 1: the owner key's signature passes, another key's reverts. The owner's direct transferFrom call returns; a stranger's reverts.

What the team can do: (left empty)

Evidence:
- [The code at this address](https://etherscan.io/address/0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52#code) has the entry with selector 0x38dbaf31 and the owner of token 1 in a storage slot.
