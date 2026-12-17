[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Kaname USDC2 vault share permits stop for holders whose accounts take real code

Contract: Vault 0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb#code)

Why this severity: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.

What happens: The vault's shares accept EIP-2612 permit: a holder approves a spender by signature. Under EIP-8151, a holder whose account takes real code loses permit; an EIP-7702 delegation still works. Direct approve sets the same allowance; nothing is locked. At the block its share supply and assets are zero.

What the team can do: Tell share holders to switch from permit to direct approve before moving their accounts to real code.

Evidence:
- [Permit](https://etherscan.io/address/0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb#code) recovers the holder through ecrecover and writes the allowance; approve does the same without a signature.
- The [vault](https://etherscan.io/address/0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3#code) is a clone of that implementation and reports zero share supply at the block.
- [The code](https://etherscan.io/address/0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb#code) has no ERC-1271 fallback, so a holder with real code has no signed alternative.
