[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Bridge claims sent with tight gas limits fail once signature checks cost more

Contract: HypersnapBridge 0x49b5a631f54927c0007232844f06fe18cbf69786
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 16,799 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code)

Why this severity: A real claim fails under EIP-8151 at its sender's gas limit; a new gas estimate fixes it.

What happens: The bridge mints SNAP to a claimant who shows a Merkle proof; the first claim at a new root also checks the owner's ECDSA signature. A real claim sent with little gas to spare reverts under EIP-8151, where that check costs more.

What the team can do: Re-estimate claim gas limits under EIP-8151 wherever your app or relayer sets them; a claim that advances the root costs more.

Evidence:
- [claim](https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code) recovers the owner's signature when it advances the root, with no fixed gas amount.
- [A real claim](https://etherscan.io/tx/0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239) succeeded on chain and reverts when replayed under EIP-8151.
