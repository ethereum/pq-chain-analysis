[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bread voucher signer must be replaced before its account takes real code

Contract: Bread 0xee68e1458720ddf091a403ba1e2548786fced94f · project hypnoduckz
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xee68e1458720ddf091a403ba1e2548786fced94f#code)

Why this severity: Nothing breaks unless the voucher signer's account takes real code, and the owner can replace that key.

What happens: The Bread token mints BREAD to a caller who presents a voucher signed by one stored signer key, recovered with ECDSA. If that signer's account takes real code, no voucher is accepted until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Replace the voucher signer with setSigner before that signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [claim](https://etherscan.io/address/0xee68e1458720ddf091a403ba1e2548786fced94f#code) mints only when the voucher's ECDSA signature recovers to the stored signer.
- [setSigner](https://etherscan.io/address/0xee68e1458720ddf091a403ba1e2548786fced94f#code) lets the owner, an account without code at the block, replace the signer.
