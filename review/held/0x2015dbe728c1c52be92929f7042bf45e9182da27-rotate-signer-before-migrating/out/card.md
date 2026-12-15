[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
RedShilliz drop mints stop if its signer account takes real code

Contract: RedShillizDropsImplERC1155 0x2015dbe728c1c52be92929f7042bf45e9182da27
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2015dbe728c1c52be92929f7042bf45e9182da27#code)

Why this severity: Mints need the stored signer's ECDSA signature; the owner can replace that signer before it moves to real code.

What happens: This ERC-1155 drop mints only with an ECDSA signature from its stored signer. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is dormant: no signer, sale or supply cap is set and nothing was minted; its owner can set all three.

What the team can do: Replace the designated signer with setDesignatedSigner before that signer's account moves to real code.

Evidence:
- [_validateCall](https://etherscan.io/address/0x2015dbe728c1c52be92929f7042bf45e9182da27#code) reverts unless the recovered signer equals designatedSigner, which the owner sets with setDesignatedSigner.
