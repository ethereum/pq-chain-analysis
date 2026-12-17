[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT staking voucher signer must be replaced before it moves to real code

Contract: ERC721StakingUpgradeableV2 0x872b77628616c066b9506f23dfdb93bd1ba7f95f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code)

Why this severity: New stakes stop if the signer's account takes real code; the owner can replace that key first.

What happens: This staking contract takes Gemesis NFTs only with a voucher signed by one stored key; staking is open and it holds 1,138 NFTs. If that key's account takes real code, new stakes fail; an EIP-7702 delegation keeps working. Unstaking needs no signature.

What the team can do: Replace the signer with setSignerAddress, from an owner account with no code or delegation, before the signer's account takes code.

Evidence:
- [stakeBatch](https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code) recovers the voucher with ECDSA and requires the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code) lets the owner replace the signer key.
