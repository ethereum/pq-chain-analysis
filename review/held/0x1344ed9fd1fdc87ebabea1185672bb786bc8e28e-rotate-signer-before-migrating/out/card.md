[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Stored signer of buyPixels must be replaced before moving to real code

Contract: PayBase 0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e#code)

Why this severity: The signer account must be replaced before it takes real code; an admin-role call replaces it.

What happens: buyPixels recovers the signer of a signature with ECDSA and reverts unless it equals the stored txSigner. The stored signer is an account without code that has sent transactions; an account moved to real code stops matching. An admin-role account can replace the signer with updateTxSigner.

What the team can do: Call updateTxSigner with a new key before moving the current signer's account to real code.

Evidence:
- [buyPixels](https://etherscan.io/address/0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e#code) recovers with ECDSA and compares the result with txSigner.
