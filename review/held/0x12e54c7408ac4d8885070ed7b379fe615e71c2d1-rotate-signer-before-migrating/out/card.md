[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Claim key signatures stop counting once its account takes real code

Contract: ForeignSwap 0x12e54c7408ac4d8885070ed7b379fe615e71c2d1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3e6aea7bf4eff3dbab596c19101a336063c5ea54#code)

Why this severity: Claims signed by the stored key stop counting if its account takes real code.

What happens: claimFromForeign requires a signature that ECDSA recovers to the stored signer address. That signer's account holds no code and has sent 44 transactions.

What the team can do: Stop relying on the stored key for claims before its account takes real code.

Evidence:
- [check](https://etherscan.io/address/0x3e6aea7bf4eff3dbab596c19101a336063c5ea54#code) compares the ECDSA-recovered address with signerAddress.
