[HIGH] Breaks when another party migrates · candidate  (as of 2026-11-18)
Honest DKG submitters can be slashed if a signer's account takes real code

Contract: unnamed 0x66efd63942809d8be972bcfac6bd8c0ed42e13ba
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x66efd63942809d8be972bcfac6bd8c0ed42e13ba#code)

Why this severity: A signer can void a submitted result by taking real code; the submitter loses stake unless the registry is upgraded.

What happens: This validator re-checks operators' signatures on a key-generation result when someone challenges it in its wallet registry. If a signer's account takes real code after submission, the honest submitter is slashed 400 WBGL. Its pool has no operators and no key generation has ever run.

What the team can do: Upgrade the registry to check result signatures at submission, or stop treating a signer's real code as a malicious result.

Evidence:
- This [validator](https://etherscan.io/address/0x66efd63942809d8be972bcfac6bd8c0ed42e13ba#code) recovers each signature and rejects the result unless it is the operator's address.
- Its [registry](https://etherscan.io/address/0x307e44e2a4d983f7f6b5d0aa4e7c28bf5480f65a#code) treats a rejected or reverted check as a malicious result and seizes 400e18 units of the submitter's stake.
