[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ensuro forwarder refuses executors whose accounts move to real code

Contract: ERC2771ForwarderAccount 0x62e4790f5c7ea5d327f20108dc698b7bb2d023e9 · project ensuro
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x101deab893c3eef3e705e771edc2a0245addec73#code)

Why this severity: Dormant; breaks only if an executor moves to real code, and the managing Safe can register a new executor first.

What happens: This Ensuro account forwards a call to an executor's registered lending target in that executor's name, when the executor signs with ECDSA. An executor whose account moves to real code is refused; an EIP-7702 delegation keeps working. It is dormant: the target now trusts another forwarder.

What the team can do: If this forwarder is used again, have the Safe add a new executor before an executor's account moves to real code.

Evidence:
- [_isAuthorized](https://etherscan.io/address/0x101deab893c3eef3e705e771edc2a0245addec73#code) accepts a user operation only if the ECDSA signer is the named executor with that target registered.
- [addExecutor](https://etherscan.io/address/0x101deab893c3eef3e705e771edc2a0245addec73#code) sets an executor's target; on this proxy only a 3-of-4 Safe holds the role to run it, with an 18-hour delay.
- The [lending target](https://etherscan.io/address/0x5fe11f30647899dca35f9f2f62b8c51856ae33e6#readProxyContract) trusts another forwarder at the block; this account may not call its forward functions.
