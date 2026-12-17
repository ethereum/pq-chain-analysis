[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Replace the wallet owner before the owner's account takes real code

Contract: Wallet 0x9c389cda6e651b3d10c4fda48af4badc903989b7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code)

Why this severity: Works until the owner's account takes real code; the owner can set a new owner with changeOwner first.

What happens: This ERC-4337 wallet runs calls and token transfers from its stored EntryPoint after an ECDSA recovery equals the owner. If the owner's account takes real code, signatures stop recovering and user operations fail; an EIP-7702 delegation still works. The owner can call changeOwner first.

What the team can do: Call changeOwner to set a new owner before moving the current owner's account to real code.

Evidence:
- [validateUserOp](https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code) recovers the user operation signature with ECDSA and accepts it only when it equals the stored owner.
- [changeOwner](https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code) lets the current owner set a new owner; the owner is an account without code that has sent transactions.
- [execute](https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code) and transferToken accept calls only from the stored EntryPoint.
