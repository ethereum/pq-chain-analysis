[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ArtToken's admin signer must be replaced before it takes real code

Contract: ArtToken 0x2a87f19dc4ff1633691813cca5b04690c3c22862
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2a87f19dc4ff1633691813cca5b04690c3c22862#code)

Why this severity: The admin key is unset; once set, that signer moving to real code stops buy, and the main account can replace it.

What happens: ArtToken's buy takes an ECDSA signature from its stored admin key. At the block the key is unset, so buy reverts; the contract is uninitialized and no NFT has been minted. The main account, a 2-of-3 Safe, can set it; a signer whose account takes real code stops working until replaced.

What the team can do: Replace the admin signer with transferUniqueRole before that signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x2a87f19dc4ff1633691813cca5b04690c3c22862#code) recovers the permit signature with ECDSA and requires it to equal the stored ADMIN_ROLE account.
- [RoleSystem](https://etherscan.io/address/0x2a87f19dc4ff1633691813cca5b04690c3c22862#code) leaves ADMIN_ROLE unset at the block; only MAIN, a 2-of-3 Safe, can set it with transferUniqueRole.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) stops a signature from an account with real code from recovering; an EIP-7702 delegation still recovers.
