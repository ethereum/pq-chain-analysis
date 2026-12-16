[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant LiquidityBondLockerV3 signer must rotate before taking real code

Contract: LiquidityBondLockerV3 0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17 · project energi-core
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code)

Why this severity: Dormant and uninitialized; a signer key set here fails if its account takes real code, and the owner can replace it.

What happens: Dormant and uninitialized: no owner, signer or bond is set, and it holds no ETH. Anyone can initialize to set a signer and become owner; setSigner is owner-only. The lock path checks ECDSA against the stored signer with no ERC-1271 path; an EIP-7702 delegation still works, real code does not.

What the team can do: Initialize with an owner and signer you control, then replace the signer with setSigner before its account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code) checks ECDSA against the stored signer with no ERC-1271 path.
- The [same source](https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code) lets initialize set the signer and make the caller owner; setSigner is owner-only.
- At the block the [contract](https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code) is uninitialized, holds no ETH, and its lock call reverts because bond 1 does not exist.
