[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USDte permit stops for holders whose accounts take real code

Contract: USDte 0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; approve still works.

What happens: USDte is a stablecoin minted against AUSD; a holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

What the team can do: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702 delegation keeps it.

Evidence:
- [permit](https://etherscan.io/address/0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the allowance without one.
- [the token](https://etherscan.io/address/0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83#code) is not paused at the block; only the owner can pause, and only a proxy upgrade can change the permit domain.
