[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
The Verifier's only attester must rotate its key before moving to real code

Contract: Verifier 0x4d14355c3fc905446908d70190eadf36f34db711
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1b01666a3a026df6168fa7a1dd13a80238cf862c#code)

Why this severity: Breaks only if the only attester moves its account to real code; replacing it needs a scheduled 86,400-second add.

What happens: Private transfers and merges need an attestation from a key in its attester set. The only attester ever set is one key, so if its account takes real code, transact and merge revert for everyone. The owner can replace it only through a scheduled, day-long operation; rage exit needs no attestation.

What the team can do: Schedule a replacement attester before the key's account takes real code; revoking is immediate, adding one waits 86,400 seconds.

Evidence:
- [_checkAttestation](https://etherscan.io/address/0x1b01666a3a026df6168fa7a1dd13a80238cf862c#code) recovers the signer with ECDSA and requires attesters[signer]; transact and merge both call it.
- [The proxy](https://etherscan.io/address/0x4d14355c3fc905446908d70190eadf36f34db711#code) lists 0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2 as the only attester ever set, a key with no code, and is not paused at the block.
- [addAttester and revokeAttester](https://etherscan.io/address/0x1b01666a3a026df6168fa7a1dd13a80238cf862c#code) are owner-only; through the owner's AccessManager, Safe 0xF3a6cea2 can revoke at once but add a key only after an 86,400-second scheduled operation.
