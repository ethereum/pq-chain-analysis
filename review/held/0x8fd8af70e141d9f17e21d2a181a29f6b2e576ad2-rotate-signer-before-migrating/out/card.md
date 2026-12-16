[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
DHPTSwap: no oracle set; replace a later key before that account takes real code

Contract: DHPTSwap 0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#code)

Why this severity: Uninitialized and dormant; once set up, an oracle key whose account takes real code is refused until replaced.

What happens: DHPTSwap oracle trades accept ECDSA signatures from a stored oracle key the owner can replace. It is uninitialized: owner and oracle are unset, the oracle switches are off; anyone can call initialize. An oracle account with real code stops recovering until replaced; an EIP-7702 delegation works.

What the team can do: Call initialize, then replace the oracle key with setOracle before the oracle account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#code) recovers each oracle signature with ECDSA and accepts only the stored oracle key, with no ERC-1271 path.
- [setOracle](https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#code) is onlyOwner and replaces the oracle key; initialize is public and the contract was never initialized.
- At the block the [contract](https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#readContract) reports owner and oracle zero and both oracle switches false, and initialize succeeds from any caller.
