# Which unverified contracts ask a signer's contract when `ecrecover` fails

A check that also asks the signer's `isValidSignature` accepts a signer that has moved to real code, and can take a post-quantum signer. A card that says "only ECDSA counts" about such a contract is wrong. Searched on 2026-12-30 for #209, after `contract-98a4def7` (#6536), at block 26,738,500.

`search.py` reads the runtime code of every card in `findings/` and `triage/` whose code is `bytecode` or `decompiled`, except the patterns PQ-19, PQ-20, PQ-26 and PQ-40: 1,840 cards. It also reads the implementation behind a proxy and the addresses written into the code. It looks for the selectors `0x1626ba7e` and `0x20c13b0b`.

- **76 cards have one of them.** `hits.tsv` lists where. In most, the contract only answers `isValidSignature` itself, or the four bytes are the value it returns.
- Contracts that call it out: `contract-98a4def7` (already LOW), `contract-65257dd2`, `contract-c3bbfd5c`, and Mayan's `contract-d89e8408`, `-f38c7154`, `-a4ef5efb` and `-1c0c8cda`, besides wallets whose cards already describe it.
- In Mayan's four and `contract-c3bbfd5c` the call checks a user's or a wallet guardian's own signature. The ratings rest on Wormhole's guardians, whose signatures the core bridge recovers with `ecrecover` alone.
- `contract-65257dd2`: `paymaster-65257dd2.py` puts a contract that says yes at the fixed relayer's address. The paymaster then returns success for that operation. With another account in the relayer's place it returns failure, and with a contract that says no it refuses with `SV_WALLET_INVALID`.

**Not covered:** a signature library reached through storage, and cards with verified source.
