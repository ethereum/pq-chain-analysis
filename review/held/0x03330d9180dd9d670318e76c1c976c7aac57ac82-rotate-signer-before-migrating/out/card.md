[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Replace the registrar keys before their accounts take real code

Contract: IssueToken 0x03330d9180dd9d670318e76c1c976c7aac57ac82
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 4 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x03330d9180dd9d670318e76c1c976c7aac57ac82#code)

Why this severity: Nothing breaks until a registrar's account takes real code, and the platform key can replace a registrar first.

What happens: Self-registration needs an ECDSA signature recovering to a registrar the controller lists. A registrar whose account takes real code recovers nothing, so the call reverts; an EIP-7702 delegation still works. The platform's admin key can replace a registrar; the token is not activated at the block.

What the team can do: Before a registrar's account takes real code, add a replacement registrar key in the controller; registrars can whitelist users directly.

Evidence:
- [whitelistUserWithRegKey](https://etherscan.io/address/0x03330d9180dd9d670318e76c1c976c7aac57ac82#code) recovers the signer with ecrecover and accepts only an address the controller lists as a registrar.
- [The controller](https://etherscan.io/address/0x13eafb2eb779772C7103F211D15eE4160D69A5f4#code) lists two registrars, and a call from the platform key adds or removes one.
- [The token](https://etherscan.io/address/0x03330d9180dd9d670318e76c1c976c7aac57ac82#code) is not activated and no user is whitelisted at the block.
