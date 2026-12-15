[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Cyan private sales refuse sellers whose accounts take real code

Contract: CyanPrivateSales 0x2b98c994213ceed5745ef18a775d69398a08da23 · project cyan
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code)

Why this severity: Breaks only if a seller moves its account to real code; the items move seller to buyer, so nothing is held here.

What happens: Cyan's private sales contract completes a sale only with the seller's ECDSA signature of the offer, recovered to the seller's own address. A seller whose account takes real code can no longer sell here; an EIP-7702 delegation keeps working. Items move straight from seller to buyer.

What the team can do: Tell sellers to finish private sales before their accounts take real code; an upgrade can add an ERC-1271 path.

Evidence:
- [verifySellerSignature](https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code) recovers the offer's signature with ECDSA and requires the seller named in the sale; buy always calls it.
- [The contract's code](https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code) has no ERC-1271 check, so a seller with real code has no other way to sign.
