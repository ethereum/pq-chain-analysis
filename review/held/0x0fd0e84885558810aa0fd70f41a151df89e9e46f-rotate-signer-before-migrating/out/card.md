[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Mint signing keys must be replaced before their accounts take real code

Contract: Guardian 0x0fd0e84885558810aa0fd70f41a151df89e9e46f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0fd0e84885558810aa0fd70f41a151df89e9e46f#code)

Why this severity: Signatures are accepted only from two stored keys; an admin-role holder can replace each one.

What happens: Each mint function recovers its signature with ECDSA and requires the stored reserved or whitelist signer. Both signers read as accounts with no code and no sent transactions; the whitelist sale flag reads true. An admin-role holder can replace either key.

What the team can do: Replace each mint signer key with its update function before that key's account takes real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x0fd0e84885558810aa0fd70f41a151df89e9e46f#code) requires the ECDSA recovery to equal the stored whitelist signer.
- [reservedMint](https://etherscan.io/address/0x0fd0e84885558810aa0fd70f41a151df89e9e46f#code) requires the ECDSA recovery to equal the stored reserved signer.
