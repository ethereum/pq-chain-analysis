[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FracturedApes presale minting stops if its fixed signer takes real code

Contract: FracturedApesNFT 0x2d4eba7c029078a70b82ae87d42fd97e48784a96
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d4eba7c029078a70b82ae87d42fd97e48784a96#code)

Why this severity: If the fixed whitelist signer's account takes real code, presale minting fails and no function can replace the key.

What happens: Presale minting needs a signature from one signer key set at deployment, with no way to change it. 270 of 10,000 NFTs are minted and public minting is enabled; presale is off, but the owner can switch back. If the signer's account takes real code, presale fails; an EIP-7702 delegation still works.

What the team can do: Have the signer's holder keep that account free of real code, or keep presale off with setOnlyWhitelisted(false).

Evidence:
- The [verified source](https://etherscan.io/address/0x2d4eba7c029078a70b82ae87d42fd97e48784a96#code) recovers each presale signature with ECDSA and requires the stored signer.
- The stored signer [0x61d8…6c60](https://etherscan.io/address/0x61d81fc1b6979bb9abe8a0375f3aa43791236c60) is set in the constructor; no function can replace it.
- The [owner](https://etherscan.io/address/0xd5d436317591659f1c0801ebe5cae27eecc9ff08) can switch presale on or off; public minting is open now.
