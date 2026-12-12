[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Holders of this XAUt wrapper whose accounts take real code lose permit

Contract: XERC20 0xb7637d6b27778cc6113595c47b315a00127808dd
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; a direct approve still works.

What happens: This token, named Tether Gold (XAUt), has a lockbox that wraps XAUt; today its supply is zero and the lockbox holds none. A holder approves a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#code) refuses a valid signature of another key as invalid, and the code has no ERC-1271 selector to ask the holder's account.
- [approve](https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#code) called by the holder itself succeeds without a signature.
- [totalSupply](https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#readContract) is zero at this block: nobody holds the token yet.
