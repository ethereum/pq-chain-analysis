[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
RAAC vault permit stops working for accounts with real code

Contract: raac_vault 0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#code)

Why this severity: Holders whose accounts take real code lose the signed permit; approve by direct call remains, nothing is locked.

What happens: The RAAC vault issues ERC-4626 shares. A holder sets an allowance by signed permit or by direct approve. Permit recovers the signer with ECDSA, so a holder whose account takes real code loses permit while approve still works; an EIP-7702 delegation keeps it. At the block 0.01 shares are outstanding.

What the team can do: Tell holders that permit fails once their account takes real code; approve by direct call still works.

Evidence:
- [permit](https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#code) recovers the signer with ECDSA and requires the result to equal the owner argument.
- [approve](https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#code) sets the caller's own allowance with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#readContract) reads 0.01 shares and totalAssets reads 0.01 of the asset; the vault is not a proxy and has no upgrade function.
