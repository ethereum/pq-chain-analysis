[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Cuties sale refuses rate-signed bids if its signer takes real code

Contract: Sale 0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363 · project blockchain-cuties
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363#code)

Why this severity: Breaks only if the signer moves to real code; an owner can replace the key with setSigner first.

What happens: For a rate-priced lot, the buyer sends a rate signed by the stored signer key, checked with ECDSA. If that key's account takes real code, those bids fail until an owner replaces it. The sale is dormant: the lots read are closed, and an owner can open one with setLot.

What the team can do: Replace the signer with setSigner before moving the signer's account to real code.

Evidence:
- [bid](https://etherscan.io/address/0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363#code) accepts a rate only when ecrecover returns the stored signerAddress; setSigner lets an owner replace it.
