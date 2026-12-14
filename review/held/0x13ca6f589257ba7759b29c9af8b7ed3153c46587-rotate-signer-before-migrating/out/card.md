[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentOperator's signer key must be rotated before that account takes real code

Contract: PaymentOperator 0x13ca6f589257ba7759b29c9af8b7ed3153c46587 · project walletconnect
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd275f00ee101d0d498b26e7ff73a66443f898f18#code)

Why this severity: Charges stop once the signer key's account takes real code; the admin can move the role to a new key first.

What happens: PaymentOperator charges only when a signature over the payment details recovers to its signer key. That key has no code today. Once its account takes real code, recovery returns nothing and its charges revert until the admin moves the role to a new key. The contract is not paused.

What the team can do: Rotate the signer role to a key with no code before the current signer account takes real code.

Evidence:
- [charge](https://etherscan.io/address/0xd275f00ee101d0d498b26e7ff73a66443f898f18#code) recovers the signer from the payment hash and requires the signer role.
- The key [0x738a797fc76d43bc0a5c83e913a5c51f27ea5496](https://etherscan.io/address/0x738a797fc76d43bc0a5c83e913a5c51f27ea5496) holds the signer role and has no code.
- A payment was charged through the operator at [block 25,737,496](https://etherscan.io/tx/0xfc86509d596265425432fa419a4b1b3ce5ddceefbd2d9268f5bd0799c05d9cd0).
