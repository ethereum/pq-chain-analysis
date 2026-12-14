[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ReserveOracle reports stop for attesters whose accounts take real code

Contract: ReserveOracle 0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e#code)

Why this severity: A report needs an attester's ECDSA signature; the owner can replace the attester before it migrates.

What happens: ReserveOracle accepts a report only with ECDSA signatures from its attester set. A junk signature is refused; the owner sets the attesters with setAttester. An attester whose account takes real code stops counting; the owner can replace it. No report has ever been posted: the oracle is dormant.

What the team can do: Replace each attester with setAttester before its account takes real code, or reports stop.

Evidence:
- [postReserve](https://etherscan.io/address/0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e#code) recovers each signature with ECDSA and requires it to be an attester's.
- [setAttester](https://etherscan.io/address/0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e#code) is owner-gated and the owner is the attester set at this block.
