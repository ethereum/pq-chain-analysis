# Whose money: 75 Safes of #7279, #7289 and #7311 on #6677 (#7327)

Read at block 26,740,000 from an archive node and Etherscan's full lists, with validator withdrawals, by the census's rulings (#6709, #6921, and on #7194 the rulings on minted tokens and "acts for clients"):

- The owners' share of what each Safe holds today under three accountings: proportional, newest first, owners' withdrawals first. Owners count as of each payment's block; former owners count as owners.
- Limb 2: a payer ties only through ETH that was the main source of what a signer held when it ran the Safe. An account with over 50,000 transactions, or one serving hundreds of accounts, doesn't tie.
- A same-operator paying Safe counts only in the share of its own money that is the owners', hop by hop; the paying Safes are read the same way (holdings.txt, second part).
- The pass-through test on every owner-side payment, the strictest way (passthrough.txt).
- Tokens minted to a Safe: the minter is named (minters.txt). Every USDC mint found was by Circle's bridge (TokenMinterV2), which isn't a purchase.
- `operator` when the owners' side is over 99% under every accounting; `mixed` when it is 1% or more under every accounting and an untied source is over 1%, and what the owners left is above zero. Otherwise the card stays a candidate.

None of the 75 settles.

## Files

- `holdings.txt`: what each Safe holds, by source ("new" and "ret" as on #7292). "owner", "tied payer", "same-owner Safe" are the owners' side.
- `withdrawals-first.txt`: the same, owners' withdrawals first.
- `ties.txt`: owners, what they paid in and took out, each payer's tie test, paying Safes' shared owners.
- `passthrough.txt`: the pass-through test for 6a3eab9e, c4e0e96a, 452c087a, 89fe8bea and 7be29fdd.
- `minters.txt`: every USDC mint to 37e50ad8, 6cc1f002 and d2930c5e, with its minter.
- `6a3eab9e.txt`: that Safe's tied payer, an account serving thousands.

## Outcome

| Safe | Why it stays open |
|---|---|
| `gnosissafe-075980f3` | 27.1% / 4.0% / 27.1% from same-operator Safe 0x0729ff91, itself fed by same-operator Safes 0x34cafa03, 0x78605df7, 0x164cf077 and 0x1a743bd8. Across the five, owners paid in $312M and took out $407M, and 0x78605df7 alone took $3.06 billion from 22 untied payers |
| `gnosissafe-0bf3c06f` | Holds $4.17M, none of it the owners' under any accounting: it came from 0x9696f59e 40.9%, 0xdfd5293d 22.6%, 0x21a31ee1 10.9%. 0x21a31ee1, 0x9696f59e, 0xdfd5293d funded an owner's runs but have over 50,000 transactions, which doesn't tie |
| `gnosissafe-11986f42` | Holds $2.07M, none of it the owners' under any accounting: it came from contract SipherIBCO 0xf05e0a 99.9% |
| `gnosissafe-1a2e64b8` | Holds $4.81M, none of it the owners' under any accounting: it came from 0xf89d7b9c 50.7%, 0x28c6c062 39.3%, 0x21a31ee1 10.0%. 0xf89d7b9c funded an owner's runs but has over 50,000 transactions, which doesn't tie |
| `gnosissafe-1b169f7d` | Holds $3.85M, none of it the owners' under any accounting: it came from 0x849364ed 62.5%, 0xcd531ae9 7.2%, 0x2c01d0e4 6.9% |
| `gnosissafe-26a56f8d` | Holds $2.52M, none of it the owners' under any accounting: it came from 0xd8d6ffe3 100.0% |
| `gnosissafe-33e9a24f` | Holds $3.47M, none of it the owners' under any accounting: it came from 0x017586e9 45.4%, 0x0d070796 38.2%, 0xde1c31ef 11.9% |
| `gnosissafe-39bf504e` | Holds $3.66M, none of it the owners' under any accounting: it came from 0xddfabcdc 100.0% |
| `gnosissafe-418a0b7c` | Holds $2.02M, none of it the owners' under any accounting: it came from contract WalletSimple 0xd4f3d9 60.0%, 0xea674fdd 39.9%. 0xea674fdd funded an owner's runs but has over 50,000 transactions, which doesn't tie |
| `gnosissafe-5c788277` | Holds $3.86M, none of it the owners' under any accounting: it came from 0x66a7b66d 100.0% |
| `gnosissafe-5e0253a9` | Holds $2.36M, none of it the owners' under any accounting: it came from 0xaa8ba7d4 79.8%, 0x58d44237 8.3%, 0x44016b09 4.8%. 0xf30ba13e funded an owner's runs but has over 50,000 transactions, which doesn't tie |
| `gnosissafe-5f16f83b` | Owners' side 0% / 0.1% / 0% (tied payer 0x66c289af): under 1% |
| `gnosissafe-618b5491` | Holds $4.05M, none of it the owners' under any accounting: it came from 0xe18d90cc 41.7%, contract GPv2Settlement 0x9008d1 29.4%, 0xda530d5e 17.4%. 0x28c6c062 funded an owner's runs but has over 50,000 transactions, which doesn't tie |
| `gnosissafe-6a3eab9e` | 98.1% / 94.9% / 84.4% came from 0x2228e570, which gave signers the ETH they ran it with. But 0x2228e570 took ETH from 6,939 accounts (nonce 35,851), and an account serving hundreds doesn't tie; 92.7-95.4% of its payments had also reached it in the week before |
| `gnosissafe-6e0a1dda` | 26.1% / 31.7% / 26.1% from same-operator Safe 0x4f3a120e, whose owners paid in $4.3M and took out $10.2M against $1.6 billion from 129 payers |
| `gnosissafe-77d33e11` | Holds $2.59M, none of it the owners' under any accounting: it came from contract no source 0xaea97b 25.6%, 0x7faf0127 17.8%, 0xe1d3baa2 8.5%. 0x0d070796 funded an owner's runs but has over 50,000 transactions, which doesn't tie |
| `gnosissafe-830a0ba1` | Holds $4.69M, none of it the owners' under any accounting: it came from contract ERC1967Proxy 0xee7ae8 25.1%, 0x4c2c0f0b 23.5%, 0x18e29605 18.4%. 0x56eddb7a, 0x9696f59e funded an owner's runs but have over 50,000 transactions, which doesn't tie |
| `gnosissafe-8c6c9e4a` | Holds $3.04M, none of it the owners' under any accounting: it came from 0xf97deb1c 58.9%, 0x58edf782 32.3%, contract no source 0x54b8c6 8.8% |
| `gnosissafe-8da064b0` | Owner 0xb7364fca paid in $9 and took out $2.95M; 37.8% is 4.43M DAI and Aave tokens minted to it that the replay can't link, not shown to be a purchase |
| `gnosissafe-ac928c1d` | Holds $3.52M, none of it the owners' under any accounting: it came from 0xdfd5293d 30.8%, 0x28c6c062 25.1%, 0x21a31ee1 14.5% |
| `gnosissafe-b3c0f936` | Holds $4.03M, none of it the owners' under any accounting: it came from 0xa9bff538 53.9%, 0xa29e9639 13.7%, contract HotWallet 0xa9d1e0 8.9%. 0x477b8d5e funded an owner's runs but has over 50,000 transactions, which doesn't tie |
| `gnosissafe-c2110f2b` | Holds $3.61M, none of it the owners' under any accounting: it came from 0x1b9cef6b 85.0%, 0x9fae6435 15.0% |
| `gnosissafe-c3a94737` | Owners' side 2.4% / 1.2% / 2.3% of its $3.15M once AMPL (which the replay can't follow through rebases) is left out. But owners 0xfe2321d7 and 0xdb648153 paid in $1.30M and took out $4.61M, so what they left is below zero; 92.3% came from 0x65c4b6fe, untied |
| `gnosissafe-c4e0e96a` | The replay's 98.2% is the owner's one payment: the Safe's own 118.466 eBTC, sent to him at block 23,282,090 and returned 92 blocks later. Behind it is LBTC that Lombard minted to the Safe against bitcoin whose sender isn't shown, a bridge mint rather than a purchase |
| `gnosissafe-c5174bbf` | Holds $4.43M, none of it the owners' under any accounting: it came from 0x6972b05a 69.0%, 0x2ba338dc 14.4%, 0x1802a0b2 3.7% |
| `gnosissafe-d2930c5e` | Nothing of same-operator Safe 0x7c0db279's money is left in it; the 19.8M USDC minted to it came over Circle's bridge (TokenMinterV2 0xfd78ee91), so it isn't a purchase |
| `gnosissafe-d4f9a165` | Holds $4.30M, none of it the owners' under any accounting: it came from 0xb443790d 100.0% |
| `gnosissafe-dcdcafe8` | Holds $2.57M, none of it the owners' under any accounting: it came from 0x8fca4ade 99.4%, 0x621cc553 0.6% |
| `gnosissafe-e78ccc4d` | Owners' side 0.7% / 0.8% / 0.7%: under 1% |
| `gnosissafel2-24c9ac9c` | All from same-operator Safe 0x2ceb3e99, whose owners paid nothing in; its money came from 0x2187ea96, 0x5b1686a9 and 0x08b8420f, tied to nobody |
| `gnosissafel2-948a3d81` | All from same-operator Safe 0x2ceb3e99, whose owners paid nothing in; its money came from 0x2187ea96, 0x5b1686a9 and 0x08b8420f, tied to nobody |
| `gnosissafel2-c5913a73` | All from same-operator Safe 0x2ceb3e99, whose owners paid nothing in; its money came from 0x2187ea96, 0x5b1686a9 and 0x08b8420f, tied to nobody |
| `safe-0f575355` | Holds $5.66M, none of it the owners' under any accounting: it came from contract Vault 0x5f3b30 61.7%, 0x1553650a 19.3%, contract ERC1967Proxy 0xee7ae8 11.7% |
| `safe-1279152f` | Holds $2.36M, none of it the owners' under any accounting: it came from 0xcd531ae9 51.0%, 0xb48cfe40 18.9%, 0x2a0a6428 6.3% |
| `safe-18382a9d` | Holds $4.71M, none of it the owners' under any accounting: it came from 0xa5cbcdba 99.5% |
| `safe-1c7041d8` | Holds $4.30M, none of it the owners' under any accounting: it came from 0xde7f6ac0 100.0% |
| `safe-25c173a4` | 81.1% / 83.2% / 77.8% from same-operator Safe 0xdf0bdc2c, whose owners paid in $122 against $22.2M from 594 payers |
| `safe-32d2e9da` | Holds $3.40M, none of it the owners' under any accounting: it came from 0x1ab4973a 100.0% |
| `safe-37e50ad8` | Owners' side 0.1%; the 950,000 USDC minted to it came over Circle's bridge (TokenMinterV2 0xfd78ee91), so it isn't a purchase |
| `safe-397470b9` | Holds $4.25M, none of it the owners' under any accounting: it came from 0xad000f8f 97.3%, 0x66673c00 2.7% |
| `safe-3c7055f6` | Holds $3.70M, none of it the owners' under any accounting: it came from 0x1cdbbe9e 100.0% |
| `safe-42fd8da2` | Holds $2.16M, none of it the owners' under any accounting: it came from 0x245c4e02 67.5%, 0x2d610e4e 30.4%, 0x58b70406 2.2% |
| `safe-43e9b82f` | Holds $2.97M, none of it the owners' under any accounting: it came from 0x9696f59e 56.5%, 0x28c6c062 43.5% |
| `safe-452c087a` | 56.2% / 81.9% / 38.2% from 0x774b77bb, which funded an owner's runs, but every payment it made had reached it in the week before (from 0xd1ad9489 and others): 0% after the pass-through test |
| `safe-4561bd83` | Holds $2.21M, none of it the owners' under any accounting: it came from 0x5762face 100.0% |
| `safe-575866fa` | Holds $3.54M, none of it the owners' under any accounting: it came from 0x96445fa6 100.0% |
| `safe-6cc1f002` | Holds $4.55M, none of it the owners' under any accounting: it came from 0x3642cbea 91.9%, minted or unlinked tokens 6.5%, contract GPv2Settlement 0x9008d1 1.4%; the 356,042 USDC minted to it came over Circle's bridge (TokenMinterV2 0xfd78ee91) |
| `safe-7a8b1266` | Holds $2.04M, none of it the owners' under any accounting: it came from 0x260b364f 20.2%, 0xe67e55cb 19.6%, 0x6598abfe 13.6% |
| `safe-7be29fdd` | Owners' side 2.8% / 2.1% / 2.1% in the replay. It comes from same-operator Safes that only returned its own money (0x5029cbe4, 0xfee99976) or hold untied money (0x5b0be18c from MultiSigWallet 0xa646e2, 0x7dc3b586 from 31 payers), and from tied payers whose payments had reached them in the week before: 0% proportional after the tests |
| `safe-7cf8a8b9` | Holds $3.11M, none of it the owners' under any accounting: it came from 0x37305b1c 100.0% |
| `safe-845dfa53` | Holds $3.42M, none of it the owners' under any accounting: it came from 0x09602140 76.3%, 0x39d34c84 20.7%, contract InitializableImmut 0x98c23e 2.2% |
| `safe-89fe8bea` | The owner's $1.5M (62.5%) had reached him in the week before from contract 0xee7ae85f: 0% after the pass-through test; 0xd11a46ad paid the rest |
| `safe-9ae130d9` | Holds $3.44M, none of it the owners' under any accounting: it came from contract VaultProxy 0x86fb84 100.0% |
| `safe-9da1be31` | Holds $4.38M, none of it the owners' under any accounting: it came from 0x7f3e0029 69.7%, 0xf9b5adbe 15.0%, 0x92e6f7ad 8.5% |
| `safe-b272e3bd` | Holds $4.02M, none of it the owners' under any accounting: it came from 0x0d070796 70.9%, 0x71497516 20.2%, 0x7e102ab1 8.9%. 0x0d070796 funded an owner's runs but has over 50,000 transactions, which doesn't tie |
| `safe-b6588f7d` | Holds $2.08M, none of it the owners' under any accounting: it came from 0x23ee4041 47.8%, 0x44a7a252 17.5%, 0x9d98487f 17.1% |
| `safe-bea386a7` | Holds $2.72M, none of it the owners' under any accounting: it came from 0x88f9bf24 48.9%, 0x5bb7ab5e 25.3%, 0x367b865b 14.6% |
| `safe-c0f19dd2` | Holds $2.53M, none of it the owners' under any accounting: it came from contract LegionPreLiquidSal 0x1324d9 98.6%, 0xfa14e39b 0.5% |
| `safe-d0bdf739` | Holds $3.35M, none of it the owners' under any accounting: it came from 0x2cff890f 98.4%, contract THORChain_Router 0xd37bbe 1.6%. 0x2cff890f funded an owner's runs but has over 50,000 transactions, which doesn't tie |
| `safe-d89fa020` | Holds $5.00M, none of it the owners' under any accounting: it came from 0x84fbee76 100.0% |
| `safe-da29a1f2` | Holds $2.93M, none of it the owners' under any accounting: it came from 0xafa2d18b 99.8% |
| `safe-e8a80c66` | Holds $3.72M, none of it the owners' under any accounting: it came from 0xcf512172 99.9% |
| `safe-fad7cee8` | Holds $3.36M, none of it the owners' under any accounting: it came from 0x39f6a6c8 100.0%. 0x39f6a6c8 funded an owner's runs but has over 50,000 transactions, which doesn't tie |
| `safel2-75fbd58b` | Holds $2.79M, none of it the owners' under any accounting: it came from 0x8ce13c17 100.0% |
| `safel2-a82bcc5b` | Holds $6.41M, none of it the owners' under any accounting: it came from 0x03ba854b 74.5%, 0xe512ea4b 14.7%, 0x08c60caf 10.3% |
| `safel2-c46db7fe` | Holds $2.90M, none of it the owners' under any accounting: it came from 0xfedccb7a 100.0% |
| `safeproxy-3a69bd4e` | Holds $5.00M, none of it the owners' under any accounting: it came from 0x25cd586f 100.0% |
| `safeproxy-5386719f` | Holds $4.50M, none of it the owners' under any accounting: it came from 0x332ae359 100.0% |
| `safeproxy-5562531b` | Holds $3.87M, none of it the owners' under any accounting: it came from 0x3d5dc8d8 56.8%, 0xf3e9fdd1 25.8%, 0xde1c31ef 12.9% |
| `safeproxy-6e6f7a17` | Holds $2.34M, none of it the owners' under any accounting: it came from 0x74c344ca 86.2%, 0xef1421de 13.8% |
| `safeproxy-96f7bae9` | Holds $4.28M, none of it the owners' under any accounting: it came from 0x7b5d66d1 66.6%, 0xe8cfe81f 33.4% |
| `safeproxy-bd17f5bd` | Holds $4.00M, none of it the owners' under any accounting: it came from contract ERC1967Proxy 0xce4385 100.0% |
| `safeproxy-beeb43a3` | Holds $2.85M, none of it the owners' under any accounting: it came from 0xd5b71fa1 69.9%, 0x028d1a70 30.1% |
| `safeproxy-c06122b7` | Holds $4.00M, none of it the owners' under any accounting: it came from 0xda29a1f2 100.0% |
| `safeproxy-edfc7b67` | Holds $4.52M, none of it the owners' under any accounting: it came from 0xdf5330b3 100.0% |
