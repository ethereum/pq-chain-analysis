[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Holders of the test token whose accounts take real code lose permit

Contract: test 0xdba9c3de0d41a4247d74ca17b1a098366fcd9314
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 9 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xdba9c3de0d41a4247d74ca17b1a098366fcd9314#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The token named test lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xdba9c3de0d41a4247d74ca17b1a098366fcd9314#code) recovers the signer with ECDSA and must equal the holder named in the call.
- [approve](https://etherscan.io/address/0xdba9c3de0d41a4247d74ca17b1a098366fcd9314#code) sets the caller's allowance without a signature.
