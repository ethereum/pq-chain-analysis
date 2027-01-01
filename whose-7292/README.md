# Whose money: 78 Safes of #7258, #7259 and #7277 on #6677 (#7292)

Read at block 26,740,000 from an archive node and Etherscan's full lists (ETH, internal transfers, tokens; 1,000-row pages), with validator withdrawals, by the census's rulings (#6709, #6921, 8253090157, 8257946029, 8271874963, and on minted USDC 8285848096):

- The owners' share of what each Safe holds today, under three accountings: proportional, newest first, and owners' withdrawals first. Owners count as of each payment's block; former owners count as owners.
- A payer ties to the owners (limb 2) only through ETH it gave a signer that was the main source of what the signer held when it ran the Safe. A payer with over 50,000 transactions, or a contract paying many parties, doesn't tie.
- A paying Safe whose shared owners can act on both Safes at its payment is the same operator; its payment counts only in the share of its own money that is the owners', read hop by hop under both accountings, the lower counting.
- The pass-through test, on every owner-side payment, the strictest way: everything that reached the payer in the week before (50,400 blocks), swaps included, counts as the sender's (passthrough.txt).
- `operator` when the owners' side is over 99% under every accounting; `mixed` when it is 1% or more under every accounting, the pass-through test included, and an untied source is over 1%. Otherwise the card stays a candidate.

## Files

- `holdings.txt`: what each Safe holds, by source, proportional and newest first ("new"), and with returns from positions first ("ret"). "owner", "tied payer" and "same-owner Safe" are the owners' side; "other 0x..." an untied account; "from X" what came from a contract beyond what the Safe put in; "from DepositContract" validator withdrawals beyond the stake.
- `withdrawals-first.txt`: the same, owners' withdrawals first.
- `ties.txt`: each Safe's owners, what they paid in and took out, each payer's tie test, and paying Safes' shared owners and thresholds.
- `passthrough.txt`: every owner-side payment, with the owners at its block, its own part and what reached the payer in the week before; the shares with and without the test.
- `b67a9bf2.txt`: that Safe's validator exit, the stake it paid, and the tie.
- `70bdc075.txt`: the minted USDC followed from 0x7a2fd912 and 0x395426ce into 70bdc075.

## Outcome

| Safe | Reading | Why |
|---|---|---|
| `gnosissafe-70bdc075` | mixed | Same-operator Safe 0x395426ce paid 5,768,976 USDC at block 23,267,385, all of it USDC Circle minted to it or to same-operator Safe 0x7a2fd912 (70bdc075.txt): 48.1% / 38.5% / 48.1% of today's 9,945,680 USDC. The rest came from 0xcd531ae9, exchange-like. By the census's ruling on minted USDC (#7292, 8285848096) |
| `gnosissafe-b67a9bf2` | mixed | Its 5,033.6 ETH is the 5,024.3 ETH exit of the stake it paid through P2P at blocks 17,038,013 and 17,038,046, from 0x97960149's ETH (3,350 ETH in 2021, 1,465 ETH in 2022) and 221 ETH of 0xc065f11c. 0x97960149 gave owners 0x82e3ceac and 0xd99bcea3 their first ETH, all they held when they ran the Safe. Owners' side 85.5% / 85.1% / 85.5%; 62.9% / 59.8% / 62.9% with every inflow of the week before passed through. Untied: 0xc065f11c 3.9-4.4%, the stake's rewards 10.5% |
| `safe-d7537cdf` | mixed | Owner 0x83390774 and 0x9bbb7d07, which gave him most of his ETH before a run: 74.2% / 100% / 74.2%; 2.8% / 3.2% / 2.8% with every inflow of the week before passed through, swaps included. Untied: CoW's payouts beyond what the Safe sent 16.9%, 0xa9d1e08c (HotWallet) 8.9% |
| `gnosissafe-06b45f78` | open | 10.7% / 2.6% from same-operator Safes 0x04048224 and 0x5a6628ad, whose owners paid about $1 in; the rest from contracts (EternalStorageProxy 0x4aa421, CoW) |
| `gnosissafe-3b71fcac` | open | Holds $7.36M, none of it the owners' under any accounting: it came from 0x0f0694b1 70.6%, 0x1946af03 16.5%, 0x267be1c1 11.4% |
| `gnosissafe-46e27671` | open | Holds $4.00M, none of it the owners' under any accounting: it came from 0xb9cfd398 100.0% |
| `gnosissafe-543a0ac3` | open | Holds $9.48M, none of it the owners' under any accounting: it came from 0xe25c3d38 69.8%, contract Proxy 0xae0ee0 24.5%, 0xd002f86a 5.6% |
| `gnosissafe-591508d9` | open | All from same-operator Safe 0xeab35c9b, whose only payer is 0x0376c0de, tied to nobody |
| `gnosissafe-6961c4d5` | open | Holds $9.82M, none of it the owners' under any accounting: it came from 0x187c9fbf 90.2%, 0xa4b9569b 9.8% |
| `gnosissafe-8b4334d4` | open | Owners' side 0.0% proportional and owners'-withdrawals-first, 1.7% newest first (1.4% after the pass-through test): under 1% in the least favourable accounting |
| `gnosissafe-92048fcf` | open | Holds $6.77M, none of it the owners' under any accounting: it came from 0xf30ba13e 50.0%, contract ERC1967Proxy 0x2744df 27.9%, 0x05ff6964 11.6% |
| `gnosissafe-9b3c97db` | open | Its only tie is 0xa9d1e08c, a contract verified as HotWallet that also paid d7537cdf, 1a8c5314, a4630047 and cb9cd7dd: a paying account of many parties doesn't tie. The rest: contract Proxy 0x1738f6 60.6%, 0x7c195d98 23.3% |
| `gnosissafe-a4630047` | open | Holds $4.54M, none of it the owners' under any accounting: it came from 0x13ccb6e2 54.9%, contract HotWallet 0xa9d1e0 23.7%, 0x3744da57 8.9% |
| `gnosissafe-a8f2cf30` | open | Holds $4.51M, none of it the owners' under any accounting: it came from contract UUPSProxy 0x308861 99.8% |
| `gnosissafe-b3b8c329` | open | Owners' side 0% / 0.2% / 0%; 0x077d360f funds an owner but has over 50,000 transactions, which doesn't tie |
| `gnosissafe-b565cc1b` | open | Holds $3.86M, none of it the owners' under any accounting: it came from contract GPv2Settlement 0x9008d1 37.4%, 0x6daa5f98 13.5%, 0x2f2a2e14 12.7% |
| `gnosissafe-bba4c8eb` | open | Owners' side 2.2% proportional but 0% newest first, and 0% after the pass-through test (the owner's payments had reached him in the week before) |
| `gnosissafe-c22d03be` | open | Holds $6.28M, none of it the owners' under any accounting: it came from contract SimpleSettlement 0x399740 31.2%, 0x28c6c062 30.3%, contract FeeTaker 0xc0dfdb 20.2% |
| `gnosissafe-c3f14c61` | open | Holds $5.50M, none of it the owners' under any accounting: it came from 0x851f7b1f 20.4%, 0xdfd5293d 17.2%, 0x157e23d3 10.4% |
| `gnosissafe-cb9cd7dd` | open | Holds $5.02M, none of it the owners' under any accounting: it came from contract HotWallet 0xa9d1e0 94.0%, contract GPv2Settlement 0x9008d1 6.0% |
| `gnosissafe-d3621b7e` | open | 98.7% from 0x477b8d5e (731k transactions), one service's paying account by his note on #6677; tied to nobody |
| `gnosissafe-e705b1d2` | open | The owners paid in $285k and took out $9.9M, so what they left is below zero; their 2.2% is the payment of 0x8036e34d, which had reached him in the week before (minted USDC and 0x6632e4a0) |
| `gnosissafe-ee7f7f53` | open | Holds $5.08M, none of it the owners' under any accounting: it came from 0x5be9a495 99.9% |
| `gnosissafe-f525da0b` | open | Same-operator Safe 0xd20e4d85's money shows only when returns are counted first (6.5% / 18.9%); otherwise all of it came from 0x09732c94, tied to nobody |
| `gnosissafe-f94332fa` | open | All from 0x477b8d5e, one service's paying account (his note on #6677) |
| `gnosissafel2-0058faed` | open | Holds $9.39M, none of it the owners' under any accounting: it came from 0x061e22d7 87.2%, contract GPv2Settlement 0x9008d1 11.4%, minted or unlinked tokens 1.3% |
| `gnosissafel2-6a602e3e` | open | Holds $7.33M, none of it the owners' under any accounting: it came from 0x0ccecd65 91.4%, 0x9b64588c 8.2% |
| `safe-025d2ee9` | open | 42.3% from same-operator Safe 0xf94332fa, itself paid by 0x477b8d5e; 57.7% from 0x477b8d5e, one service's paying account (his note on #6677) |
| `safe-067668e5` | open | Holds $5.00M, none of it the owners' under any accounting: it came from 0x84fbee76 100.0% |
| `safe-09aca508` | open | All from 0x477b8d5e, one service's paying account (his note on #6677) |
| `safe-1026534b` | open | Holds $6.40M, none of it the owners' under any accounting: it came from 0x37305b1c 93.6%, 0xdfd5293d 6.3% |
| `safe-14718ed9` | open | Holds $4.06M, none of it the owners' under any accounting: it came from 0xbb01a8e2 67.9%, 0xa32c68d3 25.1%, minted or unlinked tokens 6.4% |
| `safe-1a8c5314` | open | Holds $4.12M, none of it the owners' under any accounting: it came from 0x1157a207 48.6%, 0x2d16df2b 23.6%, 0xffbeae41 21.8%. 0x21a31ee1, 0x267be1c1 are exchange-like (over 50,000 transactions), which doesn't tie |
| `safe-2412b59a` | open | Holds $4.51M, none of it the owners' under any accounting: it came from 0x05ff6964 34.2%, 0xeaeaa6d1 32.5%, minted or unlinked tokens 32.3%. 0xf30ba13e is exchange-like (over 50,000 transactions), which doesn't tie |
| `safe-25a84cc1` | open | Holds $6.67M, none of it the owners' under any accounting: it came from 0xde21f729 84.3%, contract GPv2Settlement 0x9008d1 12.8%, contract VaultProxy 0x684ab0 1.2% |
| `safe-30c46bf8` | open | Owners' side under 1% in every accounting: 0x0c74dc6d 69.9%, 0xb65f4a49 30.1%, tied to nobody |
| `safe-3d48c39c` | open | Holds $9.93M, none of it the owners' under any accounting: it came from 0xcd531ae9 70.2%, 0x18e5cd7a 29.8% |
| `safe-41656ccf` | open | Holds $4.45M, none of it the owners' under any accounting: it came from 0x1af263ea 47.1%, 0x4c2c0f0b 15.4%, 0x9bdd6645 10.0% |
| `safe-47ca539b` | open | Holds $7.65M, none of it the owners' under any accounting: it came from 0xf30ba13e 100.0%. 0xf30ba13e is exchange-like (over 50,000 transactions), which doesn't tie |
| `safe-50950e9f` | open | Holds $5.00M, none of it the owners' under any accounting: it came from 0x84fbee76 100.0% |
| `safe-52e5f675` | open | All from same-operator Safes 0x0010ca20 and 0x78893f31, whose money came from 0x9854b367 and 0x205c0ce9 (and lookalike addresses), tied to nobody; their owners paid nothing in |
| `safe-59882a63` | open | Holds $4.03M, none of it the owners' under any accounting: it came from 0x72061b5e 100.0% |
| `safe-6c876098` | open | Holds $6.39M, none of it the owners' under any accounting: it came from 0xb48cfe40 32.3%, 0xa03400e0 14.9%, 0xc82a1e12 12.9% |
| `safe-71f8e2df` | open | Owners' side 0.3% / 0.2% / 0.2%: 0x260b364f paid the rest, tied to nobody |
| `safe-78bd7dcf` | open | Holds $9.24M, none of it the owners' under any accounting: it came from 0xe25c3d38 100.0% |
| `safe-7a36852a` | open | Holds $4.52M, none of it the owners' under any accounting: it came from 0xcd531ae9 100.0%. 0xcd531ae9 is exchange-like (over 50,000 transactions), which doesn't tie |
| `safe-7e560ae5` | open | The owner's 4.44M USDC had reached him in the week before from 0xce438514, for the Safe's own USDT sent to him at block 26,490,038: the Safe's own money coming back, not the owners'. 0% after the pass-through test |
| `safe-8104a13c` | open | Holds $4.10M, none of it the owners' under any accounting: it came from 0x091d1c97 100.0%. 0x477b8d5e, 0xa9bff538 are exchange-like (over 50,000 transactions), which doesn't tie |
| `safe-a5f483e7` | open | Holds $4.46M, none of it the owners' under any accounting: it came from 0xa0100a62 100.0% |
| `safe-a7eea194` | open | Holds $6.71M, none of it the owners' under any accounting: it came from 0x70167b76 36.1%, 0x28c6c062 28.5%, 0xdfd5293d 18.9% |
| `safe-abe0d76c` | open | The owners' USDT, USDC and XAUt had reached them in the week before from LI.FI, CoW and 0x0889e932 payouts, the first of them for USDC 0xa278fa6f sent, tied to nobody (his note). 0% after the pass-through test |
| `safe-b3fe73b3` | open | All from same-operator Safe 0xafe42696, whose owners paid in $444 against $4.36M from 15 untied payers |
| `safe-b63b7bba` | open | 58.3% from same-operator Safe 0x845dfa53, whose money came from 0x09602140 (76%) and 0x39d34c84 (21%), tied to nobody; 0x5a699299 paid the rest |
| `safe-b7e09a37` | open | Holds $4.83M, none of it the owners' under any accounting: it came from 0x4c2c0f0b 100.0% |
| `safe-c3edb924` | open | Former owner 0x3f00e408's 1,398 stETH came out of 0x47176b2a (his withdraw call, block 19,499,610), a contract the Safe itself had paid $5.2M; 0.2% after the pass-through test |
| `safe-c6df5272` | open | 97% from same-operator Safes 0xdc5ba1f2 (owners paid $0; two untied payers) and 0x1e43c5f5 (owners paid $139 against $7.8M from 429 payers) |
| `safe-c906895c` | open | Holds $10.00M, none of it the owners' under any accounting: it came from 0x3cc936b7 100.0% |
| `safe-cc83a84d` | open | Holds $5.05M, none of it the owners' under any accounting: it came from 0x00069d99 50.4%, 0x0833dd50 35.2%, minted or unlinked tokens 13.1% |
| `safe-d0f999f6` | open | Owners' side 0.3% / 0.5% / 0.3%: the rest from 0x10a952df and others, tied to nobody |
| `safe-dbe257c7` | open | Holds $8.01M, none of it the owners' under any accounting: it came from 0xdb095efd 42.0%, contract ERC1967Proxy 0xee7ae8 35.5%, 0x05ff6964 7.0% |
| `safe-dc811fc8` | open | Holds $6.45M, none of it the owners' under any accounting: it came from 0x139fa2f6 31.2%, 0x18e29605 31.2%, 0xa528c25e 25.0% |
| `safe-e7c395aa` | open | Holds $5.00M, none of it the owners' under any accounting: it came from 0xc36249ea 100.0% |
| `safe-e87234f8` | open | Holds $4.80M, none of it the owners' under any accounting: it came from 0x11380556 92.3%, contract Executor 0x645dad 3.0%, 0xfc628325 2.6% |
| `safe-ef1b6997` | open | Holds $5.66M, none of it the owners' under any accounting: it came from 0x9364cfa6 32.8%, 0x480a6913 26.1%, 0x2ec7c077 24.2% |
| `safe-f2dc1f50` | open | Holds $7.57M, none of it the owners' under any accounting: it came from 0xbef66f69 98.9%, contract InitializableAdmin 0x25f222 0.9% |
| `safe-fe4378f4` | open | The owner's 4.7M USDC had reached him in the week before, from 168.3M USDC that 0x0443084c sent him: it passes through, and 0x0443084c is tied to nobody. 0% after the pass-through test |
| `safe-fe855b38` | open | Holds $4.30M, none of it the owners' under any accounting: it came from contract ERC1967Proxy 0xee7ae8 100.0% |
| `safeproxy-2b3d8b4b` | open | Holds $5.00M, none of it the owners' under any accounting: it came from 0xb9281a63 100.0% |
| `safeproxy-2d5d8fe1` | open | Holds $6.07M, none of it the owners' under any accounting: it came from 0xb772fd70 55.2%, contract ERC1967Proxy 0xce4385 15.2%, 0x6781b009 12.4% |
| `safeproxy-4eca01d3` | open | Holds $3.90M, none of it the owners' under any accounting: it came from 0xdfd5293d 49.7%, 0x28c6c062 31.2%, 0x56eddb7a 12.5%. 0x28c6c062 is exchange-like (over 50,000 transactions), which doesn't tie |
| `safeproxy-5ccd0212` | open | Holds $6.28M, none of it the owners' under any accounting: it came from 0x7d9de170 100.0% |
| `safeproxy-5ce04c96` | open | Holds $9.49M, none of it the owners' under any accounting: it came from 0x56719fc0 100.0% |
| `safeproxy-5e6a3d30` | open | Holds $4.65M, none of it the owners' under any accounting: it came from 0xf2c67600 98.5%, 0xe8cfe81f 1.5% |
| `safeproxy-735eb412` | open | Holds $7.94M, none of it the owners' under any accounting: it came from 0x71c9a425 33.6%, 0x9087bf1c 30.9%, 0x56719fc0 18.2% |
| `safeproxy-c938a11e` | open | Holds $5.34M, none of it the owners' under any accounting: it came from contract RelayRouterV3 0xb92fe9 100.0% |
| `safeproxy-f28e0783` | open | Holds $8.84M, none of it the owners' under any accounting: it came from 0x75648a2f 100.0% |
| `safeproxy-f4cefc1f` | open | Holds $6.28M, none of it the owners' under any accounting: it came from 0x1161d43a 100.0% |
| `safeproxy-f7627118` | open | 99.4% from same-operator Safe 0x063d32a0, whose money came from same-operator Safe 0x9a8ba5c1; 0x9a8ba5c1's owners paid in $3.05M and took out $3.00M against $39.2M from 25 untied payers |
