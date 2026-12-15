[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
IAMSLOTH mint signer must be replaced before its account takes real code

Contract: IAMSLOTHMintController 0x0ef1a6895db08bc3621c377993ac068693169256
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can set a new signer first.

What happens: This controller sells IAMSLOTH NFTs to listed buyers only with a pass signed by one stored key, checked with ECDSA. Its sales ended in 2023 and all 2,769 are minted; the owner can reopen them. If the signer's account takes real code, list sales fail until the owner sets a new key.

What the team can do: Set a new signer with setDesignatedSigner before moving the current signer's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46#code) recovers each pass with ECDSA and requires the stored signer.
- The [owner](https://etherscan.io/address/0x68669fbc8c551a639a5d64ba571808589cf52094), an account without code, can replace the signer with setDesignatedSigner.
