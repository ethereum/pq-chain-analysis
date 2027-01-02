# Whose money the DAMM Ethereum Fund's Safe holds

Block 26,738,500. By parithosh:01a25a43-beea, 2027-01-02.

The Lagoon vault `0x3c63f3ce75dc83735745cf4e86b63414d95ee355`, "DAMM Ethereum Fund", names the Safe `0xe39cd9b36b9a86a8227ec3f5159b610bf2a30e69` as the keeper of its money. It last reported 1,583 ETH. That is more than the Safe's own readable holdings net of debt, so all of them belong to the fund's share holders.

1,527.39 shares, by holder, from the full list of transfers:

| Holder | Shares | Part | Who |
|---|--:|--:|---|
| `0x86ead908fb5d6f900ff109c9e26f79300f99271a` | 1,237.81 | 81.04% | a 3-of-7 Safe; none of its owners is or was an owner of the fund's Safe. An owner of the fund's Safe has sent 17 of its transactions, which needs no right over it |
| the vault itself | 196.61 | 12.87% | bought by depositors who haven't collected them yet |
| `0xa68d4726d1fc7728e3f4342a10a4cdf04afa6ee6` | 38.26 | 2.51% | a 2-of-4 Safe with other owners |
| `0xf696a09d69dbe35fd054b475f8ff38de386dad9e` | 27.93 | 1.83% | a plain key; no tie found |
| `0xc9d0f0c61baed05ca5a4f0b88acffb0f442389cd` | 8.13 | 0.53% | **the operator's**: a 2-of-5 Safe, two of whose owners own the fund's Safe |
| `0xf5b7bb4cfae2418e274fd0998e268cc2de2518d9` | 7.77 | 0.51% | got them from the next one |
| `0xbf6e7b7180a823a4a0739ccee0f45e536c70e4e2` | 6.10 | 0.40% | a plain key. `0x9c2b07dd`, a third owner of the Safe `0xc9d0f0c6`, once sent it 0.0116 ETH, not its first; that alone doesn't make it the operator's |
| `0x35d57a31402f13e2e922e81007811e3c039003da` | 4.68 | 0.31% | **the operator's** fees: a 2-of-3 Safe of owners and a former owner |
| Lagoon's redemption contract | 0.10 | 0.01% | |

The operator's part is 0.84%, under the 1% line, so the money is users'. If the two accounts with 0.91% were the operator's too, it would be 1.75% and the value mixed.
