[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Verified stories stop for a token holder whose account takes real code

Contract: TRACE 0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a102edcfbcf077762945651efc820fca9929fba#code)

Why this severity: Breaks only if a holder moves its account to real code; the token can move to a new address first.

What happens: This collection has no tokens yet; its owner can mint them. A registered agent adds a verified story to a token only with the ECDSA signature of the token's holder. If the holder's account takes real code, its signature stops counting until the token moves; an EIP-7702 delegation keeps working.

What the team can do: Move a token to an address without real code, with transferToken, before its holder's account takes real code.

Evidence:
- [addVerifiedStory](https://etherscan.io/address/0x1a102edcfbcf077762945651efc820fca9929fba#code) checks the token holder's ECDSA signature and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x9e9eba7a3b39b913ee88e3eed761e8509b5475ee) can mint tokens and move any token to another address with transferToken.
