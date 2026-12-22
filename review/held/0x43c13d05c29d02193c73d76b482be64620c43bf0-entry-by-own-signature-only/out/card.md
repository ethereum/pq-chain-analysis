[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ShifterPool borrowers lose keeper loans if their account takes real code

Contract: ShifterPool 0x43c13d05c29d02193c73d76b482be64620c43bf0
Found by: ecrecover-caller-census · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code)

Why this severity: Only a keeper sends executeBorrow, so a borrower with real code loses the loan unless the keeper runs its wallet first.

Not fixed by the amended EIP-8151: no-vouch

What happens: A keeper opens a borrower's loan with executeBorrow, recovering the signer by ECDSA and comparing it to request.borrower. A borrower with real code loses the loan unless the keeper runs its wallet first. The owner has not configured the shifter registry (slot 4 is zero); the path reverts until set.

What the team can do: Tell borrowers to open their loans via a keeper before taking real code; the owner has not configured the shifter registry (slot 4 is zero).

Evidence:
- [executeBorrow](https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code) requires isKeeper[msg.sender] and validates the borrower's signature through validateSignature.
- [validateSignature](https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code) returns borrower == ECDSA.recover of the signed hash.
- [ECDSA.recover](https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code) calls ecrecover; the loan issues to a new proxy for the borrower.
