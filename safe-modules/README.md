# Modules and guards of Safes that hold about $1M or more

Read at block 26,740,000 for the Safes' cards (#6610), from the search of owners and modules in #209.

**`delay-roles.tsv`:** every Zodiac Delay and Roles module that such a Safe enables, with its members. A Delay member can queue any transaction of the Safe on its own; it runs after `cooldown_days` unless the Safe skips it. A Roles member can make the calls its role allows; the roles were not read. `safe_usd` is ETH and the forty largest tokens; 0 means that the Safe matters for what it controls.

**Other modules and guards, from their source:**

| Contract | What it is | Whose keys it adds |
|---|---|---|
| `0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226` Safe4337Module | Runs a user operation that carries the owners' own signatures | None |
| `0x7407974ddbf539e552f1d051e44573090912cc3d` SafeModuleAuth | DeFi Saver's automation | Three of six keys (#6637) |
| `0xa23bebfd3628d6dd7b0638c147db11d9b6fabd59` Roles on `0x4f2083f5` | On a card: `gnosissafe-4f2083f5-delegate-module` | A Safe, two of six |
| `0x3e6f23ad3a3c128e77e4826ee147d2ac09bd132c` Roles on `0x1a8c5314` | Has no member | None |
| `0x361cd7c3c7b257b3adbff10d47b28fe0ee5ab947` DaaModule on `0x9b3c97db` | One owner alone sends any token to one fixed address | None, but one owner is enough for that address |
| `0xaa7a14198b24d4d813e4a40f7aca0f3c527783cd` RemoveGuardModule | Only takes the Safe's guard away, after a delay | None that moves money |
| `0xa8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4`, `0x5cfe246e7f5d2473e34d0f2b33552076a682d68c` MixinSafeGuard | Guard: can lock the Safe for a time | None |
| `0x05af8e10964ad5536a643ce7b9c831f45dc9d43e` HypernativeGuard | Guard: wants a keeper's approval too | None; it can only block |
