[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FSushi airdrop signer must be replaced before its account takes real code

Contract: FSushiAirdrops 0xf0043cc3a57c420e7ae9d85999896db6348551a4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf0043cc3a57c420e7ae9d85999896db6348551a4#code)

Why this severity: Claims stop once the signer's account takes real code; the owner can set a new signer with updateSigner.

What happens: It mints FSushi to airdrop claimers whose claim carries an ECDSA signature from one stored signer key. If that key's account takes real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working. No airdrop is added yet, so no claim works now; the owner can add one.

What the team can do: Set a new signer with updateSigner before the current signer's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0xf0043cc3a57c420e7ae9d85999896db6348551a4#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [updateSigner](https://etherscan.io/address/0xf0043cc3a57c420e7ae9d85999896db6348551a4#code) lets the owner replace the signer with an address that has no code.
