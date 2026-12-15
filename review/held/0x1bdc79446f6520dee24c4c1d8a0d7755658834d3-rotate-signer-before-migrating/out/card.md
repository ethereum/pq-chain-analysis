[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
IDO redemptions stop if the order-signing key moves to real code

Contract: Web3IDOUpgradeable 0x1bdc79446f6520dee24c4c1d8a0d7755658834d3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9064c6e1ee2c0f6b1898c64bcbda249581d24815#code)

Why this severity: Breaks only if the signing key's account takes real code, and the admin can replace that key first.

What happens: This IDO sale lets a buyer redeem an order only with an ECDSA signature from the stored idoAdmin key. The sale is not paused. If that key's account takes real code, every redemption fails; its current EIP-7702 delegation keeps working.

What the team can do: Replace the idoAdmin key with setIdoAdmin before moving that account to real code.

Evidence:
- [redeem](https://etherscan.io/address/0x9064c6e1ee2c0f6b1898c64bcbda249581d24815#code) requires the order's admin signature to recover to the stored idoAdmin.
- [setIdoAdmin](https://etherscan.io/address/0x9064c6e1ee2c0f6b1898c64bcbda249581d24815#code) lets the default admin role replace the key; a live account holds that role.
