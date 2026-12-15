[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sharkz badge whitelist signer must rotate its key before moving to real code

Contract: SharkzSoulBadge 0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac · project sharkz-entertainment
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac#code)

Why this severity: Breaks only if the signer moves to real code; an admin can replace the signer, and minting is off today.

What happens: Holders mint this Sharkz badge with whitelistMint when the stored signer has signed for them with ECDSA. Minting is off at this block; an admin can turn it on and replace the signer. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation still works.

What the team can do: Replace the signer with setSigner before its account moves to real code, and before minting is turned back on.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac#code) mints only when the signature recovers to the stored signer; minting is off at this block.
- [setSigner](https://etherscan.io/address/0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac#code) lets any admin replace the signer; an admin account without code is listed at this block.
