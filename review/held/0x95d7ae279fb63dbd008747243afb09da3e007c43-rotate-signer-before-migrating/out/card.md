[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Staking contract's withdrawal signer must be replaced before it takes real code

Contract: unnamed 0x95d7ae279fb63dbd008747243afb09da3e007c43
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x95d7ae279fb63dbd008747243afb09da3e007c43#code)

Why this severity: Withdrawals stop if the stored signer moves to real code; the owner can replace that key first.

What happens: This staking contract pays withdrawals only on a signature from one stored signer key, which the owner can replace. If that key's account takes real code, withdrawals fail; an EIP-7702 delegation keeps working. It is dormant: its staking token is itself, stake reverts and no credential exists.

What the team can do: Replace the signer with setSigner before the signer's account moves to real code.

Evidence:
- The [contract's code](https://etherscan.io/address/0x201c55b23bd84e8900c8d3dee52bfcaa2d24254f#code) recovers the signer with ecrecover and compares it with the stored signer, else it reverts with "signer error".
