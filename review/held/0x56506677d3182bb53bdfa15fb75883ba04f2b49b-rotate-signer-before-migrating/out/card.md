[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A closed token sale would refuse its signer key once it moves to real code

Contract: Diamond 0x56506677d3182bb53bdfa15fb75883ba04f2b49b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $4, whose funds not established
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x0c463fbecdcef78853059092df2daa824ba1c78c#code)

Why this severity: Dormant: the sale has ended, but the launchpad's admins can reopen it with new code and must pick a usable key.

What happens: This sale lets buyers purchase early with a voucher the launchpad's signer key signs with ECDSA. The sale has ended and the launchpad no longer answers the signer lookup, so the voucher path is shut. Its admins can reopen it with new code; a signer that moved to real code would then be refused.

What the team can do: Before reopening this sale or restoring the signer lookup, point it at a signer key whose account has no real code.

Evidence:
- [checkSignature](https://etherscan.io/address/0x0c463fbecdcef78853059092df2daa824ba1c78c#code) recovers the voucher's signer with ecrecover and requires the key the launchpad names.
- [The launchpad](https://etherscan.io/address/0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8) has no signer lookup at the block, so a voucher check reverts.
- [diamondCut](https://etherscan.io/address/0x52c48588b57cc89969df052a01e3e17e8701828b#code) on the launchpad is open to its admin role, held among others by a 3-of-5 Safe.
