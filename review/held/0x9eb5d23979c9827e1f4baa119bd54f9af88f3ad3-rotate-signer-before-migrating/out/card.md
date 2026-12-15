[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Marketplace payments stop if its voucher signer moves to real code

Contract: Marketplace 0x9eb5d23979c9827e1f4baa119bd54f9af88f3ad3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1c919d9155417669d7a55aa7eedfb8529df48e50#code)

Why this severity: Breaks only if the voucher signer moves its account to real code; the owner can set a new signer first.

What happens: This marketplace takes payments and secondary name sales only with a voucher that one stored signer key signs with ECDSA. If that signer's account moves to real code, every voucher is refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Set a new voucher signer with setSigner before moving the current signer's account to real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0x1c919d9155417669d7a55aa7eedfb8529df48e50#code) recovers the voucher signer with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x1c919d9155417669d7a55aa7eedfb8529df48e50#code) lets the owner, an account without code, replace the signer.
