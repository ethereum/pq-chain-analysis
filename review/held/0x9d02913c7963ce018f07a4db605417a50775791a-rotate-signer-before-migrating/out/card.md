[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ENS off-chain resolver stops answering once its signer takes real code

Contract: OffchainResolver 0x9d02913c7963ce018f07a4db605417a50775791a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9d02913c7963ce018f07a4db605417a50775791a#code)

Why this severity: Nothing breaks unless the signer's account takes real code; the owner can add a new signer key first.

What happens: This ENS off-chain resolver sends lookups to its gateway and accepts an answer only if a stored signer signed it with ECDSA. If a signer's account takes real code, its signatures stop recovering and answers are refused until the owner adds another signer key; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer key with addSigners and switch the gateway to it before the signer's account takes real code.

Evidence:
- [resolveWithProof](https://etherscan.io/address/0x9d02913c7963ce018f07a4db605417a50775791a#code) recovers the gateway's signature with ECDSA and reverts unless the recovered address is a stored signer.
- [addSigners](https://etherscan.io/address/0x9d02913c7963ce018f07a4db605417a50775791a#code) lets the owner add a new signer key; the owner is a key-held account with no code that has sent 53 transactions.
- The signer added at deployment, [0x38ae…c56b](https://etherscan.io/address/0x38ae07883f02ac40461396b82c71b8b56524c56b), is still listed at the block and has no code.
