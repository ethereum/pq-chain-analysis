[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT airdrop claims stop if the owner's account moves to real code

Contract: TccBuyer3 0xe3d6e749ec3504c478080d2878452fae06b77dc0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe3d6e749ec3504c478080d2878452fae06b77dc0#code)

Why this severity: Claims work until the owner's account takes real code; the owner can hand the role to a new key first.

What happens: This NFT sale lets a wallet claim an airdrop with a message signed by the contract's owner. If the owner's account takes real code, every claim is refused; an EIP-7702 delegation keeps working. The sale is on, 6 of 60 airdrops are claimed, and the owner can still mint to a wallet directly.

What the team can do: Transfer ownership to a key that signs airdrop claims, or close the airdrop, before moving the owner account to real code.

Evidence:
- [claimAirdrop](https://etherscan.io/address/0xe3d6e749ec3504c478080d2878452fae06b77dc0#code) requires that the recovered signer equals owner().
- The [owner](https://etherscan.io/address/0x7f83eb96b5e7195a44f208ce804624c9ab675ebc) is a plain account with 106 transactions sent and can transfer ownership.
