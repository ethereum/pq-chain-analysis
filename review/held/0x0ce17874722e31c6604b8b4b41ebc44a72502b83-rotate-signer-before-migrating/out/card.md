[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Private mints fail for buyers if the fixed signer's account takes real code

Contract: AngryFrogs 0x0ce17874722e31c6604b8b4b41ebc44a72502b83
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 12 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0ce17874722e31c6604b8b4b41ebc44a72502b83#code)

Why this severity: Nothing breaks until the signer's account takes real code, and no function can replace that signer.

What happens: The private sale mints only with a signature checked against an admin address set at deployment; no function can replace that signer. The sale is closed at the block; the owner can reopen it. If the signer's account takes real code, every private mint fails; an EIP-7702 delegation keeps working.

What the team can do: Keep the mint signer's account free of real code while the private sale can still be reopened; only a new deployment could replace it.

Evidence:
- The [verified source](https://etherscan.io/address/0x0ce17874722e31c6604b8b4b41ebc44a72502b83#code) recovers the buyer's signature and requires it to equal the admin set at deployment.
- A [real private mint](https://etherscan.io/tx/0xaa2d4292f346107c274eabc978838dbb382046762759e8147262ab2235748024) paid 0.069 ETH for one token in April 2023; the sale is closed at the block.
