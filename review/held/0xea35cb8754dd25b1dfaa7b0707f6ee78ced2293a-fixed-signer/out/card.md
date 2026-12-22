[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Order payments fail if the order server's account takes real code

Contract: EatreaPaymentSplitter 0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a#code)

Why this severity: Breaks if the signer's account takes real code, which its holder would do itself; the contract cannot take a new signer.

Not fixed by the amended EIP-8151: third-party

What happens: Payments need an order from one key, fixed in the code. If that account takes real code, its orders are refused; an EIP-7702 delegation keeps working. The payer cannot make it vouch: pay() calls nothing on the signer. At 2026-11-18 the account has no code and sent nothing, so its orders pass.

What the team can do: Keep the order server's account free of real code (a 7702 delegation still works); a new deployment can change the signer.

Evidence:
- [The contract's code page](https://etherscan.io/address/0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a#code): the key is set in line 58 and checked in line 72 of the verified source.
- [The signer's account](https://etherscan.io/address/0xF2e4259a12B3D30596f3C00D3c730c099Bd2f29C): no code and no transaction at the 2026-11-18 block, so its orders pass.
