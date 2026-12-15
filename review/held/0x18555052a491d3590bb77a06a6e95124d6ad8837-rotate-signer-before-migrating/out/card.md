[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
GamerToken sale stops if its whitelist signer moves to real code

Contract: GamerTokenSale 0x18555052a491d3590bb77a06a6e95124d6ad8837
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x18555052a491d3590bb77a06a6e95124d6ad8837#code)

Why this severity: Breaks only if the whitelist key's account takes real code; the owner can replace that key first.

What happens: This GTX sale takes a contribution only with an ECDSA signature from its stored whitelist key. It never ended: nobody has contributed, it holds 849 million GTX, and contributing still reaches that check. If the key's account takes real code, contributions stop; an EIP-7702 delegation keeps working.

What the team can do: Replace the whitelist admin with changeAdmin before that key's account moves to real code.

Evidence:
- [checkWhitelisted](https://etherscan.io/address/0x18555052a491d3590bb77a06a6e95124d6ad8837#code) compares the ECDSA-recovered signer with the stored whitelistAdmin.
- The [owner](https://etherscan.io/address/0x8ee3624e366518aca5b86520e3cf38b8aa121f98) can replace the whitelist admin with changeAdmin.
