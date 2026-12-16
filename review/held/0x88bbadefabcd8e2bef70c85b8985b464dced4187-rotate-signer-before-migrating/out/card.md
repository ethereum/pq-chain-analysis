[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TantinBridge price signer must be rotated before its account takes real code

Contract: TantinBridge 0x88bbadefabcd8e2bef70c85b8985b464dced4187
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code)

Why this severity: Deposits fail if the price signer moves its account to real code, but the admin can replace the key first.

What happens: TantinBridge deposits need an ECDSA price signature from the stored server key. adminSetEnv replaces that key; it needs an ADMIN_ROLE holder and a superAdminAddress signature. If the server key's account takes real code, deposits revert until it is replaced; an EIP-7702 delegation still works.

What the team can do: Replace the server key with adminSetEnv before its account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) checks each deposit's price signature with ECDSA against serverAddress.
- [adminSetEnv](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) replaces serverAddress when an ADMIN_ROLE holder supplies a superAdminAddress signature.
- At the block [serverAddress](https://etherscan.io/address/0xB73d3e1db1d422B3534fB48298Fe317aa751E097) is 0xB73d…E097 and [superAdminAddress](https://etherscan.io/address/0x0Be3957E303A37372927D0030AC5C2F6B3525836) is 0x0Be3…5836; both have no code and superAdminAddress holds ADMIN_ROLE.
