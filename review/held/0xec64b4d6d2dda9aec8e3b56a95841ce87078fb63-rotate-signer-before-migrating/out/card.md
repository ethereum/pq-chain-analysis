[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Tsubasa NFT sale refuses private mints if its validator moves to real code

Contract: TsubasaNFTSales 0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63#code)

Why this severity: Breaks only if the validator moves to real code; the owner can replace the validator first.

What happens: This sale mints Tsubasa NFTs in a private round only for buyers who hold an ECDSA signature from one stored validator key. If that key's account takes real code, private mints fail; an EIP-7702 delegation keeps working. Both sales ended in March 2023; the owner can open them again.

What the team can do: Replace the validator with setValidator before moving the validator's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63#code) compares the recovered signer with the stored validator; setValidator lets the owner replace it.
- The [owner](https://etherscan.io/address/0x034ce369305bea51a39e8ebf455d0bd81110c78f) is an account without code that has sent 264 transactions and can set new sale times.
