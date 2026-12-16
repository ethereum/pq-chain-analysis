[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
AuraClaims voucher signer must be replaced before its account takes real code

Contract: AuraClaims 0x90e2dc436fb959f100876e745b0a9ea478bbc64a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x90e2dc436fb959f100876e745b0a9ea478bbc64a#code)

Why this severity: Works until the signer's account takes real code; the owner can replace the stored key first.

What happens: AuraClaims pays AURA to the wallet named in a voucher signed by its stored signer key. claim recovers the signer with ECDSA and compares it with that key. If the signer's account takes real code, claims revert until the owner sets a new signer. It holds 501.7 million AURA and has paid no claims.

What the team can do: Set a new voucher signer with setSigner before the current signer's account takes real code; an EIP-7702 delegation still works.

Evidence:
- [claim](https://etherscan.io/address/0x90e2dc436fb959f100876e745b0a9ea478bbc64a#code) recovers each voucher's signer with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x90e2dc436fb959f100876e745b0a9ea478bbc64a#code) lets the owner replace the stored signer; the owner is an account without code that has sent transactions.
- The contract holds 501,723,258.44 [AURA](https://etherscan.io/address/0xd36fdadd0a665da51af215e58abb852e976aed4f#readContract) and totalRedeemed reads 0.
