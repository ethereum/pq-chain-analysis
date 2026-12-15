[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Multisig signers must be replaced before their accounts move to real code

Contract: ThresholdSigningMultisig 0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x27238199f8b9445989eb567fe91f721c4d2351a6#code)

Why this severity: Works until two of its three signers move to real code; the owner can replace a signer before that.

What happens: This multisig runs a call when two of its three stored signers sign with ECDSA, and its public signature check uses the same rule. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its signed call has never run.

What the team can do: Replace a signer with replaceSigner before that signer's account moves to real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x27238199f8b9445989eb567fe91f721c4d2351a6#code) recovers each signature with ecrecover and accepts it only from a stored signer.
- [replaceSigner](https://etherscan.io/address/0x27238199f8b9445989eb567fe91f721c4d2351a6#code) lets the owner swap a signer without the signers' approval.
