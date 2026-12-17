[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CBRL holders whose accounts take real code lose permit

Contract: BRC_ERC20 0x6df49a278d899e71a811a97bdeafd07890cafc57
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xaacf1e66b727554dfab4622902f0ad7e82d6db18#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The CBRL token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use at the block, with a supply of 27.109543 CBRL.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xaacf1e66b727554dfab4622902f0ad7e82d6db18#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xaacf1e66b727554dfab4622902f0ad7e82d6db18#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x6df49a278d899e71a811a97bdeafd07890cafc57#code) is in use at the block: symbol CBRL, totalSupply 27.109543, and its implementation slot holds the verified BRC_ERC20 code.
