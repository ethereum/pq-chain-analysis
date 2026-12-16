[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CryptoCareMinter minting stops if its minter account takes real code

Contract: CryptoCareMinter 0xa14b7684e69def7005af3a1df99fccb71476cabc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa14b7684e69def7005af3a1df99fccb71476cabc#code)

Why this severity: A minter whose account takes real code stops being accepted; the owner can replace the key with updateMinter.

What happens: CryptoCareMinter mints a token when an ECDSA signature recovers the stored minter. The stored minter is unset at the block, so it is dormant; the owner can set one with updateMinter. If the minter's account takes real code, minting stops until it is replaced; an EIP-7702 delegation keeps working.

What the team can do: Use updateMinter to replace any minter key before its account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xa14b7684e69def7005af3a1df99fccb71476cabc#code) recovers the signer with ecrecover in mintTo and compares it with the stored minter address.
- The [owner](https://etherscan.io/address/0x9a3a91237b12bac057981f35da514a199502efd2) can call updateMinter to replace the stored minter.
- At the block [minterAddress and tokenContract](https://etherscan.io/address/0xa14b7684e69def7005af3a1df99fccb71476cabc#readContract) both return zero.
