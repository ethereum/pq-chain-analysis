[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
GemsClaims claims fail once its signer's account takes real code

Contract: GemsClaims 0x98735bf026b014b3004a36e7f2b322a9dfa602c9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x98735bf026b014b3004a36e7f2b322a9dfa602c9#code)

Why this severity: Claims stop until the owner replaces the signer; the owner can rotate it before the signer's account takes real code.

What happens: GemsClaims pays GEMS claims from the gems wallet to callers whose claim the stored signer signed with ECDSA. If the signer's account takes real code, recovery returns nothing and claims revert until the owner replaces the signer with changeSigner; an EIP-7702 delegation keeps working.

What the team can do: Call changeSigner to replace the signer before its account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [GemsClaims](https://etherscan.io/address/0x98735bf026b014b3004a36e7f2b322a9dfa602c9#code) recovers each claim signature with ECDSA and requires it to equal the stored signer.
- [changeSigner](https://etherscan.io/address/0x98735bf026b014b3004a36e7f2b322a9dfa602c9#code) lets the owner replace the signer; the owner is a live Safe and the signer account holds no code.
- [The gems wallet](https://etherscan.io/address/0xF260948d66e6be1E685335E2ff7490EC79145eAb) holds GEMS and has approved this contract to pay claims.
