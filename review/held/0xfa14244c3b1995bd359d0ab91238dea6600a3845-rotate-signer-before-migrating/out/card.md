[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
wPIRL bridge validators must rotate keys before moving to real code

Contract: EternalStorageProxy 0xfa14244c3b1995bd359d0ab91238dea6600a3845
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x0da80978128007ae9d8c69f957b43062f641be99#code)

Why this severity: Nothing breaks unless a validator moves to real code, and the owner can replace its key first.

What happens: This bridge mints wPIRL on Ethereum when one of its three validators signs the transfer with ECDSA. A validator whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its validators and owner have sent nothing since June 2024.

What the team can do: Replace a validator's key with addValidator and removeValidator before that validator's account moves to real code.

Evidence:
- [executeSignatures](https://etherscan.io/address/0x0da80978128007ae9d8c69f957b43062f641be99#code) recovers each signature with ecrecover and requires the signer to be a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0xf82fddb81bb48b251d544b0b4b7402566403e39c#code) let the validator set's owner replace a validator.
