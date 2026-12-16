[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
DHPTSwap oracle signatures stop working if the oracle takes real code

Contract: DHPTSwap 0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#code)

Why this severity: The oracle's signatures stop if its account takes real code, and the owner can replace the key first.

What happens: DHPTSwap's oracle trades accept a price signed by the oracle key stored in the contract. The oracle key is unset and both oracle switches are off; the owner can set a key and enable them. If the oracle account takes real code its signatures stop recovering; an EIP-7702 delegation still works.

What the team can do: Set a new oracle key with setOracle before the oracle account takes real code; keep oracle trades off until then.

Evidence:
- The [verified source](https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#code) recovers each oracle price signature with ECDSA and accepts only the stored oracle key.
- [setOracle](https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#code) lets the owner, an account without code that sends transactions, set a new oracle key.
- The [oracle key](https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#readContract) is unset and both oracle switches read false.
