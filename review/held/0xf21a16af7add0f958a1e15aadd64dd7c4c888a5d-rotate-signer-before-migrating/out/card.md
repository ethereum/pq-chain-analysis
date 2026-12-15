[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signed JUSD mint and redeem orders stop if the trusted signer takes real code

Contract: AegisMintingJUSD 0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d#code)

Why this severity: Nothing breaks unless the trusted signer's account takes real code; the config owner can replace that key first.

What happens: This JUSD minter accepts signed mint, redeem and income orders only when ECDSA recovers its config's trusted signer. If that signer's account takes real code, new orders stop; an EIP-7702 delegation keeps working, and the config owner can replace the key. Its JUSD has no supply at the block.

What the team can do: Set a new trusted signer with setTrustedSigner on the config before the current signer's account takes real code.

Evidence:
- [OrderLib.verify](https://etherscan.io/address/0xf21a16af7add0f958a1e15aadd64dd7c4c888a5d#code) recovers the order signature with ECDSA and reverts unless it equals aegisConfig.trustedSigner().
- The [config contract](https://etherscan.io/address/0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00#code) has setTrustedSigner, which its owner, a 3-of-5 Safe, can call and anyone else cannot.
