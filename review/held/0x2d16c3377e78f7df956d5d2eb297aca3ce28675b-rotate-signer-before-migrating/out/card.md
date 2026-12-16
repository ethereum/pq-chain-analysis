[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Minter signers must rotate their keys before moving to real code

Contract: Minter 0x2d16c3377e78f7df956d5d2eb297aca3ce28675b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d16c3377e78f7df956d5d2eb297aca3ce28675b#code)

Why this severity: Only breaks if a signer moves its account to real code; the admin can add a new signer first.

What happens: Private minting checks a waitlist voucher's ECDSA signer against the signer role. If a signer's account takes real code, vouchers it signed stop passing until the admin adds a new signer; an EIP-7702 delegation still works. The sale is closed at the block, but a live admin account can reopen it.

What the team can do: Add a new signer with addSigner before any current signer account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x2d16c3377e78f7df956d5d2eb297aca3ce28675b#code) recovers each voucher's signer with ECDSA and requires that account to hold the signer role.
- `addSigner` grants the signer role; the [admin](https://etherscan.io/address/0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8) has no code and can call it and `setStage`.
- The signer role is held by an [account](https://etherscan.io/address/0x9939e067aa953211962a9a48469951449e714b26) with no code that has never sent a transaction.
