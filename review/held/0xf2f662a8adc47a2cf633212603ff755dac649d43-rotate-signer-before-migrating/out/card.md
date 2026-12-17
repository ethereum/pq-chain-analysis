[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Relayer refuses a stored signer once its account takes real code

Contract: unnamed 0xf2f662a8adc47a2cf633212603ff755dac649d43
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xf2f662a8adc47a2cf633212603ff755dac649d43#code)

Why this severity: Dormant: signer has real code, whitelist empty; admin grants roles via upgradeToAndCall, then role holders set signers.

What happens: Mint, burn and transfer need ECDSA signatures. The platform signer is a Safe contract with real code and the whitelist is empty, so the relayer accepts nothing. Proxy admin 0xff64...b522 grants roles only via upgradeToAndCall (direct calls revert) or upgrade; a role holder calls the setters.

What the team can do: Grant the roles via upgradeToAndCall; role holders call setPlatformSigner now, setUserWalletConfig for whitelisted wallets before real code.

Evidence:
- The [implementation bytecode](https://etherscan.io/address/0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10#code) recovers signatures with ecrecover and has no ERC-1271 path.
- The platform signer is [a Safe contract](https://etherscan.io/address/0x298694225Dcb938240Bd25e74FC7F200434a7173#code); setPlatformSigner and setUserWalletConfig replace the stored signers.
- An [EIP-7702 delegation](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) still recovers; only an account with real code is refused.
