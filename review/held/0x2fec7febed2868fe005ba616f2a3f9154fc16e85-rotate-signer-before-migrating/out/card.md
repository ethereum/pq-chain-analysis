[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
EDCX NFT minting stops if its platform signer moves to real code

Contract: EDCXNFT 0x2fec7febed2868fe005ba616f2a3f9154fc16e85
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2fec7febed2868fe005ba616f2a3f9154fc16e85#code)

Why this severity: Nothing breaks unless the platform signer moves to real code, and the owner can replace that key first.

What happens: EDCX NFT mints a token to the caller only with a signature from the platform's stored signer key, recovered with ECDSA. If that key's account moves to real code, every mint fails; an EIP-7702 delegation keeps working. The owner can replace the key.

What the team can do: Replace the minting signer with setSigner before moving the signer's account to real code.

Evidence:
- [mint](https://etherscan.io/address/0x2fec7febed2868fe005ba616f2a3f9154fc16e85#code) recovers the signature with ECDSA and requires the result to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x2fec7febed2868fe005ba616f2a3f9154fc16e85#code) lets the owner, an account without code, install a new signer.
