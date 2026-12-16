[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Engram minting stops if its signer's account takes real code

Contract: Engram 0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xae91d99b99ea686897676c6fe10b15f73e848f8f#code)

Why this severity: Nothing breaks unless the stored signer moves its account to real code, and the owner can replace the key first.

What happens: Engram mints soulbound tokens; minting or claiming a username needs a stored key's signature. It is unpaused with five tokens minted, and its owner can replace the key. If the key's account takes real code, recovery fails and both calls revert until rotated; an EIP-7702 delegation keeps working.

What the team can do: Replace the stored signature verifier key with setSignatureVerifier before the signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xae91d99b99ea686897676c6fe10b15f73e848f8f#code) checks mint and claimUsername with ECDSA, comparing the recovered address with the stored signature verifier.
- [setSignatureVerifier](https://etherscan.io/address/0xae91d99b99ea686897676c6fe10b15f73e848f8f#code) replaces the stored key and is restricted to the [owner](https://etherscan.io/address/0xee14107e368df062d2111f7e819a61646359d2f0#code).
- The contract is unpaused with five tokens minted, and the stored signer [0xa172...a779](https://etherscan.io/address/0xa17271ea81c8362cbf5061aa86106fb747eca779) has no code.
