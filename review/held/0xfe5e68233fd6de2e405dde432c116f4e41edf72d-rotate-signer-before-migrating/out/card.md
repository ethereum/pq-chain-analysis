[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dark Labs Crossmint minting stops if the signer account takes real code

Contract: DarkLabs 0xfe5e68233fd6de2e405dde432c116f4e41edf72d · project darklabs
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfe5e68233fd6de2e405dde432c116f4e41edf72d#code)

Why this severity: Nothing breaks until the key holder moves that account to real code, and a delegate can replace the key first.

What happens: This NFT contract mints allowlisted buyers through a Crossmint call that carries a signature from one stored key. The whitelist sale is closed at this block; delegates can reopen it. If the key holder's account takes real code, the signature stops recovering until a delegate installs a new key.

What the team can do: Have a delegate replace the stored signing key with setSigner before the signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xfe5e68233fd6de2e405dde432c116f4e41edf72d#code) recovers each signature and accepts it only when it matches the stored key.
- A [Crossmint mint in January 2023](https://etherscan.io/tx/0x7120953f8e9841f909e09e9fce91b1d8290ecac978d1358fd740b24d697e2495) succeeded with a signature recovering to the key still stored there.
