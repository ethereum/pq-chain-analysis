[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Babymallow's signed mint stops if its fixed signer key moves to real code

Contract: Babymallows 0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba#code)

Why this severity: Breaks only if the signer moves its account to real code; no function can replace that key.

What happens: Babymallow mints NFTs to a caller who burns LOVE and shows an ECDSA signature from one signer key set at deployment, which no function can replace. If that key's account takes real code, signed mints stop; an EIP-7702 delegation keeps working. Minting is closed at the block; the owner can reopen it.

What the team can do: Keep the mint signer key's account free of real code: no function can replace that key, so a new key needs a new deployment.

Evidence:
- [mint](https://etherscan.io/address/0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba#code) requires a signature of the signer written into the contract at deployment.
- [setSale](https://etherscan.io/address/0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba#code) lets the owner open or close minting; it is closed at the block.
