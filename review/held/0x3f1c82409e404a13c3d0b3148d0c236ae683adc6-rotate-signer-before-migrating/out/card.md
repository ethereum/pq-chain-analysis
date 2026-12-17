[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Solarr Square mints stop if the owner address comes to hold real code

Contract: SolaNFT721 0x3f1c82409e404a13c3d0b3148d0c236ae683adc6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3f1c82409e404a13c3d0b3148d0c236ae683adc6#code)

Why this severity: Nothing breaks unless the owner address takes real code, and the holder can move the key first by a direct call.

What happens: Minting a Solarr Square token needs the stored owner's signature to verify. No token has been minted. The owner account already holds an EIP-7702 delegation, which the change still recovers. If the owner address ever holds real code, minting stops until ownership moves to an ordinary account.

What the team can do: Keep ownership on accounts with no code or a delegation, so the owner's signature still recovers under the change.

Evidence:
- The [mint entry](https://etherscan.io/address/0x3f1c82409e404a13c3d0b3148d0c236ae683adc6#code) recovers the signature with ECDSA and requires it to equal the stored owner address.
- The [owner key](https://etherscan.io/address/0x3f1c82409e404a13c3d0b3148d0c236ae683adc6#code) is handed on by a direct call, and the owner account carries only an EIP-7702 delegation.
