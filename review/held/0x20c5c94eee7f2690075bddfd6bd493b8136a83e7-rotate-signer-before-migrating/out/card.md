[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Feralfile vault signer must be replaced before its account takes real code

Contract: FeralfileVault 0x20c5c94eee7f2690075bddfd6bd493b8136a83e7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x20c5c94eee7f2690075bddfd6bd493b8136a83e7#code)

Why this severity: Signed sale payments stop counting if the signer's account takes real code; the owner can replace the key first.

What happens: The vault pays a sale's price to its caller when the stored signer signs the sale with ECDSA; it holds no ETH at this block. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner.

What the team can do: Have the owner call setSigner with a new key before the current signer's account takes real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x20c5c94eee7f2690075bddfd6bd493b8136a83e7#code) recovers the signer with ECDSA and compares it with the stored signer.
- [payForSale](https://etherscan.io/address/0x20c5c94eee7f2690075bddfd6bd493b8136a83e7#code) requires that valid signature before it pays.
