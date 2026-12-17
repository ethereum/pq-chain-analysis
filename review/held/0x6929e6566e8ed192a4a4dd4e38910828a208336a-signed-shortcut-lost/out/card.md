[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WalletFriendlyERC20 holders whose accounts take real code lose permit

Contract: WalletFriendlyERC20 0x6929e6566e8ed192a4a4dd4e38910828a208336a
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: This token names itself Tether (symbol USDT); Tether's own token, Tether USD, has the same symbol. It lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code) sets the caller's own allowance without a signature; a simulated approve returns true.
- [name and symbol](https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code) read Tether and USDT; Tether's own token at another address is named Tether USD with the same symbol.
