[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
KEY mint gate's attestation signer must rotate before moving to real code

Contract: KEYMintGate 0x63616ef7e321c2c1ebadf248e405f310c0272f0d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x63616ef7e321c2c1ebadf248e405f310c0272f0d#code)

Why this severity: Mints stop if the signer's account takes real code; the owner can replace the signer first.

What happens: This gate mints KEY to a caller who pays a fee and brings an attestation signed by one stored ECDSA key. It is dormant: the token takes mints from another gate, which its owner can point back here. If the signer's account takes real code, every mint here fails; an EIP-7702 delegation keeps working.

What the team can do: Replace the attestation signer with setAttestationSigner before moving that signer's account to real code.

Evidence:
- [mintWithAttestation](https://etherscan.io/address/0x63616ef7e321c2c1ebadf248e405f310c0272f0d#code) requires the ecrecover result to equal the stored attestationSigner.
- [setAttestationSigner](https://etherscan.io/address/0x63616ef7e321c2c1ebadf248e405f310c0272f0d#code) lets the owner, a plain key account, install a new signer.
