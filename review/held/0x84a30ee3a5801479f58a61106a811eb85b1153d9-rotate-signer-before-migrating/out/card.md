[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant NFT floor oracle's fixed message signer cannot move to real code

Contract: NFTFloorOracle 0x84a30ee3a5801479f58a61106a811eb85b1153d9 · project paraspace
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x84a30ee3a5801479f58a61106a811eb85b1153d9#code)

Why this severity: Signed price messages stop if the fixed signer's account takes real code; only a new deployment changes the signer.

What happens: This oracle takes NFT floor prices over Chainlink CCIP only with a signature from one key fixed at deploy. It is dormant: no message since 2025-09-07, so price reads revert as expired; it restarts if the sender sends again. A signer with real code is asked via ERC-1271 with only a 65-byte signature.

What the team can do: Deploy a new oracle with a new signer before the current signer's account takes real code, if this dormant oracle is to resume.

Evidence:
- [validateMessageIdSignature](https://etherscan.io/address/0x84a30ee3a5801479f58a61106a811eb85b1153d9#code) checks each price message against the immutable messageIdSigner, set only in the constructor.
- [SignatureChecker.verify](https://etherscan.io/address/0x84a30ee3a5801479f58a61106a811eb85b1153d9#code) asks a signer with code isValidSignature with abi.encodePacked(r, s, v): 65 bytes.
