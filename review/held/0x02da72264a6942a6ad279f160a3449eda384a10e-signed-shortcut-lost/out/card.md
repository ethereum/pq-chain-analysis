[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Stablecoin permit fails for holders whose accounts take real code

Contract: Stablecoin 0x02da72264a6942a6ad279f160a3449eda384a10e
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code)

Why this severity: A way of signing is lost for holders whose accounts take real code; approve by direct call remains, nothing is locked.

What happens: A holder sets a spender allowance by signed permit or by calling approve. Permit recovers the holder's address with ecrecover, which returns nothing for accounts with real code, so those holders cannot use permit; approve still works. Nothing is minted at the block (supply 0); the owner can mint.

What the team can do: Tell holders that a permit call fails once their account takes real code; approve by direct call still works.

Evidence:
- The [permit function](https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code) recovers the holder's address with ecrecover and requires it to equal the holder argument.
- approve sets an allowance for the calling account with no signature ([verified source](https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code)).
- At the block [totalSupply](https://etherscan.io/address/0x02da72264a6942a6ad279f160a3449eda384a10e#readContract) reads 0 and the token is not paused.
