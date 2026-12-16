[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FOTS presale signer must rotate before its account takes real code

Contract: FOTS 0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the live owner can replace the signer first.

What happens: Presale mints need an ECDSA signature from one stored whitelist signer. If the signer's account takes real code, presale mints revert until the owner replaces the signer; an EIP-7702 delegation still works. The presale ended in April 2022; the public sale is active and the owner can reopen it.

What the team can do: Replace the whitelist signer with setWhitelistSigner before the signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a#code) checks each presale mint's signature with ECDSA against the stored whitelist signer, so presale buyers rely on that key.
- `setWhitelistSigner` is restricted to [the owner](https://etherscan.io/address/0xa737af60b85342fd850b6bd58d1206c44d85a101), a live account with no code, so the signer can be replaced.
- The presale window ended in April 2022 and the public sale is [active](https://etherscan.io/address/0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a#code); the owner can set a new presale window.
