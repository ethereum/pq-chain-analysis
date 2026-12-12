[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
TEST holders whose accounts take real code lose permit

Contract: Test 0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct approve call still works.

What happens: The TEST token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The signed path is live: a permit signed by a fresh key is accepted.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c#code) recovers the signer with ECDSA and requires it to equal the holder; nothing asks the holder's account.
- [approve](https://etherscan.io/address/0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c#code) sets the caller's own allowance without a signature.
