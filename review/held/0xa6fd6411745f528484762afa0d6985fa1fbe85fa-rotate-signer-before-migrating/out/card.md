[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Kegari mint signer must rotate its key before its account takes real code

Contract: KegariOnChainV2 0xa6fd6411745f528484762afa0d6985fa1fbe85fa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa6fd6411745f528484762afa0d6985fa1fbe85fa#code)

Why this severity: Nothing breaks unless the signer account takes real code; its owner can replace the key first.

What happens: Minting checks an ECDSA signature against the stored key. The signer is the owner, an EIP-7702 account; public mint is closed, but the owner can reopen it and call ownerMint. The owner can replace the key. If it takes real code, recovery returns nothing and minting stops until the key is replaced.

What the team can do: Replace the signer key with setSigner before moving the owner account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xa6fd6411745f528484762afa0d6985fa1fbe85fa#code) recovers mint signatures with ECDSA and requires the recovered address to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xa6fd6411745f528484762afa0d6985fa1fbe85fa#code) lets the owner replace the signer key; owner and signer are the same account at the block.
- The signer account holds an [EIP-7702 delegation](https://etherscan.io/address/0xa262d68e71555457227f8e50d110235d71bd6e04) that keeps working; public mint is closed and the owner can reopen it.
