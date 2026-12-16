[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Brawler minting stops if its signer's account takes real code

Contract: BrawlerUpgradeable 0x8767329789a2f93c16fdd5d69905de1c1101ec2a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8#code)

Why this severity: Breaks only if the stored signer's account takes real code; the admin can upgrade to replace that key first.

What happens: This contract's createNft and createNfts recover a signature with ECDSA and require it to equal the stored signer key. If that key's account takes real code, recovery fails and both revert until an admin upgrades the implementation to replace the key; an EIP-7702 delegation keeps working.

What the team can do: Use the admin role to upgrade the implementation and replace the stored signer key before the signer's account takes real code.

Evidence:
- [Verified source](https://etherscan.io/address/0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8#code) recovers the signer with ecrecover and requires it to equal the stored signer in createNft and createNfts.
- The stored signer is [0x395f…ba3d](https://etherscan.io/address/0x395f467a7feca8d5cc96d6af098cadbd5642ba3d), an account with no code and no transactions; initialize set it once and only an upgrade can change it.
- [0x88bc…5492](https://etherscan.io/address/0x88bcb49826fcb01e15373378f706307f214d5492), the withdraw address, holds the admin role that authorizes upgradeTo, so an upgrade can replace the signer.
