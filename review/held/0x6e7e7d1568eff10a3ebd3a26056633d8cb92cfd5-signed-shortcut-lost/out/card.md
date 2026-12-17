[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LGArtLabMarket offerers who take real code need ERC-1271 for signed orders

Contract: LGArtLabMarket 0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5#code)

Why this severity: Breaks only if an offerer moves its account to real code without ERC-1271; a direct validate call still works.

What happens: LGArtLabMarket, a Seaport fork, fills signed orders: it tries ECDSA, then asks the offerer via ERC-1271. An offerer whose account takes real code without ERC-1271 loses signed orders; calling validate itself still lists them. An EIP-7702 delegation still works. It has no owner or pause function.

What the team can do: Tell offerers to give new account code ERC-1271 isValidSignature, or to list orders with validate from the account, before moving.

Evidence:
- [_assertValidSignature](https://etherscan.io/address/0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5#code) tries ECDSA for a 64- or 65-byte signature, then asks the offerer through ERC-1271.
- [validate](https://etherscan.io/address/0x6e7e7d1568eff10a3ebd3a26056633d8cb92cfd5#code) marks an order valid without a signature when the offerer itself calls it; fills then skip the check.
