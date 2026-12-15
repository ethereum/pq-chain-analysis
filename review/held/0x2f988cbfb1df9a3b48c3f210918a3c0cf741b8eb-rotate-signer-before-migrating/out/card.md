[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SpaceKid signed mint stops if its signer's account takes real code

Contract: SpaceKidMint 0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da#code)

Why this severity: Breaks only if the signer moves its account to real code; the proxy admin can first upgrade to a new signer.

What happens: SpaceKidMint mints SpaceKid NFTs through mintByOg when one stored signer key has signed the caller's request with ECDSA. If that key's account takes real code, the mint is refused; an EIP-7702 delegation keeps working. No function replaces the key; only a proxy upgrade does.

What the team can do: Upgrade the implementation to set a new signer before the signer key's account takes real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- The signer is set only in [initialize](https://etherscan.io/address/0xd1b11a9cd85d5ebc0ab06f6566d81acb595a50da#code); the [proxy](https://etherscan.io/address/0x2f988cbfb1df9a3b48c3f210918a3c0cf741b8eb#code) admin can upgrade the code.
