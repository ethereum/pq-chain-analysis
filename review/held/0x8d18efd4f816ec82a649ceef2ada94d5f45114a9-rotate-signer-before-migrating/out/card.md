[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Collection loses its upgrades if the alternate signer takes real code

Contract: ERC721RandomizedCollectionV2 0x8d18efd4f816ec82a649ceef2ada94d5f45114a9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code)

Why this severity: Breaks only if the alternate signer's account takes real code; the owner can replace it for mints but not for upgrades.

What happens: Mints need an ECDSA signature from the owner or a stored alternate signer the owner can replace; a signer with real code is refused, an EIP-7702 delegation still signs. All 2,556 tokens are minted, so minting reverts today. The same key also signs the proxy's upgrades, where nothing can replace it.

What the team can do: Keep the alternate signer's account free of real code: the proxy's upgrade needs its signature and nothing can replace it.

Evidence:
- [mint and mintAllow](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) accept only the owner or the stored alternate signer, recovered with ECDSA.
- [setAltSigner](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) replaces the alternate signer; only the owner 0xa2eB…11b3, an account without code, can call it.
- All 2,556 tokens are minted. [The proxy](https://etherscan.io/address/0x8d18efd4f816ec82a649ceef2ada94d5f45114a9#code) needs the same signer's signature to upgrade and cannot replace it.
