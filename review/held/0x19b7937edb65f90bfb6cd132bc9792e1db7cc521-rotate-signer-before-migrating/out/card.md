[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Album claims stop if the backend signer key moves to real code

Contract: MetamorphicGG 0x19b7937edb65f90bfb6cd132bc9792e1db7cc521
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x19b7937edb65f90bfb6cd132bc9792e1db7cc521#code)

Why this severity: Nothing breaks unless the backend signer moves to real code; the owner can replace that key first.

What happens: This NFT contract mints an album to a caller who presents an ECDSA signature from one stored backend signer key. If that key's account takes real code, claims fail until the owner sets a new key; an EIP-7702 delegation keeps working. No album has been minted yet, out of a cap of 10.

What the team can do: Replace the backend signer with setBackendSigner before moving that key's account to real code.

Evidence:
- [claimAlbum](https://etherscan.io/address/0x19b7937edb65f90bfb6cd132bc9792e1db7cc521#code) requires the recovered address to equal the stored backendSigner.
- [setBackendSigner](https://etherscan.io/address/0x19b7937edb65f90bfb6cd132bc9792e1db7cc521#code) lets the owner, a plain account, replace that key.
