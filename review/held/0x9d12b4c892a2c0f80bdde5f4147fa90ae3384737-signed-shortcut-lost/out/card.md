[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Token permit stops working for holders whose accounts take real code

Contract: unnamed 0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 4 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code)

Why this severity: Breaks only if a holder moves its account to real code, and approve still does the same.

What happens: This ERC-20 token, which names itself Ethereum (ETH), lets a holder approve a spender by an ECDSA permit signature or by calling approve directly. A holder whose account takes real code can no longer use permit and still has approve; an EIP-7702 delegation keeps permit working.

What the team can do: Tell holders that an account with real code must call approve itself; its permit signatures stop counting.

Evidence:
- [permit](https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code) recovers the signer with ecrecover and requires it to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code) sets the same allowance for the caller through the same internal step, with no signature.
