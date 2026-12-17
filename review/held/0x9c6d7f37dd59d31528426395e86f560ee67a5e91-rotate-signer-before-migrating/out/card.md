[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Prelaunch must rotate its claim signer before that account takes real code

Contract: Prelaunch 0x9c6d7f37dd59d31528426395e86f560ee67a5e91
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9c6d7f37dd59d31528426395e86f560ee67a5e91#code)

Why this severity: Claims only break if the signer's account takes real code; the owner can replace the key first.

What happens: Prelaunch pays whitelisted users unUSD on payday calls signed by its stored signer. The prelaunch is started and the token is set; the contract holds no unUSD at the block. If that signer's account takes real code, claims revert until the owner calls updateSigner; an EIP-7702 delegation still works.

What the team can do: Replace the claim signer with updateSigner before that signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [Prelaunch](https://etherscan.io/address/0x9c6d7f37dd59d31528426395e86f560ee67a5e91#code) recovers each claim signature with ECDSA and requires the recovered address to equal the stored signer.
- [The stored signer](https://etherscan.io/address/0xE9CB21330fec2877D4649fEb412eA15b662d916A) holds no code at the block, and only the owner can replace it through updateSigner.
- [unUSD](https://etherscan.io/address/0x7CaC7523771CD368f9e90f9f13D92ffA323CC0a7#code) is the set token; the prelaunch is started and the contract holds no unUSD at the block.
