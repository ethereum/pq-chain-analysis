[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USLT permit stops for an account that takes real code; approve keeps working

Contract: USLT 0xfc2cd86ff00ebed8799eed86ddea97145d8d473f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The USLT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has no supply at the block, and its admin can still grant the minting role.

What the team can do: Tell future holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#readContract) has no supply at the block, so no one holds it.
