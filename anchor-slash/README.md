# The slash of `0x2beba454`, run on a fork

Contract `0x2beba454d810eac41c6778e351f81d37a07ae03b` has no verified source, so its slash was run instead of read. Foundry tests on a mainnet fork at block 26,716,000, 2026-12-26. The bonded account is a test key given 20,000 WSRO, the minimum bond; the reporter is `0x…beef`, an account with no role.

| Test | What it does | Result |
|---|---|---|
| `testSlash` | The reporter submits two statements the bonded key signed for one height, with different roots | The bond goes to 0 and the reporter receives all 20,000 WSRO |
| `testRefused` | The same statement twice; then a second signature made for another height | Both refused |
| `testVoided` | The bonded account anchors and signs two conflicting statements; `ecrecover` then answers with nothing, as EIP-8151 makes it for an account with real code | The slash reverts (`0x50ad628b`); 129 blocks later the account withdraws its whole bond |
| `testWithdraw` | The bonded account anchors, then asks for its bond | Refused at once, paid after 129 blocks |
| `testNoAnchor` | It asks for its bond without having anchored | Paid at once |

In `testVoided`, `ecrecover` is replaced by a mock that returns no data for every signer. Statements are signed over the hash the contract itself returns (function `0x35950098`); the slash is function `0xc79acf1b`.

Run: put the test in `test/`, use `solc` 0.8.17 with `via_ir`, set `RPC` to an archive node, then `forge test -vv`.
