[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Spores registry verifier must be replaced before its account takes real code

Contract: SporesRegistry 0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3 · project spores-network
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd7c241cc3c97716fdf1f22ac6382fc645093c65e#code)

Why this severity: Breaks only if the verifier key's account takes real code; the owner can replace the verifier first.

What happens: Spores' registry accepts a request only when it is signed by the stored verifier key, recovered with ECDSA. Its minter and market contracts check that verifier through it too. If the verifier's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

What the team can do: Install a new verifier with updateVerifier before the current verifier's account moves to real code.

Evidence:
- [_checkAuthorization](https://etherscan.io/address/0xd7c241cc3c97716fdf1f22ac6382fc645093c65e#code) requires the recovered address to equal the stored verifier.
- [updateVerifier](https://etherscan.io/address/0xd7c241cc3c97716fdf1f22ac6382fc645093c65e#code) lets the owner replace the verifier.
