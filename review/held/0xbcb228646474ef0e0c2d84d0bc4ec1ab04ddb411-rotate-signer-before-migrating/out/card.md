[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Holders' signed claim path stops if the fixed signer takes real code

Contract: unnamed 0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411#code)

Why this severity: Works until the signer's account takes real code; the signed claim then fails for good, while direct claims still work.

What happens: This clone pays holders of two NFT collections their accrued rewards. Its signed claim needs the stored signer's ECDSA signature, which cannot be replaced here. If the signer's account takes real code, the signed path stops; an EIP-7702 delegation still signs, and holders can still claim directly.

What the team can do: Keep the signer account 0x240a…948d free of real code (an EIP-7702 delegation is fine), or deploy a new clone with a new signer first.

Evidence:
- [The code](https://etherscan.io/address/0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60#code) recovers the signed claim with ecrecover, forwarding all gas, and compares the result with the stored signer.
- [This clone](https://etherscan.io/address/0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411#readContract) is initialized with signer 0x240a…948d, and initialize now reverts Already initialized.
- [The clone](https://etherscan.io/address/0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411#readContract) holds no ETH; claim() without a signature reverts Nothing to claim.
