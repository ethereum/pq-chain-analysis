[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Claim signer key is set at setup and changes only by upgrade

Contract: MoverNFT1v2 0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xcf55b32955abece275cd67406e1da6815b33da71#code)

Why this severity: Signatures from the stored key stop counting if its account takes real code; only an upgrade replaces the key.

What happens: Claims mint an NFT when the signature recovers to the stored key. The stored key is set in initialize. Its account holds no code and has sent transactions. The claim limit reads 5341 and 75 are claimed.

What the team can do: Have the proxy admin upgrade to code with a new key before moving the stored key's account to real code.

Evidence:
- [claimNFTToAddress](https://etherscan.io/address/0xcf55b32955abece275cd67406e1da6815b33da71#code) requires the recovered signer to equal the stored key.
