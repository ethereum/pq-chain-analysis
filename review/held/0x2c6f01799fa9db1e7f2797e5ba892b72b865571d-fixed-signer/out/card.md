[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed calls through this wallet stop if its fixed operator key takes real code

Contract: unnamed 0x2c6f01799fa9db1e7f2797e5ba892b72b865571d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 101 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x2c6f01799fa9db1e7f2797e5ba892b72b865571d#code)

Why this severity: Only the operator's signed path stops if its account takes real code; each account can still act by calling itself.

What happens: This is the code EIP-7702 accounts run. Its functions that send the account's tokens, NFTs or ETH need a signature from a key fixed in the code. That key has no real code, so the path is live. The account's own call skips the check, so nothing locks. If the key takes real code, those calls revert.

What the team can do: Keep the operator key's account free of real code, or deploy new code with another key before that key migrates.

Evidence:
- The [bytecode](https://etherscan.io/address/0x2c6f01799fa9db1e7f2797e5ba892b72b865571d#code) skips the signature when the caller is the address itself, else requires a recovery equal to the key written into it.
- Accounts [0x04bb…34c2](https://etherscan.io/address/0x04bb8a7b2e48ee7e88ddc84ced20145d1f2c34c2) and [0x2daa…8fdc](https://etherscan.io/address/0x2daae24682082436d09ebbc7867fb76089868fdc) run this code as an EIP-7702 delegation.
- The fixed [key](https://etherscan.io/address/0x135e7a48d77953da1f973602e0af24108de56bfb) holds no code and has never sent a transaction.
