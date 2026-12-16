[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signed mints stop if this NFT's owner moves its account to real code

Contract: AltNFT 0x3816100e571cd145d82cfe3ff0e6f7af392e38b5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x3816100e571cd145d82cfe3ff0e6f7af392e38b5#code)

Why this severity: Nothing breaks unless the owner moves to real code, and the owner can hand ownership to a new key first.

What happens: This NFT contract mints tokens on requests signed with ECDSA, and accepts only its owner as signer. If the owner's account moves to real code, signed mints stop; an EIP-7702 delegation keeps working. No token is set up for minting yet: a signed request for token 0 reverts.

What the team can do: Hand ownership to a new key with setOwner before moving the owner's account to real code.

Evidence:
- [mintWithSignature](https://etherscan.io/address/0x3816100e571cd145d82cfe3ff0e6f7af392e38b5#code) recovers the request's signer with ECDSA and accepts it only if it is the owner.
- The [owner](https://etherscan.io/address/0x44988fd0c8d026afe4b1594e55dfa141a804bcc0), an account without code, can name a new owner with setOwner.
