[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
zkMoney payment clone recovery stops once the key's account takes real code

Contract: RegistrationSIPA 0x35335b77ea3d98f2f94315c7097ad033aeaa180f · project zkmoney
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x777a3f233aeb11658ee75605baa8831a4c84b5ea#code)

Why this severity: A migration notice: nothing breaks until the recovery account itself takes real code; the key has no replacement here.

What happens: A zkMoney payment clone: a payer funded it with 15 DAI, a relayer swept it into the deposit pool; its one sweep is spent. Only the recovery key's signature can move tokens sent to it later; if that account takes real code, the signature fails and they are stuck; a delegation still works.

What the team can do: Tell users to recover any later deposit by signature before the recovery account takes real code; a delegation keeps working.

Evidence:
- [recoverERC20 and recoverETH](https://etherscan.io/address/0x777a3f233aeb11658ee75605baa8831a4c84b5ea#code) send the whole balance to the signed target, recovering the clone's fixed key.
- [The relayer swept the 15 DAI here](https://etherscan.io/tx/0xdfbb5b97046691ff8bc8735b37594795744ab07a7cf6a36a368ee57e5859e3df): 10.5 to the pool, 4.5 to the beneficiary.
