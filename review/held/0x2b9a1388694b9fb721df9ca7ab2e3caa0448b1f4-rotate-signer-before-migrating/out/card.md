[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Stored signer must rotate its key before its account takes real code

Contract: InvestmentPlatformChild 0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd7411a965b8c5f7195a4281a7d4194442502295b#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the signer, an admin, can replace its key first.

What happens: This clone is initialized; its stored signer is also an admin. claim and contribute recover the signer with ECDSA and require that stored address. If the signer's account takes real code, both checks fail; it can call setAssignedSigner to replace its key first. An EIP-7702 delegation still works.

What the team can do: Replace the stored signer with setAssignedSigner before moving that signer's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xd7411a965b8c5f7195a4281a7d4194442502295b#code) recovers the signer with ECDSA in claim and contribute and requires it to equal assignedSigner.
- setAssignedSigner replaces the stored signer, and the [signer](https://etherscan.io/address/0x01c64afbc2d3074325098c1546dfb5171881b101) is an admin that can call it.
- The [clone](https://etherscan.io/address/0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4) is initialized and its stored signer has no code at the block.
