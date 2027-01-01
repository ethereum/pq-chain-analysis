# The Ethereum Foundation's Safe `0x9fc3dc01`

Read on 2027-01-01 (ethereum/pq-chain-analysis#209). Amounts come from Etherscan's full lists up to block 26,738,500.

## The Foundation named the Safe

Hsiao-Wei Wang of the Ethereum Foundation, later its co-executive director, posted on 20 January 2025
(<https://x.com/icebearhww/status/1881413731780821405>, quoted in full by <https://crypto.news/ethereum-foundation-sends-50000-eth-to-new-multisig-wallet-amid-defi-plans>, and reported by <https://www.coindesk.com/business/2025/01/20/ethereum-foundation-moves-165-m-in-eth-to-participate-in-de-fi>):

> The Ethereum Foundation (@ethereumfndn) has set up a new @safe 3-of-5 multisig wallet. The wallet address is
> 0x9fC3dc011b461664c835F2527fffb1169b3C213e. An op has been initiated to send 50,000 ETH there

The payment came as announced: 50,000 ETH at block 21,804,482, from `0xde0b295669a9fd93d5f28d9ec85e40f4cb697bae`.

## Where the money came from

| Payer | Paid in | What ties it |
|---|---|---|
| `0xde0b2956` | 50,000 ETH (block 21,804,482) | the payment the post announces; the Safe's owner `0x5ed8cee6` is one of its seven owners |
| `0xc0614578`, a 4-of-7 Safe | 25,000 ETH and 10,000 WETH (blocks 24,374,607, 24,374,617, 24,851,873) | all its ether, 197,000 ETH, came from `0xde0b2956`; it has the owner `0x5ed8cee6` as well |
| `0xcd531ae9`, an account with 382,594 transactions | 22,921,500 USDC: 100 (block 24,993,955), then 22,921,400 (block 24,994,672), both on 30 April 2026 | the exact price of 10,000 ETH the Foundation sold: see below |

The rest came out of lending pools, staking and swaps the Safe had paid into.

## The USDC is what the Foundation was paid for its own ether

On 1 May 2026 the Foundation posted (<https://x.com/ethereumfndn/status/2050260388046836177>, reported by <https://www.coindesk.com/business/2026/05/01/ethereum-foundation-finalizes-sale-of-10-000-ether-to-bitmine-as-part-of-its-treasury-strategy>):

> Today, the Ethereum Foundation finalized the terms of a 10,000 ETH sale at an average price of $2,292.15 via OTC. For this sale, our OTC counterpart was @BitMNR.

- 10,000 × $2,292.15 is $22,921,500. That is the two USDC payments together, to the dollar: a test of 100 and the rest.
- The Safe sent the 10,000 ETH to `0xc3fa6be47ffeeccc39b74bc7fdc4815822494195` the day after, at block 25,001,467 (transaction `0xd0444c8bb7d7235b6d8800623c9a9aedc6ac10c22dc29c528998792a53883c60`).
- The sale of a week before went to the same account: 10,000 ETH at block 24,950,426, announced on 24 April at $2,387, from this Safe by its full address (<https://x.com/ethereumfndn/status/2047685166966161659>).

So the USDC replaces ether that was the Foundation's own, and no other payer is left without a tie.
