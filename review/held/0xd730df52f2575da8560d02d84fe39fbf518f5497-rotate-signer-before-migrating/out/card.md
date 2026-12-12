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
