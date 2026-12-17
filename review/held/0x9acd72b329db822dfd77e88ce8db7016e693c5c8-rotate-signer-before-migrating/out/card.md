[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Metaseed whitelist minting fails once its signer's account takes real code

Contract: Metaseed 0x9acd72b329db822dfd77e88ce8db7016e693c5c8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8#code)

Why this severity: Whitelist minting stops once the signer's account takes real code; the admin can replace the signer first.

What happens: Whitelist minting compares a recovered signature over the caller and amount with a stored signer. The whitelist phase is open, and the admin can replace the signer with setSigner. If the signer's account takes real code, the signature recovers no address and whitelist mints fail until replaced.

What the team can do: Call setSigner to replace the whitelist signer with a key whose account has not taken real code before the signer's account does.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8#code) recovers an ECDSA signature over the caller and allowed amount and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8#code) lets the admin replace the signer; the admin account holds no code and has sent transactions.
- The whitelist phase is open at this block and the signer account holds no code, as [the contract](https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8) shows.
