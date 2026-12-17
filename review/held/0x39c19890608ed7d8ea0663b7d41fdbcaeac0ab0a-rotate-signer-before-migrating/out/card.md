[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
U metaverse NFT mint signer is replaced only by an upgrade if it takes real code

Contract: KitV1 0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x129a1663b8a538e8627e9e2a40321c1fa739ac6f#code)

Why this severity: Signed mints stop if the signing key takes real code, until an upgrade; all 20 tokens are minted now.

What happens: This NFT collection, U metaverse, mints a token to a buyer only with an ECDSA signature from its stored signing key. All 20 tokens are minted, so no mint can happen now; an upgrade can reopen it. If the key's account takes real code, signed mints stop until an upgrade replaces the key.

What the team can do: Replace the mint signer, or check its account has no real code, in any upgrade that reopens minting.

Evidence:
- [safeMint](https://etherscan.io/address/0x129a1663b8a538e8627e9e2a40321c1fa739ac6f#code) needs a signature that recovers to the stored signer, which only initialize sets, and it has run.
- [maxSupply](https://etherscan.io/address/0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a#readProxyContract) is 20 and token 19, the 20th, is minted.
