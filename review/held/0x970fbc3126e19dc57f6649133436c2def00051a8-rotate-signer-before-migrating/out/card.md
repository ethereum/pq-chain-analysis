[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
EterArt signed mint fails once the issuer's account takes real code

Contract: EterArt 0x970fbc3126e19dc57f6649133436c2def00051a8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code)

Why this severity: Works until the issuer's account takes real code; the issuer can replace the key with changeIssuer first.

What happens: The signed mint requires ecrecover of its signature to equal the stored issuer. The issuer can also mint directly with mint(uint _tokenId, address _to). The issuer has no code; if its account takes real code without calling changeIssuer, the signed mint stops accepting signatures.

What the team can do: Call changeIssuer with a new key before the issuer account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code) recovers the mint signature with ecrecover and compares it with _issuer.
- [changeIssuer](https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code) sets _issuer when the issuer calls; the issuer has no code and has sent 44 transactions.
- [mint(uint _tokenId, address _to)](https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code) is a second way to mint, open only to the issuer.
