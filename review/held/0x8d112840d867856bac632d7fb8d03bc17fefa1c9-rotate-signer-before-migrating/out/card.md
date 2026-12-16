[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Whitelist minting stops if the signer's account takes real code

Contract: HyewonNft 0x8d112840d867856bac632d7fb8d03bc17fefa1c9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x8d112840d867856bac632d7fb8d03bc17fefa1c9#code)

Why this severity: Breaks only if the signer's account takes real code, and the owner can replace the key with updateSigner first.

What happens: Whitelist minting checks an ECDSA signature against the stored signer key. It is paused, the signer is unset and its last round ended in 2022; the owner can reopen it. If the signer's account takes real code, whitelist minting reverts until the owner replaces it; an EIP-7702 delegation still works.

What the team can do: Replace the signer key with updateSigner as the contract owner before that signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8d112840d867856bac632d7fb8d03bc17fefa1c9#code) recovers whitelist signatures with ecrecover against the stored signer and reverts on a mismatch.
- `updateSigner` replaces the signer key and only the [owner](https://etherscan.io/address/0x457Cb106060EA01e996f85c1AC7e8612c74433E1) can call it.
- The [contract](https://etherscan.io/address/0x8d112840d867856bac632d7fb8d03bc17fefa1c9#code) is paused, its signer key is unset and its current round ended in 2022.
