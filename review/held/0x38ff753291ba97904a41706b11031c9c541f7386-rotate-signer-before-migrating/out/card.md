[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
High scores stop if the score signer's account moves to real code

Contract: RetroRollers 0x38ff753291ba97904a41706b11031c9c541f7386
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x38ff753291ba97904a41706b11031c9c541f7386#code)

Why this severity: Breaks only if the score signer moves to real code; the owner can set a new signer, and none is set now.

What happens: A Roller's holder records a high score only with an ECDSA signature from the stored score signer. A signer whose account has real code stops counting; an EIP-7702 delegation keeps working. Today no signer or game token is set and no Roller exists, so no score can be recorded; the owner can set them.

What the team can do: Set a new score signer with setScoreSignerAddress before the signer's account moves to real code.

Evidence:
- [recordHighScore](https://etherscan.io/address/0x38ff753291ba97904a41706b11031c9c541f7386#code) recovers the signer with ecrecover and requires it to equal the stored scoreSigner.
- [setScoreSignerAddress](https://etherscan.io/address/0x38ff753291ba97904a41706b11031c9c541f7386#code) lets the owner or an operator replace the signer; at the block the signer is unset.
