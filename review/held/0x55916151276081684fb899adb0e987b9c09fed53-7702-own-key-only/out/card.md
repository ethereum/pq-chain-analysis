[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
The account loses signature validation if it installs its delegate as real code

Contract: unnamed 0x55916151276081684fb899adb0e987b9c09fed53
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x55916151276081684fb899adb0e987b9c09fed53#code)

Why this severity: Delegation still works. Installing this logic as real code prevents recovery of the account's own address.

What happens: This account delegates its signature checks to logic that accepts only signatures from the account itself. EIP-8151 still allows that recovery under delegation. If the holder installs this logic as real code, the check rejects the holder's signatures.

What the team can do: Keep the delegation or switch to logic that accepts a separate signing key before moving to real code.

Evidence:
- The [account](https://etherscan.io/address/0x55916151276081684fb899adb0e987b9c09fed53#code) has an EIP-7702 delegation.
- The [delegate](https://etherscan.io/address/0x77f0daa0d6c527876b99b2f6a18484b563608ed3#code) returns the ERC-1271 success value only when recovery gives the account address.
