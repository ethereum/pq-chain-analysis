[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
uBTC bridge executors must rotate their keys before moving to real code

Contract: AtomicMintContract 0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code)

Why this severity: Nothing breaks unless executors move to real code; they can sign in a new executor set first.

What happens: This bridge mints and burns tokens when two of its three executors sign a request with ECDSA. An executor whose account takes real code stops counting; an EIP-7702 delegation keeps working. No token is registered, so nothing can be minted or burned until the admin adds one.

What the team can do: Replace any executor key with updateExecutors at least 1.5 days before moving that executor's account to real code.

Evidence:
- [The verified code](https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code) recovers each executor's signature with ECDSA and needs the threshold, two at the block.
- [updateExecutors](https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code) installs a set signed by the current executors, active 1.5 to 5 days later; the admin can also upgrade.
