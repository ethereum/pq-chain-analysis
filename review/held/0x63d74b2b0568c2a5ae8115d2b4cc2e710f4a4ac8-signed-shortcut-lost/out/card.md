[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
usPEG holders whose accounts take real code lose permit

Contract: UspegToken 0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The usPEG token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: its supply at the block is 10,000 usPEG.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8#code) calls the ecrecover precompile and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8#code) sets the caller's own allowance without a signature.
- The token is in use: its [supply](https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8) is 10,000 usPEG at the block.
