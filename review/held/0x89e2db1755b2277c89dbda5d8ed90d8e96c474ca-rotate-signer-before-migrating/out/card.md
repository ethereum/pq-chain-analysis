[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
HZNToken's signed mints stop if its fixed signer takes real code

Contract: HZNToken 0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca#code)

Why this severity: Breaks only if the fixed signer's account takes real code; no function replaces the key, so only a new deployment can.

What happens: Both signed mints accept an ECDSA signature that must recover to one fixed signer address; no function changes it. Minting is open: 111 of 1,000 tokens are minted and both start times are past. If the signer's account takes real code, both signed mints revert; an EIP-7702 delegation keeps working.

What the team can do: Keep the signer's account free of real code; if it must take real code, deploy a new contract with a new signer first.

Evidence:
- [Verified source](https://etherscan.io/address/0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca#code) recovers each mint signature with ECDSA and requires the signer address fixed in its code.
- [The signer](https://etherscan.io/address/0x8983B079f9bD27F6Aec4bd637016b22b0E80D729) is an account without code; no function changes it, and the code never asks a contract to validate the signature.
- [111 of 1,000 tokens](https://etherscan.io/address/0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca#code) are minted and both sale start times are past, so the signed mints are open.
