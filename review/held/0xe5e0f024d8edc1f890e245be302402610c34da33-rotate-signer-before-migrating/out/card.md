[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Automated swaps stop for session keys whose accounts take real code

Contract: PolicyExecutor 0xe5e0f024d8edc1f890e245be302402610c34da33
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xe5e0f024d8edc1f890e245be302402610c34da33#code)

Why this severity: Breaks only if a session key's account moves to real code; its user can revoke that session and set a new key.

What happens: This contract lets an authorized keeper swap a user's tokens within the user's limits, if the session key the user chose signs the swap with ECDSA. If that key's account takes real code, its swaps stop; an EIP-7702 delegation keeps working.

What the team can do: Revoke the session and create one with a new session key before that key's account moves to real code.

Evidence:
- [_validateAndPrepare](https://etherscan.io/address/0xe5e0f024d8edc1f890e245be302402610c34da33#code) recovers the signer with ECDSA and requires it to equal the session's stored key.
- [revokeSession and createSession](https://etherscan.io/address/0xe5e0f024d8edc1f890e245be302402610c34da33#code) let the user end a session and open one with another key.
