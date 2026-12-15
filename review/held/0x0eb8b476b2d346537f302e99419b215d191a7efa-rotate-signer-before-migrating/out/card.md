[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Offchain ENS resolver stops resolving if its gateway signers take real code

Contract: OffchainResolver 0x0eb8b476b2d346537f302e99419b215d191a7efa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code)

Why this severity: Breaks only if a gateway key moves to real code; the owner can add a new key and remove the old one.

What happens: This ENS resolver accepts an off-chain gateway's answer only when a key on its stored signer list signed it with ECDSA. If a listed key's account moves to real code, its answers stop counting; an EIP-7702 delegation keeps working. The owner can add and remove keys.

What the team can do: Add a new gateway signing key with setSigners, and sign with it, before a listed signer's account moves to real code.

Evidence:
- [resolveWithProof](https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code) recovers the gateway's signature with ECDSA and requires the signer to be on the stored list.
- [setSigners and removeSigner](https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code) let the owner change the list; [the deployment listed two keys](https://etherscan.io/tx/0xd844d4b63bf514aed7de6151682a8d255d856b9808551167802f28cb18e8fc51).
