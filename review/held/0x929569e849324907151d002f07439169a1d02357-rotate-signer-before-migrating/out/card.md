[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Rewards signer must rotate its key before moving its account to real code

Contract: NinjaShrimpToken 0x929569e849324907151d002f07439169a1d02357
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x929569e849324907151d002f07439169a1d02357#code)

Why this severity: Nothing breaks until the signing key's account takes real code, and the owner can replace the key first.

What happens: NinjaShrimpToken's registerForRewards accepts an ECDSA signature from a stored signing key and requires the recovered address to equal it. If that key's account takes real code, signed registration fails until the owner replaces the key with setSigningAddress; an EIP-7702 delegation keeps working.

What the team can do: Replace the signing key with setSigningAddress before its account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x929569e849324907151d002f07439169a1d02357#code) recovers each signature with ECDSA and requires the result to equal the stored signing key.
- The [owner](https://etherscan.io/address/0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4) can replace the signing key at any time with setSigningAddress.
- The [signing key](https://etherscan.io/address/0x24e8ce2800a67fcec46cefaf159e628fe29d7b02) is a separate account with no code at the block.
