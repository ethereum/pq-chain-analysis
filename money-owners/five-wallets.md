# Who owns five large multisig wallets: what was searched

Read on 2026-12-29, up to block 26,737,000, for #6482. **None of the five has a proven owner.** Sources: Etherscan (transactions,
internal and token transfers, creators, verified source), Xatu (transfers, deposits, validator labels), GitHub code search
for each address and its main counterparties, DefiLlama's lists of exchange wallets. Etherscan's name tags need a paid
key and weren't read.

## `0x139cfd93` and `0x3715ebd8`: one party, eight owners

- **Both wallets have the same eight owners.** Seven of them also own `0xd0048620`. The software is NexVault's
  (github.com/nexvault: `nexvault-wallet-contract` and `nxv-safe-wallet`), a product that customers run themselves, so it names nobody.
- **The money's trail starts at Huobi (HTX).** The multisig `0x3dd22396` got 172 kinds of token from `0x30741289` and 64 from
  `0xe93381fb` between 7 October and 13 November 2022. DefiLlama lists both as Huobi's wallets
  (https://github.com/DefiLlama/DefiLlama-Adapters/blob/c21ae75efefe2c47605dfa2d46c050ecb28927f0/projects/huobi/index.js, lines 45 and 46).
  `0x3dd22396` sent 210 kinds of token on to `0x139cfd93` between 26 May and 8 June 2023.
- **It then sold through exchanges.** 129 kinds of token went to `0x1ade0f7f`, which passed most of them to Huobi's wallets, and
  38 to `0x17f11107`, which passed them to a Binance wallet.
- **It takes no deposits from a crowd.** In USDT and USDC, 9 accounts ever paid `0x139cfd93` and 16 were paid; 11 accounts paid
  `0x3715ebd8`.
- **Read as:** the wallet of someone who took over tokens from Huobi, or of Huobi itself. Which of the two isn't shown, nor whether
  customers have a claim. `0x139cfd93` is in none of DefiLlama's lists.

## `0x8c33d309`: the custodian of `0x9188db28`

- **Its ETH comes from that custodian's contracts.** In payments of 1 ETH or more, 11,406 ETH reached it, all through `0x78ac344d`, a contract that the wallet's own
  deployer `0x218b88f1` made. `0x78ac344d` got 8,001 ETH from `0x0ae7106b` and 2,729 from `0x1ce24ad9`, the two contracts that
  obey the multisig `0x9188db28` (`../custody-leads/README.md`), and 676 from `0x7b596c8f`. Both multisigs run the same scheme.
- **It also stakes.** It paid 6,011 ETH into the deposit contract in 33 payments between blocks 25,254,454 and 25,825,666. They fund 30
  validators, and the validators' withdrawals go back to this wallet. That ETH isn't in the card's value.
- Xatu labels 29 of the validators "solo stakers" and one "whale", so they name nobody.

## `0x8e3a4a72`

- One account, `0x14e318c0`, paid in all 20,409 ETH on 31 December 2020. It had gathered the ETH the same day from several accounts, among
  them `0x4ddd1f72` (2,563 ETH) and `0x2954b1be` (1,610).
- Four payments of 3,321 to 4,295 ETH left on 16 August 2021, each to an account that sent the same sum on to `0x4c4564a1` that day.
- `0x14e318c0` voted in ENS's governance in November 2021. That fits an investor with money of its own, and proves nothing.

## `0xe7bfde72`

- Also NexVault software. In its last 200 token transfers and its last 200 transactions, it deals almost only with one account, `0x3124c06f`: 163 USDT
  payments in, 21 out, and nearly all of the ETH. `0x3124c06f` is busy with exchanges and bridges. Its owner isn't named anywhere that was searched.
