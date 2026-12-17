[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sharkz badge whitelist signer must rotate before moving to real code

Contract: SharkzSoulBadgeV1 0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd · project sharkz-entertainment
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9064a84548981945da4268547181a1b567bd200b#code)

Why this severity: Whitelist mints stop if the signer key's account takes real code; either of two admins can replace the key.

What happens: This soulbound badge lets a Soul token owner mint on a whitelist signature, recovered with ECDSA and compared with one stored signer key. If that key's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. Minting is turned off at this block.

What the team can do: Replace the whitelist signer with setSigner before that key's account moves to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x9064a84548981945da4268547181a1b567bd200b#code) requires that the ECDSA-recovered address equals the stored eip712Signer; setSigner replaces it.
