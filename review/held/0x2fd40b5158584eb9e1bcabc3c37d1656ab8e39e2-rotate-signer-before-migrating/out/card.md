[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT store signer must be replaced before its account takes real code

Contract: ERC721ATransactor 0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2#code)

Why this severity: Sales stop if the signer's account takes real code; the admin multisig can replace the signer first.

What happens: This store mints NFTs to a buyer only when one holder of its signer role signs the purchase with ECDSA. If that signer's account takes real code, no purchase passes; an EIP-7702 delegation keeps working. The store is paused; its configurators can resume it.

What the team can do: Grant SIGNER_ROLE to a new key and revoke the old one before the current signer's account moves to real code.

Evidence:
- [buyTokens](https://etherscan.io/address/0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2#code) recovers the purchase signature with ECDSA and requires the signer role.
- [The contract](https://etherscan.io/address/0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2#readContract) has one signer, an account without code, and its admin role is held by a 2-of-3 Safe.
