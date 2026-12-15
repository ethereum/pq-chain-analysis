[MEDIUM] At risk without a quantum computer · confirmed  (as of 2026-11-18)
Crescent wallet lets a BN254 zero-knowledge proof add its owners

Contract: CrescentWallet 0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7
Found by: eip-8151-impact · Trusts zero-knowledge proofs whose setup a quantum computer could break, so false proofs would pass.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code)

Why this severity: A forged BN254 proof adds an owner; replacing the proof check takes a proxy upgrade that a wallet owner signs.

What happens: This wallet adds an owner when its verifier accepts a Groth16 proof, checked on the BN254 curve, together with an email's RSA signature. Owners move the wallet's funds through signed operations. A false proof that the check accepts adds an owner.

What the team can do: Stop sending funds to this wallet; its proof check changes only by a proxy upgrade that an owner signs.

Evidence:
- [addOwner](https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code) adds an owner once the verifier returns true; the verifier is set only when the wallet is set up.
- [The verifier](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) checks the Groth16 proof with the BN254 pairing precompile before the RSA signature.
- [upgradeDelegate](https://etherscan.io/address/0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7#code) answers only the EntryPoint; other operations need an owner's signature, and the wallet has no owner.
