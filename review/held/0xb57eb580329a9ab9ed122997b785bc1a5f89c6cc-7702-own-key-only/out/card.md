[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
This account loses signature validation if it adopts its delegate as real code

Contract: unnamed 0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc#code)

Why this severity: Delegation keeps working. The same logic as real code cannot recover the account’s own address.

What happens: This account delegates to a wallet that validates signatures by recovering the account’s own address. EIP-8151 still allows that check under delegation. If the account installs the same logic as real code, its signatures fail validation.

What the team can do: Keep the delegation or switch to logic that accepts another key before adopting real code.

Evidence:
- [The account](https://etherscan.io/address/0xb57eb580329a9ab9ed122997b785bc1a5f89c6cc#code) delegates under EIP-7702.
- [The delegate](https://etherscan.io/address/0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2#code) compares the recovered signer with the account address before accepting a signature.
