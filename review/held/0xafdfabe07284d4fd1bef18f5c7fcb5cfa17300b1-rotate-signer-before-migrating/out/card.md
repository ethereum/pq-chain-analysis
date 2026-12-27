[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
QUTIE pack mint signer key must be replaced before it moves to real code

Contract: QUTIEPacks 0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code)

Why this severity: Signed mints and pack opening break only if the signer key moves to real code; the owner can replace it.

What happens: This pack NFT accepts its signed mint, and opens packs, only with a backend signature that must recover to one stored signer key. If that key's account takes real code, both are refused until the owner sets a new key; an EIP-7702 delegation keeps working. Minting is closed today and no pack exists.

What the team can do: Set a new signer with updateSigner before moving the owner and signer account to real code.

Evidence:
- [mintPack and revealPackOpening](https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code) recover the signature with ECDSA and require it to equal signerAddress.
- [updateSigner](https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code) lets the owner replace the key; the owner and the signer are the same account without code.
- At the block the [contract](https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code) is in its closed phase with no pack minted; the owner can open it with setMintPhase.
