# Six large fixed-signer wallets: where the money comes from

Asked for on #6493. The payers are from Etherscan's transfer lists up to block 26,732,540; the counts of accounts are from Xatu's
`canonical_execution_native_transfers`. The census's readers traced the same six on their own (#6493, comment 8196377229). **None of the
six shows the signers' own money.**

| Wallet | Who runs it | What ties it |
|---|---|---|
| `0x70213959`, `0x54a679e8` | Bitget | They trade almost only with `0x1ab4973a`, its collector `0xed9ab5bc` and its store `0x59708733`. `0x1ab4973a` is one of the wallets robbed on 24 September 2026: it paid 34,751,168.12 USDT to `0x770b10b2…63ee` in block 26,049,254, and Bitget's own notice names that address as the thief's ([notice](https://www.bitget.com/support/articles/12560603896108)) |
| `0x2cc81b80` | Gate | All its ETH came from `0xc882b111`, which gets its ETH from `0x0d070796`. The account that deployed Gate's token GT (`0xe66747a1`, "GateChainToken") sent `0x0d070796` the whole supply of 300,000,000 in block 7,726,941, 47 blocks after deploying it |
| `0x54805468` | CoinEx, by a third party's list (DefiLlama) and by timing | Held 49,283,607.20 USDT until block 26,690,424 (23 December 2026) and then sent all of it to `0xca7fbeb7`. CoinEx's site says it closed on 22 December and moved what customers hadn't withdrawn "to independent custody" ([notice](https://www.coinex.com/en/reserve-proof)). It also holds 179.8 million CET, CoinEx's token |
| `0x40f9f920`, `0xd871c03d` | Two custodians, not named | See `../custody-wallets/README.md` |

## The wallets that take deposits and pay customers

| Account | Blocks | Accounts that paid in ETH | Accounts paid ETH | On both sides | ETH in | ETH out |
|---|---|--:|--:|--:|--:|--:|
| Gate `0x0d070796` | 26,000,000 to 26,732,540 | 541,033 | 29,000 | 6,537 | 713,613 | 706,099 |
| Bitget `0x1ab4973a` | 26,000,000 to 26,732,540 | 5,798 | 5,558 | 82 | 70,115 | 75,245 |
| CoinEx `0x38f6d5fb` | 23,000,000 to 26,000,000 | 22,660 | 32,736 | 272 | 135,872 | 137,786 |

An exchange gives each customer a deposit address and pays withdrawals to another, so few accounts show on both sides.

## Customers' money and the exchange's own are in one pool

Two of the exchanges say themselves that they hold more than they owe their customers:

| Exchange | Coin | Owed to customers | Held | Ratio | Read |
|---|---|--:|--:|--:|---|
| Bitget (audit Au2026121500) | ETH | 158,793 | 218,577 | 138% | the data behind its reserves page, 29 December 2026 |
| Bitget (audit Au2026121500) | USDT | 975,817,143 | 1,048,920,889 | 107% | the same |
| Gate (18 October 2026) | ETH | 362,785 | 449,042 | 123.78% | [its reserves page](https://www.gate.io/proof-of-reserves) |

So the operator's share of the pool is over 1% for both. Neither says how much of it lies in one wallet. The figures are the exchanges' own; nobody
checked them here.

## Holdings since the cards' block

| Wallet | Block 26,439,383 | Block 26,732,976 |
|---|--:|--:|
| `0x70213959` | 45,899.2 ETH | 45,899.2 ETH |
| `0x54a679e8` | 69,030,303.60 USDT | 195,762,476.03 USDT |
| `0x54805468` | 64,548,349.20 USDT | 0 USDT; ETH, USDC and WBTC also 0 |
| `0x2cc81b80` | 26,588.1 ETH | 29,450.1 ETH |
| `0x40f9f920` | 20,205.9 ETH | 21,503.9 ETH |
| `0xd871c03d` | 20,100.0 ETH | 34,178.8 ETH |
