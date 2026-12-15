[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
User withdrawal permits stop if the signer key's account takes real code

Contract: WithdrawalManager 0xec8978ee9442c56f369f5825bd3c235b790074e6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa23c633cf0f11b42e26f22101fda63b740bbdd4b#code)

Why this severity: Breaks only if the permit signer's account takes real code; the default admin can replace that key first.

What happens: This proxy pays out withdrawals; a user claims one with a permit that the holder of the permit signer role signs with ECDSA. If that key's account takes real code, permits stop; an EIP-7702 delegation keeps working, and the admin role still pays withdrawals directly.

What the team can do: Grant the permit signer role to a new key and revoke the old one before the signer's account takes real code.

Evidence:
- [userWithdraw](https://etherscan.io/address/0xa23c633cf0f11b42e26f22101fda63b740bbdd4b#code) recovers the permit's signer with ECDSA and requires that it holds the permit signer role.
- The [default admin](https://etherscan.io/address/0x0a0cf031b76de93e425caef2f922cf7805cf19c1) can grant the permit signer role to a new key and revoke the old one.
