[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signature-gated mint stops if its verifier account takes real code

Contract: TimithTestContract 0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code)

Why this severity: Nothing breaks unless the verifier account takes real code; a delegation still works and the owner can replace the key.

What happens: This NFT contract mints one token to a caller whose ECDSA signature over their address recovers to the stored signatureVerifier. The verifier is unset at the block; the owner can set one with setSignatureVerifier, and if that account takes real code signed mints revert until the owner replaces it.

What the team can do: Replace signatureVerifier with setSignatureVerifier before the signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [The mint](https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code) recovers an ECDSA signature over the caller's address and requires it to equal the stored signatureVerifier.
- [The setter](https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code) is onlyOwner; the verifier is unset at the block and the owner holds no code and has sent transactions.
- [ECDSA recovery](https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code) reverts when ecrecover returns no address, so a verifier account with real code fails every signed mint.
