[MEDIUM] At risk without a quantum computer · confirmed  (as of 2026-11-18)
Crescent wallet adds owners on email RSA keys a quantum computer could break

Contract: CrescentWallet 0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7
Found by: eip-8151-impact · Trusts RSA signatures from an outside issuer (email, passport, identity), which a quantum computer could forge.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code)

Why this severity: A broken mail key adds owners; the fix needs a wallet upgrade to a new verifier and new keys from mail providers.

What happens: This wallet adds an owner when an email's DKIM RSA signature verifies against a mail key from an owner-run registry, DKIMManager; that operation needs no owner signature. Whoever breaks a registered mail key could add an owner, whose signature then runs the wallet. It has no owners at this block.

What the team can do: Upgrade the wallet to a post-quantum email check; until then the DKIMManager owner can clear RSA mail keys it stops trusting.

Evidence:
- [addOwner](https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code) takes the mail key from DKIMManager and needs the DKIM verifier's yes; its user operation skips the owner signature.
- The [verifier](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) checks the email's RSA PKCS#1 SHA-256 signature against that key with the modexp precompile.
- [upgradeDKIM](https://etherscan.io/address/0x50c18f1e36174e8bc852bc7a240c968ac11fba07#code) lets the registry's owner, one account without code, set or clear any mail key.
