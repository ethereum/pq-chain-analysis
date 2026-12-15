[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Odd Orc whitelist mint refuses passes if its signer moves to real code

Contract: OddOrcsMint 0xd45c8075102828bd00cae96547defc851bf04f0c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x2a096e1e324f52844a4bdca9008011b15fa1f9ed#code)

Why this severity: Breaks only if the signer key's account moves to real code; the owner can replace the key first.

What happens: This NFT sale mints to whitelisted buyers only with a pass that one stored key signs, checked with ECDSA. If that key's account takes real code, every pass fails; an EIP-7702 delegation keeps working. The sale ended in January 2023 and its supply cap is reached, but the owner can reopen it.

What the team can do: Replace the whitelist signer with setDesignatedSigner before that key's account moves to real code.

Evidence:
- [whitelistSaleMint](https://etherscan.io/address/0x2a096e1e324f52844a4bdca9008011b15fa1f9ed#code) requires the ECDSA signer of the pass to equal the stored designatedSigner.
- The [owner](https://etherscan.io/address/0x9d4f454d2333c17c2abf1dca2797a36eb72e21ac) can replace that key with setDesignatedSigner and reset the sale's window and cap.
