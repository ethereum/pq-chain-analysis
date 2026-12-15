[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hashnote wrapped USDC owner must hand over its key before taking real code

Contract: WrappedToken 0x17ff7c7b0ba791653f334b9866264bfb58b94aa3 · project hashnote
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530#code)

Why this severity: Breaks only if the owner moves its account to real code; it can transfer ownership first.

What happens: A holder withdraws USDC from this wrapped token with the token owner's signature, recovered with ECDSA. If the owner's account takes real code, those withdrawals fail; an EIP-7702 delegation keeps working, and a fund admin can still withdraw for holders. Its supply is zero at this block.

What the team can do: Transfer ownership to a key that stays a plain account before moving the owner's account to real code.

Evidence:
- [_assertWithdrawSignature](https://etherscan.io/address/0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530#code) recovers the signer and reverts unless it is owner().
- [transferOwnership](https://etherscan.io/address/0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530#code) lets the owner, a plain account, name a new owner.
