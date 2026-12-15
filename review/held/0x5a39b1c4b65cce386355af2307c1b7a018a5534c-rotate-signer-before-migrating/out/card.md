[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Libes entrants lose signed cancels if the owner key moves to real code

Contract: LibesEntryV2 0x5a39b1c4b65cce386355af2307c1b7a018a5534c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x188247d40ca842b213731cdec9dad7f39e4d60e9#code)

Why this severity: Breaks only if the owner account takes real code; the owner can hand ownership to another key first.

What happens: An entrant cancels a tournament entry with an approval signed by the owner key, checked with ECDSA. If the owner account takes real code, those approvals fail; the owner or an operator can still unlock tokens directly. All six entries are in ended tournaments.

What the team can do: Transfer ownership to a key that stays an ordinary account before the owner account moves to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x188247d40ca842b213731cdec9dad7f39e4d60e9#code) recovers the cancel approval with ECDSA and requires it to come from the owner.
- The [owner](https://etherscan.io/address/0xf7a89bedad38780ad784bd1e0dbdf520382992f9) is an ordinary account today and can pass ownership on with transferOwnership.
