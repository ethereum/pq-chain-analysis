[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Mint and sale signatures stop if the signer moves to real code

Contract: unnamed 0xdee19444440358a4a459b6d1cb89ad508cdf298d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xdee19444440358a4a459b6d1cb89ad508cdf298d#code)

Why this severity: Mints and sales need the stored signer's signature; they stop if that key takes real code; the owner can replace it.

What happens: The contract mints ERC-1155 tokens and transfers them in a second function; both require an ECDSA signature recovering to the signer key it stores. If the signer's account takes real code, recovery returns nothing and both stop; the owner can replace it first; an EIP-7702 delegation keeps working.

What the team can do: Replace the stored signer with the owner-only setter (0xd555b80d) before moving the signer's account to real code.

Evidence:
- The [implementation](https://etherscan.io/address/0x82c39610e56224fd7085cb25d4ac2ecdbd938114#code) calls ecrecover with all gas and compares the recovered address with the signer stored in slot 4.
- The [proxy](https://etherscan.io/address/0xdee19444440358a4a459b6d1cb89ad508cdf298d#code) stores signer and owner [0xd337…6c10b](https://etherscan.io/address/0xd3372657d5a897052c57a25d085f2328d4a6c10b) in slots 4 and 3; the owner-only setter 0xd555b80d writes slot 4.
- A mint signed by a different key succeeds when slot 4 is set to that key and reverts against the real signer; [the code](https://etherscan.io/address/0x82c39610e56224fd7085cb25d4ac2ecdbd938114#code) has no ERC-1271 selector.
