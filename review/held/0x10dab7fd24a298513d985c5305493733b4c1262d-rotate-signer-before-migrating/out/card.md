[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token whitelist signer must be replaced before its account takes real code

Contract: LendOperation 0x10dab7fd24a298513d985c5305493733b4c1262d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x10dab7fd24a298513d985c5305493733b4c1262d#code)

Why this severity: Signed whitelisting stops only if the signer's account takes real code; the owner's Safe can replace the signer first.

What happens: This token moves only between whitelisted addresses. Anyone can whitelist an address with a backend signer's ECDSA signature; that signer has no code at the block. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can still whitelist by minting.

What the team can do: Have the owner diamond's Safe add a facet that calls updateBackendSigner, and replace the signer before it takes real code.

Evidence:
- [whitelistUser](https://etherscan.io/address/0x10dab7fd24a298513d985c5305493733b4c1262d#code) recovers the signature with ecrecover and requires it to equal the stored backendSigner.
- [updateBackendSigner](https://etherscan.io/address/0x10dab7fd24a298513d985c5305493733b4c1262d#code) is for the owner only; the owner is a diamond contract run by a Safe that needs 2 signatures.
