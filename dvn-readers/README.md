# Which applications rely on each LayerZero verifier (#6053)

State at block 26,726,400, Ethereum mainnet. The verifiers (DVNs) are the 47 in skylenet's `rotate-6053.tsv` whose signers change only by their own quorum.

**How the applications were found.** Every `UlnConfigSet` event of the two receive libraries, `0xc02ab410f0734efa3f14628780e6e695156024c2` (ReceiveUln302) and `0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc` (ReceiveUln301), from block 19,100,000 to 26,726,400: 13,170 pairs of an application and a source chain. For each pair, `getUlnConfig` at the block gives the setting in force, defaults filled in. The `ReadLibConfigSet` events of `0x74f55bc2a79a27a0bf1d1a35db5d0fc36b9fdb9d` (ReadLib1002) give 28 more applications. The two send libraries aren't used: a message from Ethereum is verified on the other chain, by that chain's verifier contract.

**What counts as relying on a verifier.** The application names it as required, or names it as optional with a threshold that needs every optional verifier. An optional verifier whose failure others cover is counted apart. A route counts only when the application has a peer set for that source chain, whether or not any token is on it.

**Who can switch.** The application's delegate on the endpoint `0x1a44076050125825900e736c501f859c50fe728c`, or its owner, is an address other than zero or `0x…dead`. "Nobody found" means that neither is. Whether each of those accounts can act was not read, nor whether the application is upgradeable.

**Not covered.** Applications that never set a configuration and use the endpoint's defaults leave no event. The defaults name `589dedbd`, `38027580`, `a59ba433`, `a4fe5a5b` and, for one chain, `d56e4eab`. Applications on ReceiveUln301 are left out of the counts (at most 65 pairs for one verifier).

| Verifier | Can be switched | Nobody found who can switch | Optional, others cover it | Rating |
|---|---|---|---|---|
| `dvn-589dedbd` | 2,091 | 162 | 1,049 | HIGH |
| `dvn-a59ba433` | 902 | 110 | 1,178 | HIGH |
| `dvn-38027580` | 508 | 75 | 1,157 | HIGH |
| `dvn-a4fe5a5b` | 499 | 59 | 1,052 | HIGH |
| `dvn-d56e4eab` (card `verifiernetwork-d56e4eab`) | 228 | 0 | 60 | HIGH |
| `dvn-373a6e5c` | 144 | 15 | 101 | HIGH |
| `dvn-06559ee3` | 104 | 9 | 93 | HIGH |
| `dvn-c9ca319f` | 70 | 1 | 29 | HIGH |
| `dvn-3b0531eb` | 51 | 2 | 20 | HIGH |
| `dvn-58249a2e` | 45 | 0 | 79 | HIGH |
| `dvn-3a4636e9` | 40 | 0 | 54 | HIGH |
| `dvn-8fafae7d` | 38 | 0 | 37 | HIGH |
| `dvn-38654142` | 21 | 0 | 10 | HIGH |
| `dvn-f4064220` | 13 | 0 | 0 | HIGH |
| `dvn-7a23612f` | 10 | 0 | 12 | HIGH |
| `dvn-7e65bdd1` | 10 | 0 | 7 | HIGH |
| `dvn-c61af570` | 10 | 0 | 3 | HIGH |
| `dvn-db979d0a` | 9 | 0 | 0 | HIGH |
| `dvn-55483369` | 8 | 0 | 0 | HIGH |
| `dvn-b0b2ef16` | 8 | 0 | 0 | HIGH |
| `dvn-53af943a` | 7 | 0 | 0 | HIGH |
| `dvn-e2e558c8` | 7 | 0 | 37 | HIGH |
| `dvn-e552485d` | 6 | 0 | 7 | HIGH |
| `dvn-0ae4e6a9` | 4 | 0 | 4 | HIGH |
| `dvn-241c66a9` | 4 | 0 | 2 | HIGH |
| `dvn-cc35923c` | 4 | 0 | 0 | HIGH |
| `dvn-3f965b50` | 3 | 0 | 0 | HIGH |
| `dvn-4066b6e7` | 3 | 0 | 0 | HIGH |
| `dvn-7518f30b` | 3 | 0 | 1 | HIGH |
| `dvn-868e6393` | 2 | 0 | 0 | INFORMATIONAL; no tokens travel through the two applications: Fiat24CryptoDeposit2 `0xd08b421a33f9b09a59e2ebf72afef2365ce5b083` ignores every message it gets, and `0x9fbc03780c1aac814e6bad2c35af4f55fcb31d69` records another chain's block hashes |
| `dvn-96a28940` | 2 | 0 | 0 | HIGH |
| `dvn-af75bfd4` | 2 | 0 | 1 | HIGH |
| `dvn-f34d1b07` | 2 | 0 | 0 | HIGH |
| `dvn-6c70db9c` | 1 | 0 | 0 | HIGH |
| `dvn-94aafe0a` | 1 | 0 | 2 | HIGH |
| `dvn-89ca1593` | 3 | 0 | 1 | INFORMATIONAL; only LayerZero OmniCounter test contracts require it |
| `dvn-006e1248` | 1 | 0 | 0 | INFORMATIONAL; only LayerZero OmniCounter test contracts require it |
| `dvn-15fadad8` | 1 | 0 | 2 | INFORMATIONAL; only LayerZero OmniCounter test contracts require it |
| `dvn-394fe818` | 1 | 0 | 5 | INFORMATIONAL; only LayerZero OmniCounter test contracts require it |
| `dvn-4184dd22` | 1 | 0 | 0 | INFORMATIONAL; only LayerZero OmniCounter test contracts require it |
| `dvn-98b2e2aa` | 1 | 0 | 0 | INFORMATIONAL; only LayerZero OmniCounter test contracts require it |
| `dvn-02041731` | 0 | 0 | 0 | INFORMATIONAL; no application names it |
| `dvn-2f0ba3db` | 0 | 0 | 0 | INFORMATIONAL; only as an optional verifier that others cover |
| `dvn-38179d3b` | 0 | 0 | 2 | INFORMATIONAL; only as an optional verifier that others cover |
| `dvn-864b42dd` | 0 | 0 | 4 | INFORMATIONAL; only as an optional verifier that others cover |
| `dvn-92ef4381` | 0 | 0 | 1 | INFORMATIONAL; only as an optional verifier that others cover |
| `dvn-95729ea4` | 0 | 0 | 3 | INFORMATIONAL; only as an optional verifier that others cover |
[`applications.tsv`](applications.tsv) lists every application behind these counts, with its delegate, owner and token.
