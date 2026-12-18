[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Installing this delegate as real code stops signed calls

Contract: unnamed 0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e#code)

Why this severity: The account can keep its delegation. Installing this logic as real code breaks its own signature check.

What happens: This account delegates to logic that checks its own signature before making a call. Under EIP-8151 the delegation still works, but if the account installs this logic as real code, it cannot recover its own address and the call fails.

What the team can do: Keep the EIP-7702 delegation or choose logic that accepts a separate signing key before moving to real code.

Evidence:
- [The account](https://etherscan.io/address/0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e#code) points to the delegate through EIP-7702.
- [The delegate](https://etherscan.io/address/0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6#code) compares the recovered signer with the account address before calling the target.
