[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account logic that checks a signature against the account itself

Contract: StealthReceiver 0xed05fb847fa0dee463d37107c56ec082e4385d6a
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xed05fb847fa0dee463d37107c56ec082e4385d6a#code)

Why this severity: The signed claim must recover to the account running the code; no ERC-1271 selector is in the code.

What happens: StealthReceiver's claimETH and claimERC20 pay out only if the signature recovers to the address running the code. An account given this delegation accepts its own key's signature and refuses another key's.

What the team can do: Sweep with the account's own key signature before moving an account that runs this code to real code.

Evidence:
- [claimETH](https://etherscan.io/address/0xed05fb847fa0dee463d37107c56ec082e4385d6a#code) compares the recovered signer with the account itself.
