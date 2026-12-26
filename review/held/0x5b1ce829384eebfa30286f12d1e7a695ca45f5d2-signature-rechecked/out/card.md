[HIGH] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Orchestrators lose winning tickets whose sender's account takes real code

Contract: ManagerProxy 0x5b1ce829384eebfa30286f12d1e7a695ca45f5d2 · project livepeer
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808#code)

Why this severity: A winning ticket stops paying once its sender's account takes real code; a live owner can upgrade the target.

What happens: Livepeer's mainnet ticket broker pays orchestrators the winning tickets a sender signed, and checks that signature only when they redeem. A sender whose account takes real code first voids its tickets and can still withdraw its deposit. It is paused at the block; its owner can unpause it.

What the team can do: Keep it paused, or upgrade its target to ask senders with real code through ERC-1271 before unpausing it.

Evidence:
- [isValidTicketSig](https://etherscan.io/address/0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808#code) accepts a ticket only if ECDSA recovers its sender; it asks the sender no other way.
- [withdraw](https://etherscan.io/address/0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808#code) pays a sender's deposit and reserve to the caller after its unlock period, with no signature.
- [Every ticket and deposit function](https://etherscan.io/address/0x6f582e2bb19ac31d4b1e6edd0c2efeabd700f808#code) reverts while the Controller is paused, as it is at the block.
