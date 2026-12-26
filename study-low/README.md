# The setting behind seven LOW study cards, run

Does the setting each card relies on end the forgery, and what does it leave behind? Anvil forks at block 26,700,000,
pyrevm at block 26,699,969 for Polygon. Real code throughout; a forged proof is modelled by a verifier that accepts any
proof, a forged key by a test key in the signer's place.

| Card | Forgery before the setting | Setting | Afterwards |
|---|---|---|---|
| `plonkverifierfull-0b3943f4` (Linea) | With the operator's key: 10,000 ETH that day, the other 9,719 the next, and all USDT, wstETH and WBTC of the token bridge at once | The Safe unsets proof type 0 | Type 1 still accepts the forgery. With both unset it is refused, and no honest state can finalize either. A root recorded before still pays |
| `contract-39854df3` (Scroll, versions 7 and 8) | All 7,234 ETH and 3,439,094 USDT | The Safe's timelock names a rejecting verifier | Versions 9 and 10 still accept the forgery |
| `contract-749fc77a` (Scroll, version 9) | The same | The same | Version 10 still accepts it |
| `sp1verifier-0459d576` (Polygon) | A false exit root through routes 4 and 8 | The freeze Safe freezes both | Refused there; route 0x0e, to another BN254 verifier, accepts it |
| `etherdelta-8d12a197` | A depositor's 10 test ETH for one unit of a token | The admin points `accountLevelsAddr` at the contract itself | Every trade is refused; deposits can be withdrawn |
| `contract-bee3211a` (market maker) | All WETH, USDC and USDT through Permit2 | The owner names a hash-based ERC-1271 signer | The forged ECDSA signature is refused, a hash-based one pays, and the owner can still withdraw |
| `appproxyupgradeable-ae7ab965` (stETH) | None: nothing extra can be forged | None needed | A hash-based wallet can't sign a permit in 65 bytes, but `approve` works, and so does a permit whose hash the wallet approved beforehand |

Scroll's batch commitment was written into storage for the test, since a blob transaction can't be sent this way; the
prover is the real one.
