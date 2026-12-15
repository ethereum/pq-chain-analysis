[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Smokin' Bearz allowlist mint stops if its signer moves to real code

Contract: SmokinBearz 0xf19ad29444637e4b9978ea51943484d5a2061987
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf19ad29444637e4b9978ea51943484d5a2061987#code)

Why this severity: Breaks only if the allowlist signer moves to real code; the owner can replace that key first.

What happens: This NFT sale lets allowlisted buyers mint only with an ECDSA signature from one stored signer key. If that key's account takes real code, allowlist mints fail; an EIP-7702 delegation keeps working. Minting is paused and no token has been minted; the owner can reopen it.

What the team can do: Replace the allowlist signer with setSignatureAddress before moving that key's account to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0xf19ad29444637e4b9978ea51943484d5a2061987#code) recovers the signature and requires it to equal wlSignatureAddress.
- [setSignatureAddress](https://etherscan.io/address/0xf19ad29444637e4b9978ea51943484d5a2061987#code) lets the owner replace the signer key.
