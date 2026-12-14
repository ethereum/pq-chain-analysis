[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ondo's GM issuer stops minting if Alpaca's signer account takes real code

Contract: GMIssuerManager 0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e · project ondo
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x88e7dc15e79fb8531c7a853843d14c634b6c5bca#code)

Why this severity: Breaks only if Alpaca's signing key moves its account to real code; the admin timelock can grant the role to a new key.

What happens: The proxy mints GM tokens only on a request Alpaca signs with ECDSA, checked against the signer role. If that account takes real code, the recovery stops returning it and mints revert until the team replaces the key. Redeems are direct calls; an EIP-7702 delegation keeps working.

What the team can do: Have Alpaca rotate its signing key, then grant the new key the signer role and revoke the old one before that account takes real code.

Evidence:
- [processMint](https://etherscan.io/address/0x88e7dc15e79fb8531c7a853843d14c634b6c5bca#code) recovers the request's signer with ECDSA and requires ALPACA_SIGNER_ROLE; there is no ERC-1271 path.
- The role has [one member](https://etherscan.io/address/0x27b48877b4c056922f2659dd92c7d3ff2595e4dd), an account with no code at block 26,438,999.
- The [timelock](https://etherscan.io/address/0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1) holding the default admin role can grant the signer role to a new key and revoke the old one.
