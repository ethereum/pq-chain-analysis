[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hotwallet's withdrawals stop if all three fixed signers take real code

Contract: Hotwallet 0x8797f7ead84a2e356ac6278b26933218a1449bf3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code)

Why this severity: Breaks only if all three fixed main signers move their accounts to real code; no function replaces them.

What happens: Hotwallet is a three-signer multisig: withdrawals and signer-pool changes need a main signer caller and a second main signer's ECDSA signature recovering to another main signer. Its main signers are fixed in the constructor. Once all three have real code, no signature recovers and those calls stop.

What the team can do: Have the main signers move any funds to a new deployment with replaceable signers before the last main signer account takes real code.

Evidence:
- [Hotwallet code](https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code) sets the three main signers in the constructor and no function replaces them.
- [Hotwallet code](https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code) recovers the second signer with OpenZeppelin ECDSA and requires another main signer; the library reverts when ecrecover returns no address.
- [Hotwallet code](https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code) calls verifyMultiSig in sendMultiSig, sendMultiSigToken, addSubWalletSigner and removeSubWalletSigner before moving funds or changing the signer pool.
