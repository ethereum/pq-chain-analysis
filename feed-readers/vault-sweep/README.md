# Who can sweep the vault behind `signedpriceadapter-6f8d9586` (#6194)

The vault `0xef5c08463ada80f8e093a0723a46100d014e9036` is unverified. Its term ends on 2027-01-01. On a fork at block 26,730,000 the test puts 5 USDT in the vault and calls `sweepUSDC()` from an unrelated account.

| Time | Result |
|---|---|
| At the block, before the end | refused, `NotTerminal()` |
| One second after `termEnd()` | passes, and all 5 USDT go to the vault's `beneficiary()`, `0x3c5ab0647265a5d9ba4304cda13bd1f95b92e076` |

The sweep reads no price. Run it with `forge test -vvvv` and an archive node in place of the URL in `Sweep.t.sol`.
