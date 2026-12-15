[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pool withdrawal signers must be replaced before moving to real code

Contract: MultiSigPoolV5 0x12e605457b49957f945e4873a7d460c9eef8b5d3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x12e605457b49957f945e4873a7d460c9eef8b5d3#code)

Why this severity: Works until two signers move to real code; a 3-of-5 Safe can replace the signer set first.

What happens: This pool pays out ETH, tokens and fast withdrawals when two of its three stored signers sign with ECDSA. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. At the block it holds no ETH and no USDT.

What the team can do: Replace a signer key through the Safe with changeSigners before that signer's account moves to real code.

Evidence:
- [withdrawETH](https://etherscan.io/address/0x12e605457b49957f945e4873a7d460c9eef8b5d3#code) recovers each signature with ECDSA and requires the signer to be in the stored list.
- [changeSigners](https://etherscan.io/address/0x12e605457b49957f945e4873a7d460c9eef8b5d3#code) replaces the three signers; only a 3-of-5 Safe may call it.
