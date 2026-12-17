[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gen token holders whose accounts take real code lose permit

Contract: Gen 0x67514862195ba8906eb9cd0d4ae90287fd4b0b44
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xda34e7caac220f95b4aef0a46fcaaf86663c554d#code)

Why this severity: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.

What happens: This token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

What the team can do: Tell Gen holders whose accounts will take real code to set allowances with approve; permit stops working for them.

Evidence:
- [permit](https://etherscan.io/address/0xda34e7caac220f95b4aef0a46fcaaf86663c554d#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xda34e7caac220f95b4aef0a46fcaaf86663c554d#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/token/0x67514862195ba8906eb9cd0d4ae90287fd4b0b44) has 100,000,000 tokens in supply; one account holds about 82.37 million and the contract holds none of the supply.
