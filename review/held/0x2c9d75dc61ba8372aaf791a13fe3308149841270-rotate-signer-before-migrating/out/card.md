[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Claim-signing operator keys must rotate before their accounts take real code

Contract: ReferralFeeVaultUpgradeable 0x2c9d75dc61ba8372aaf791a13fe3308149841270
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x22ac91ba36eec6cf53a026b263bc48034f7eada1#code)

Why this severity: Nothing breaks unless an operator moves its account to real code, and the admin can replace that key before it does.

What happens: The vault pays a claim only against an operator's ECDSA signature. An operator whose account takes real code stops counting, so its claims fail; another operator can sign them, or the admin can replace the key. Operator accounts are listed, it is not paused, and no balance is credited yet.

What the team can do: Replace any operator key with setOperators before moving that operator's account to real code.

Evidence:
- [ClaimValidator](https://eth.blockscout.com/address/0x22ac91ba36eec6cf53a026b263bc48034f7eada1?tab=contract) recovers each claim signature with ECDSA and accepts only an operator on its list; the code has no ERC-1271 check.
- [setOperators](https://eth.blockscout.com/address/0x22ac91ba36eec6cf53a026b263bc48034f7eada1?tab=contract) needs the default admin role, held by a 2-of-3 Safe that also owns the proxy's upgrade admin.
- [The vault](https://eth.blockscout.com/address/0x2c9d75dc61ba8372aaf791a13fe3308149841270?tab=contract) lists three operator accounts with no code (three read), is not paused, and has credited nothing.
