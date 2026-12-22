[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token renters lose marketplace breeding if their account takes real code

Contract: GenesisRoaringRoccstars 0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa
Found by: ecrecover-caller-census · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa#code)

Why this severity: Another owner sends the call, so a renter whose account takes real code cannot vouch and its listing fails.

Not fixed by the amended EIP-8151: no-vouch

What happens: Token owners rent out tokens for breeding with signed listings. It recovers the renter with ECDSA and requires the result to equal renter. Another owner sends, so a renter whose account has real code cannot vouch; the listing fails. Breeding is off with all 100 tokens minted; the owner can reopen.

What the team can do: Tell renters to finish marketplace breeding before their account takes real code; another owner sends the call.

Evidence:
- [breedUsingMarketplace](https://etherscan.io/address/0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa#code) recovers the renter with ECDSA and requires the result to equal renter, with no ERC-1271 path.
- [breedUsingMarketplace](https://etherscan.io/address/0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa#code) is sent by another owner, who pays the fee and gets the cub; breeding is off, 100 tokens minted.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.
