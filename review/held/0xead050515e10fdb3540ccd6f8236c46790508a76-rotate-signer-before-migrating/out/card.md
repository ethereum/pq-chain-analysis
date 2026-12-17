[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Native router swaps stop if its widget fee signer takes real code

Contract: NativeRouter 0xead050515e10fdb3540ccd6f8236c46790508a76
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, the operator's own
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x94febdf8d9813928ea15bc99d80632d59c190810#code)

Why this severity: Swaps stop when the widget fee signer's account takes real code; the owner can replace that signer first.

What happens: Native router swaps require a widget fee signature recovered with ECDSA to the stored fee signer. The owner, a live Safe, can replace the signer with setWidgetFeeSigner. If the signer's account takes real code, recovery fails and swaps revert until replaced. An EIP-7702 delegation still works.

What the team can do: Call setWidgetFeeSigner to replace the fee signer with a key whose account has no code before that signer's account takes real code.

Evidence:
- [verifyWidgetFeeSignature](https://etherscan.io/address/0x94febdf8d9813928ea15bc99d80632d59c190810#code) recovers the widget fee signature with ECDSA and compares it with the stored signer; all three swap entry points require it.
- [setWidgetFeeSigner](https://etherscan.io/address/0x94febdf8d9813928ea15bc99d80632d59c190810#code) is owner-only and replaces the stored signer; the owner is a live 3-of-5 Safe.
- [The proxy](https://etherscan.io/address/0xead050515e10fdb3540ccd6f8236c46790508a76#code) is initialized and runs NativeRouter; the stored fee signer account holds no code at the block.
