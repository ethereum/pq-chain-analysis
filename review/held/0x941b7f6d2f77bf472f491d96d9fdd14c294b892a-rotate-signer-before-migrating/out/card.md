[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Atonomi crowdsale stops KYC-signed buys if its signer account takes real code

Contract: KYCCrowdsale 0x941b7f6d2f77bf472f491d96d9fdd14c294b892a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x941b7f6d2f77bf472f491d96d9fdd14c294b892a#code)

Why this severity: The KYC signer key stops matching once its account takes real code; the owner can replace the key first.

What happens: Non-whitelisted buyers need an ECDSA-signed KYC payload matching signerAddress. The sale ended in 2018 and met its goal, so purchases revert; the owner can extend the end time and reopen it. If the signer's account takes real code, EIP-8151 breaks its signatures until the owner replaces the key.

What the team can do: Replace the KYC signer key with setSignerAddress before that signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x941b7f6d2f77bf472f491d96d9fdd14c294b892a#code) recovers the KYC payload signature with ECDSA and requires it to equal signerAddress; whitelisted callers skip this check.
- `setSignerAddress` replaces signerAddress and is owner-only; the [owner](https://etherscan.io/address/0x7bb187351421c3affda57c7a5132e304f73167c8) is a 3-of-5 multisig.
- [setEndsAt](https://etherscan.io/address/0x941b7f6d2f77bf472f491d96d9fdd14c294b892a#code) is owner-only; the sale ended in 2018 and met its goal, so purchases revert now, but the owner can set a future end time and the state becomes Funding.
