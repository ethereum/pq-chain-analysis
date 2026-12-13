[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
DOGE bridge mints sent with tight gas limits run out of gas under EIP-8151

Contract: Dogecoin 0x4206931337dc273a630d328da6441786bfad668f
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $26, users' funds
Activity: 16,535 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code)

Why this severity: Mints sent with a tight limit fail under EIP-8151; the instruction stays open and a resend with more gas fixes it.

What happens: This token mints bridged DOGE when anyone sends an instruction signed by a minter, recovered with ecrecover. Under EIP-8151 each recovery costs more, and a real mint sent with a tight gas limit runs out of gas replayed under it.

What the team can do: Tell joinParty senders to re-estimate gas limits under EIP-8151: a real mint sent with 845 gas to spare runs out of gas.

Evidence:
- [joinParty](https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code) recovers the signer with ecrecover and mints only if it is a minter.
- [A real mint](https://etherscan.io/tx/0x505347f43996314b2fea98080f1897edf08bd58565406c41d8bbe17aefdbb7cd) sent directly here succeeds today and runs out of gas replayed under EIP-8151.
