[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Makers whose accounts take real code can no longer post orders here

Contract: BiLinkLoan 0xffd883e94f7a3700aaf81a411bd164ad27acc656
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xffd883e94f7a3700aaf81a411bd164ad27acc656#code)

Why this severity: Breaks only if a maker moves its own account to real code; nothing it already holds is affected.

What happens: A loan opens when one party signs and the other fills it; filling needs no signature from the filler. A maker whose account takes real code can no longer post an order; an EIP-7702 delegation still works. The contract is idle while its live owner can reopen it.

What the team can do: Tell makers that once an account takes real code it can no longer post orders here; taking counterparty orders and repaying keep working.

Evidence:
- [trade](https://etherscan.io/address/0xffd883e94f7a3700aaf81a411bd164ad27acc656#code) accepts an order only when ecrecover returns the counterparty named in it; the code has no ERC-1271 path.
- The same [contract](https://etherscan.io/address/0xffd883e94f7a3700aaf81a411bd164ad27acc656#code) requires the caller to be the other party, and a borrower repays by calling directly.
