[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallkanda edition minting stops if its operator key moves to real code

Contract: EditionsRegistry 0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f · project wallkanda
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x331d1793b29866659ef9ab6635028c176c58ce06#code)

Why this severity: Minting works until an operator account takes real code; the owner can add a new operator first.

What happens: This NFT editions contract mints a new edition when an operator key has signed the user's address and data, checked with ECDSA. If an operator account moves to real code, the mints it signs fail; an EIP-7702 delegation keeps working. Minting is not paused; no edition has been minted since June 2022.

What the team can do: Add a new operator key with addOperators and remove the old one before an operator account moves to real code.

Evidence:
- [requireOperatorSignature](https://etherscan.io/address/0x331d1793b29866659ef9ab6635028c176c58ce06#code) accepts a mint when the address ecrecover returns is a stored operator.
- [addOperators and removeOperators](https://etherscan.io/address/0x331d1793b29866659ef9ab6635028c176c58ce06#code) let the owner, a key without code, change the operators.
