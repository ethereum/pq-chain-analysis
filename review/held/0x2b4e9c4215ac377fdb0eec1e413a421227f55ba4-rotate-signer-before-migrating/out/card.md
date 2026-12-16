[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Minting stops for buyers if the signer's account takes real code

Contract: TropyverseLand 0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.

What happens: Buyers mint TropyverseLand NFTs with an ECDSA signature from a stored signer key the owner can replace. If the signer's account takes real code, public minting reverts until the owner sets a new key; an EIP-7702 delegation still works. The sale is active and no tokens have been minted yet.

What the team can do: Replace the signer key with setSignerAddress before the signer's account takes real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4#code) recovers the signer with ECDSA and requires it to equal the stored signer address; both public mint functions call it.
- [The owner](https://etherscan.io/address/0xba2c54bb9859e3fcfef965bc851a0edee6141f42) can replace the signer key with setSignerAddress.
- The stored [signer account](https://etherscan.io/address/0xabaf95265227261607d3c6ec197756557f3522b1) holds an EIP-7702 delegation; the sale is active and no tokens have been minted.
