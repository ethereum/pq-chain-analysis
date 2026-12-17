[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NAASTR holders whose accounts take real code lose permit; approve still works

Contract: ImmutableNFTStrategy 0xb146031f9000159f12c4a992c0d0e49b76c3bc9b · project tokenworks
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code)

Why this severity: Works until a holder's account takes real code; the direct approve call still does the same act, so nothing is locked.

What happens: The NAASTR token lets a holder approve a spender by signature (permit) or by a direct approve call. Permit accepts a signature only when the recovered signer equals the holder. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working.

What the team can do: Approve spenders by direct calls before moving a holder's account to real code; permit stops working for accounts with real code.

Evidence:
- [permit](https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code) recovers each signature with the ecrecover precompile and reverts unless the recovered address equals the holder.
- [approve](https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code) does the same act by a direct call from the holder, so a holder that loses permit keeps a path.
- The token's [code](https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code) can never change: its only upgrade entrypoint reverts, and ownership is renounced.
