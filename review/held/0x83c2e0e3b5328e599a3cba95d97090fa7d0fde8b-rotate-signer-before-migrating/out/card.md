[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bridge never set up; validators moving to real code could not sign

Contract: ForeignBridgeErcToNative 0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#code)

Why this severity: Breaks only if a validator moves its account to real code; the bridge has no validators set yet.

What happens: This bridge is uninitialized: no validator contract, owner or token is set; it holds no ETH. Anyone can initialize it with their own validator contract. Withdrawals then need ecrecover signatures from listed validators; a validator with real code stops counting, a 7702 delegation still works.

What the team can do: Set up the bridge with a validator contract whose validators can be replaced, before relying on it.

Evidence:
- [executeSignatures](https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#code) checks each signature with ecrecover and requires a listed validator.
- [initialize](https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#code) is callable by anyone while uninitialized and sets the validator contract and owner.
- [The bridge](https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#readContract) reports isInitialized false, and its validator contract, owner and token are zero.
