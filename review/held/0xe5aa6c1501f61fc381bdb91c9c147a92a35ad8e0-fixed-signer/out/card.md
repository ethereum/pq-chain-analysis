[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Presale signer key cannot be replaced once its account takes real code

Contract: HerPreSale 0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0#code)

Why this severity: Stops every purchase if the fixed signer takes real code; no function here can replace that signer.

Not fixed by the amended EIP-8151: third-party

What happens: Buyers send a signature from one signer key, set at deployment, to buy presale places. The owner cannot change that key. If the signer's account takes real code, every purchase reverts, and the buyer cannot make that account vouch. The sale runs at this block, and the contract holds no ETH.

What the team can do: Deploy a new presale with a new signer key before the signer's account takes real code; this one cannot change its signer.

Evidence:
- [The purchase's signature check](https://etherscan.io/address/0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0#code) compares the recovered address with the stored signer.
- [The signer's address](https://etherscan.io/address/0x1c2bfa53ae78433a443e6aaf460a066d14b2e730) has no code and has sent no transaction at this block.
- [The sale](https://etherscan.io/address/0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0#code) had 13 buyers and 26 units at this block.
