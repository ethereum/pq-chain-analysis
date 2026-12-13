[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
sThUSD holders whose accounts take real code lose the permit shortcut

Contract: sThUSD 0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f · project tharwa-finance
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f#code)

Why this severity: Nothing breaks unless a holder moves its account to real code, and approve still works for it.

What happens: This vault's share token lets a holder approve a spender by signed permit or a direct approve. permit recovers the signature with ECDSA and requires it to equal the holder, so a holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps it working.

What the team can do: Tell holders that permit fails once their account takes real code, and approve from that account still works.

Evidence:
- [permit](https://etherscan.io/address/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f#code) recovers the signer with ECDSA and requires it to equal the holder, with no ERC-1271 signature check beside it.
- [approve](https://etherscan.io/address/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f#code) sets the caller's own allowance without a signature.
- [This vault](https://etherscan.io/token/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f) holds 88,981.86 thUSD against 56,405.22 sThUSD outstanding; 14 transfers of the shares were logged in the 90 days to the block, the last in block 26,278,800.
