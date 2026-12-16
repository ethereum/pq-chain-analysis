[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Automator stops minting products if a maker account takes real code

Contract: CrvUSDAutomator 0x8a712205fd82df0a5d3ec42be8150d0f127b3404
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404#code)

Why this severity: Dormant at the block: totalSupply is 0, so mintProducts reverts; the owner can enable vaults and maker keys.

What happens: The automator mints products on a batch signature recovering to an owner-enabled maker. It is dormant: totalSupply is 0, so mintProducts reverts. A maker with real code stops recovering; a 7702 delegation still works. The owner can enable vaults and new maker keys; anyone can deposit for shares.

What the team can do: Enable a replacement maker key and disable the old one with enableMakers and disableMakers before that maker's account takes real code.

Evidence:
- The [source](https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404#code) recovers the batch signature with ECDSA and requires the recovered address in the makers mapping.
- [enableMakers and disableMakers](https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404#code) let the owner replace a maker key; the owner is a live account with a 7702 delegation.
- [The automator](https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404) is dormant: totalSupply is 0 and mintProducts divides by it; deposit is open and it holds no crvUSD or scrvUSD.
