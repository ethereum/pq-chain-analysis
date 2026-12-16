[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Native router swaps fail once its fee signer's account takes real code

Contract: NativeRouter 0x9139872806ce414f4a563c07f7edeab984a9db75
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x95d90e8e8a05f4125e84018b685e95484fab8152#code)

Why this severity: Swaps stop when the fee signer's account takes real code; the owner can replace that signer first.

What happens: Native router swaps require a widget-fee signature recovered by ECDSA to its stored fee signer. The owner can replace the signer with setWidgetFeeSigner; the owner account has no code and has sent transactions. If the signer's account takes real code, recovery fails and swaps revert until replaced.

What the team can do: Call setWidgetFeeSigner to replace the fee signer with a key whose account has no code before that signer's account takes real code.

Evidence:
- [verifyWidgetFeeSignature](https://etherscan.io/address/0x95d90e8e8a05f4125e84018b685e95484fab8152#code) requires the stored signer and recovers with ECDSA; both swap functions require it.
- [setWidgetFeeSigner](https://etherscan.io/address/0x95d90e8e8a05f4125e84018b685e95484fab8152#code) is owner-only and replaces the signer; the owner account has no code and has sent transactions.
- [The proxy](https://etherscan.io/address/0x9139872806ce414f4a563c07f7edeab984a9db75#code) is initialized and runs NativeRouter; the stored fee signer account holds no code at the block.
