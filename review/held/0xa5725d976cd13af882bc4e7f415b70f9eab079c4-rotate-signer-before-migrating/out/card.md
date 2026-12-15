[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FlashMillionaire NFT approval key must rotate before moving to real code

Contract: FlashMillionaireRegistry 0xa5725d976cd13af882bc4e7f415b70f9eab079c4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1a008c38ce995af954b32c57a6482d672a2eb93a#code)

Why this severity: Nothing breaks unless the approval key moves to real code; the admin can replace that key first.

What happens: This NFT contract mints a token, or changes its link, only with an ECDSA signature from a stored approval key. If that key's account takes real code, new signatures stop counting; an EIP-7702 delegation keeps working. The admin, the same address as the key, can set a new approval key.

What the team can do: Set a new approval key with setApprovalAddress before moving the current key's account to real code.

Evidence:
- [checkSignatureMatch](https://etherscan.io/address/0x1a008c38ce995af954b32c57a6482d672a2eb93a#code) recovers the signer with ecrecover and requires it to equal the stored approval address.
- [setApprovalAddress](https://etherscan.io/address/0x1a008c38ce995af954b32c57a6482d672a2eb93a#code) lets the admin replace the approval address.
