[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Buyers whose accounts take real code cannot use ANONmode's allowlist mints

Contract: ANONMODE 0xc50798bef32f8008b75bc428e4ecef65a656bd55
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc50798bef32f8008b75bc428e4ecef65a656bd55#code)

Why this severity: Breaks only for a buyer that moves its account to real code; tokens already minted are not affected.

What happens: ANONmode's three allowlist mints require a typed-data signature that recovers to the buyer itself. A buyer whose account takes real code can no longer use them; an EIP-7702 delegation keeps working. All four sales are closed at the block, and the owner can reopen them.

What the team can do: Mint before moving an account to real code, or keep an EIP-7702 delegation, which still recovers.

Evidence:
- [mintWhitelist1](https://etherscan.io/address/0xc50798bef32f8008b75bc428e4ecef65a656bd55#code) requires the signer recovered from the buyer's signature to equal the caller; the other two allowlist mints do the same.
