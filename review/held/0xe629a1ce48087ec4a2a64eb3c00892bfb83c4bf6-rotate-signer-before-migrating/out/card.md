[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CH Beck NFT mint signers must rotate before their accounts take real code

Contract: TokenContract 0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6#code)

Why this severity: Signed mints stop if both signing keys move to real code; the owner can set a new admin key first.

What happens: This NFT mints a token to a caller who brings an ECDSA signature over the token id and caller. A config contract accepts the signature only if it recovers to the config's owner or its admin key. A signing key whose account takes real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Set a new admin key with setAdmin, or point the token to a new config, before a signing key's account takes real code.

Evidence:
- [mint](https://etherscan.io/address/0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6#code) recovers the signer with ECDSA and asks the config contract to validate it.
