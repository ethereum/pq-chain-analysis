[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Account accepts only its own key; signatures stop if it takes real code

Contract: unnamed 0x06a8379de0868b95de1491007c928ef038c30ef3
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x06a8379de0868b95de1491007c928ef038c30ef3#code)

Why this severity: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation its signatures still count.

What happens: This account runs ERC-4337 account logic through an EIP-7702 delegation, which keeps working. The logic acts only for the EntryPoint, on a user operation signed by the account's own key. If the account took this logic as real code, its own key would recover nothing.

What the team can do: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.

Evidence:
- [The logic](https://etherscan.io/address/0x3e46b3b413c31dda037ca8a780883495aceac226#code) approves a user operation only when ECDSA returns the account's own address; another key's signature fails.
- [execute and executeBatch](https://etherscan.io/address/0x3e46b3b413c31dda037ca8a780883495aceac226#code) refuse every caller but the EntryPoint, even the account itself; owner() returns the account.
- [The account](https://etherscan.io/address/0x06a8379de0868b95de1491007c928ef038c30ef3) delegates to this logic, has nonce 2, and holds no ETH and no EntryPoint deposit.
