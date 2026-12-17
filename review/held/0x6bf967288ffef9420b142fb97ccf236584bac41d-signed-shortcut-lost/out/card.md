[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
stUSDe permits stop working for holders whose accounts take real code

Contract: StakedUSDeV2 0x6bf967288ffef9420b142fb97ccf236584bac41d
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code)

Why this severity: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.

What happens: This stUSDe vault token lets holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. At the block the vault has 384.96 stUSDe outstanding and holds 384.96 USDe.

What the team can do: Tell holders whose accounts take real code to approve spenders by calling approve directly.

Evidence:
- [permit](https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code) recovers the signer with ECDSA and requires it to be the holder.
- [approve](https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code) sets the caller's allowance with no signature; a holder with real code can still call it.
- The [vault](https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code) has 384.96 stUSDe outstanding and holds 384.96 USDe at the block.
