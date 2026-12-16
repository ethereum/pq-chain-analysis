[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SECTokenClaim: replace the signer before its account takes real code

Contract: SECTokenClaim 0x2d38968c159f86ccf44894e2889c86a3d09e8eb8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d38968c159f86ccf44894e2889c86a3d09e8eb8#code)

Why this severity: Nothing breaks unless the signer moves its account to real code, and the owner can replace it first.

What happens: SECTokenClaim releases SEC tokens on an ECDSA signature from the signer it stores; claims are open and it holds no SEC tokens. If that account takes real code its signatures are refused; an EIP-7702 delegation still works. The owner is also the signer and can replace that key with setSigner.

What the team can do: Replace the signer with setSigner before moving the current signer's account to real code.

Evidence:
- [claim](https://etherscan.io/address/0x2d38968c159f86ccf44894e2889c86a3d09e8eb8#code) recovers the signature with ECDSA and accepts only the signer it stores; no ERC-1271 path exists, and the contract holds no SEC tokens.
- [setSigner](https://etherscan.io/address/0x2d38968c159f86ccf44894e2889c86a3d09e8eb8#code) changes the signer, and only the owner can call it; the owner is [0x87b9…49d2](https://etherscan.io/address/0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2).
- The signer at the block is the same [0x87b9…49d2](https://etherscan.io/address/0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2), an account with an EIP-7702 delegation, which keeps working.
