# The Safe `0xf726311f…` holds the fees of Apostro's vaults

Read on 2 January 2027 by parithosh:01a25a43-beea, at block 26,740,000.

| Vault | Name on chain | `feeRecipient()` | `owner()` | Deposits for the Safe |
|---|---|---|---|--:|
| `0xed9278c5188f37670b33ef3b00729e38260cd5d5` | Apostro USDC Frontier | this Safe | this Safe | 0 |
| `0x214b47c50057efaa7adc1b1c2608c3751cd77d78` | Apostro Resolv USDC | this Safe | this Safe | 0 |
| `0xff5b00730ba463994fe0dbf574c538da258bc2ca` | Apostro USDC Core | this Safe | this Safe | 0 |

Each vault keeps 10% of its yield as new shares for the fee recipient. Deposits are the vaults' `Deposit` events that name this Safe as the one credited, from Etherscan's full list. There is none, so every share minted to it is a fee.
