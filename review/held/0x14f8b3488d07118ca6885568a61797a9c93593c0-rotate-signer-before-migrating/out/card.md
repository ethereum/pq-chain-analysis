[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
tDOGE gateway stops minting if its mint key moves to real code

Contract: TornomyTokenGateway 0x14f8b3488d07118ca6885568a61797a9c93593c0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code)

Why this severity: Breaks only if the mint key's account moves to real code; the owner or the key can set a new key first.

What happens: This gateway mints tDOGE when a request carries an ECDSA signature from one stored mint authority key. If that key's account moves to real code, mint requests fail; an EIP-7702 delegation keeps working, and the owner or the key itself can set a new key.

What the team can do: Replace the mint authority with updateMintAuthority before moving that key's account to real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code) recovers the signer with ecrecover and compares it with the stored mintAuthority; mint reverts otherwise.
- [updateMintAuthority](https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code) lets the owner or the mint authority replace the key; both are accounts without code.
