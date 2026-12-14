[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Mint stops if the cosigner key moves its account to real code

Contract: ERC721CMInitializableV1_0_0 0x28b734946e13ce84af3d09e209c28b63467bb215
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#code)

Why this severity: The mint needs the cosigner's signature; a cosigner that takes real code stops counting until the owner replaces it.

What happens: Every mint but the owner's own needs the cosigner's signature while one is set. No cosigner is set and the supply is at its cap, but the owner can reopen the sale. A cosigner whose account takes real code stops counting, so the mint reverts until the key is replaced or the account answers ERC-1271.

What the team can do: Replace the cosigner with setCosigner before that key's account takes real code; setting the zero address turns the check off.

Evidence:
- The [mint](https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#code) asks for the stored cosigner's signature while a cosigner is set; the owner's own mint skips the check.
- No [cosigner](https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#readContract) is set, and only the owner can set one; the owner is a live account.
- The [clone](https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#code) holds 44 bytes that delegate to a fixed implementation, so its owner cannot change the code.
