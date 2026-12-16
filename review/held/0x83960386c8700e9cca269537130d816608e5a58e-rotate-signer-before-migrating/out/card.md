[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Farm's signed staking boost stops if its owner account takes real code

Contract: MagicFarmStaking 0x83960386c8700e9cca269537130d816608e5a58e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xba06e62183cbfcd139048407cc5a58c9cdc6f86a#code)

Why this severity: Nothing breaks until the owner account takes real code; the owner can transfer ownership first.

What happens: The farm counts six stakers and holds MNRY. A signed stake grants a boost when a signature recovers to the owner. If the owner has real code, recovery returns nothing and that path stops; an EIP-7702 delegation still works. The owner can transfer ownership first; direct staking and withdrawals work.

What the team can do: Have the owner transfer ownership to a new EOA with transferOwnership before that account takes real code.

Evidence:
- [verified source](https://etherscan.io/address/0xba06e62183cbfcd139048407cc5a58c9cdc6f86a#code) recovers each signed stake with ECDSA and compares the signer with owner().
- The [owner](https://etherscan.io/address/0xd1f016cd55f44865d287070f82614a87be19dd45) account has no code today; transferOwnership lets it hand ownership to a new account first.
