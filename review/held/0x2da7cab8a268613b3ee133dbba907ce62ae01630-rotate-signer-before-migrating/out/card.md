[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT sale stops minting if its signer key moves to real code

Contract: NFiniTi721 0x2da7cab8a268613b3ee133dbba907ce62ae01630
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2da7cab8a268613b3ee133dbba907ce62ae01630#code)

Why this severity: Breaks only if the minting signer's account takes real code; the owner can replace that key first.

What happens: This 21-piece NFT sale mints a token only with an ECDSA signature from one stored signer key. If that key's account takes real code, minting stops; an EIP-7702 delegation keeps working. The sale is open and nothing is minted yet.

What the team can do: Replace the minting signer with updateAuthorizedSigner before that signer's account moves to real code.

Evidence:
- [mint](https://etherscan.io/address/0x2da7cab8a268613b3ee133dbba907ce62ae01630#code) requires a signature that recovers to authorizedSigner.
- [updateAuthorizedSigner](https://etherscan.io/address/0x2da7cab8a268613b3ee133dbba907ce62ae01630#code) lets the owner, a plain account, replace the signer.
