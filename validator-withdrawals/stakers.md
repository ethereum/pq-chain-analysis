# Who paid for the validators staked today

`paid.tsv` counts every deposit that names a wallet. That is not the same as the stake a wallet can order out today. It misses validators whose withdrawal address was set to the wallet later, it misses deposits the wallet made itself without naming itself, and it still counts validators that have exited. This table starts from the validators staked at epoch 499,359 (block 26,738,500) and follows each to its deposits by public key.

- Validators: those whose latest withdrawal credentials hold the wallet's address and whose status isn't `withdrawal_done`.
- Merged: a validator that a request of EIP-7251 merged into one of them counts with it.
- Deposits: the deposit contract's `DepositEvent` logs with one of these public keys, each log once.
- Payer: the sender of the transaction when its value covers the deposits, else the contract it called. The sixteen wallets from `4d540d0a` to `73757504` were read by sender only. Where that sender ran the wallet, the table says "the wallet".
- Owner: read with `getOwners()` at the block of the first deposit and at block 26,738,500, and from the wallet's own events for removed owners. "An owner later" means that the payer joined the owners after its first deposit. `roles.py` and `roles.txt` read every row again on 1 January 2027, with `getOwners()` at the first and last deposit and at the block, and the added and removed events: one row was wrong, `ede48ff3`, whose payer had left before it paid.

Tables: Xatu `canonical_beacon_validators`, `canonical_beacon_validators_pubkeys`, `canonical_beacon_validators_withdrawal_credentials`, `canonical_beacon_block_execution_request_consolidation`, `canonical_execution_logs`, `canonical_execution_transaction`. Accounts are named by their first eight hex digits.

| Wallet | Payer | ETH | First and last block | Payer's role |
|---|---|--:|---|---|
| `09ce944d` | `df74e090` | 1,600 | 11,258,299 to 11,258,414 |  |
| `09ce944d` | `2858fa89` | 800 | 11,263,563 to 11,263,600 |  |
| `09ce944d` | `ff3f5f31` | 800 | 11,256,119 to 11,256,176 |  |
| `09ce944d` | `10fbfe71` | 786 | 22,469,340 to 22,812,886 | an owner |
| `0f7f8461` | `42a3bf5b` | 960 | 17,488,778 to 17,525,324 |  |
| `1038411e` | the wallet | 460 | 25,072,425 to 25,625,370 |  |
| `1038411e` | `48390f8c` | 75 | 24,062,521 to 24,062,702 |  |
| `1038411e` | `7e9d7fc7` | 32 | 11,307,798 to 11,307,798 |  |
| `165ff4d6` | `eff281f1` | 2,016 | 22,196,783 to 24,663,848 |  |
| `165ff4d6` | `1d907426` | 32 | 22,160,828 to 22,160,828 |  |
| `1758f7c0` | `c06b403e` | 960 | 11,301,053 to 11,301,160 |  |
| `1758f7c0` | `bf5bd7dd` | 960 | 11,320,201 to 11,320,292 |  |
| `1758f7c0` | `de63e51f` | 960 | 11,395,040 to 11,395,193 |  |
| `1d00477e` | `d454f36f` | 487 | 23,571,760 to 26,248,411 |  |
| `21539334` | `4be833c2` | 2,208 | 14,366,384 to 14,366,424 |  |
| `237dee52` | `71ff41bf` | 1,664 | 13,805,904 to 13,805,955 |  |
| `23c4f783` | `40df8897` | 512 | 23,285,589 to 26,516,994 | an owner |
| `23c4f783` | `7b42c2cb` | 32 | 14,926,143 to 14,926,143 |  |
| `252152a3` | `82d9730e` | 7,119 | 11,402,350 to 26,670,891 | an owner later |
| `252152a3` | `86d76996` | 6,561 | 16,764,919 to 25,547,974 | an owner later |
| `252152a3` | `2d5dd8b1` | 5,355 | 17,152,079 to 22,522,771 | an owner |
| `2557c9be` | `939565b8` | 320 | 12,056,952 to 12,903,848 |  |
| `2557c9be` | `04d3d9d2` | 96 | 17,308,533 to 17,342,877 | an owner |
| `2a2eb5aa` | the wallet | 4,521 | 23,555,404 to 24,912,179 |  |
| `2d889e57` | `b6de6399` | 1,600 | 17,259,119 to 17,344,268 | an owner |
| `2ef3e4bf` | `d2f35fc3` | 3,520 | 11,214,967 to 18,968,016 | an owner later |
| `2ef3e4bf` | `d21b3247` | 2,880 | 18,624,480 to 18,753,684 | an owner then, not today |
| `30a5066b` | `5efaefd5` | 3,456 | 11,302,298 to 11,302,378 |  |
| `3217b819` | `0035fc52` | 320 | 11,191,918 to 11,191,918 | an owner later |
| `446c183d` | the wallet | 651 | 25,539,026 to 25,950,353 |  |
| `446c183d` | `a2f36185` | 96 | 25,063,718 to 25,063,718 |  |
| `446c183d` | `b064c124` | 32 | 24,943,163 to 24,943,163 |  |
| `4c696190` | `7badde47` | 3,008 | 11,298,811 to 11,298,840 |  |
| `4d540d0a` | the wallet | 1,024 | 23,376,386 to 24,372,881 |  |
| `4d540d0a` | `6e94cea0` | 12 | 26,105,275 to 26,105,275 |  |
| `4e4f73f5` | `5f48f5a1` | 460 | 16,155,412 to 24,021,328 | an owner |
| `520a5370` | `ef00443f` | 992 | 11,317,191 to 11,373,225 |  |
| `520a5370` | `7106324c` | 32 | 11,317,323 to 11,317,323 |  |
| `52e1e8f2` | `26b9b0bb` | 558 | 11,767,051 to 24,238,853 | an owner later |
| `55c62e88` | `64e75f3b` | 320 | 20,565,437 to 20,565,437 |  |
| `55c62e88` | the wallet | 328 | 22,477,745 to 23,665,050 |  |
| `5734e15c` | `ea92aafb` | 320 | 11,866,914 to 11,866,914 |  |
| `5734e15c` | `e0ad1aba` | 320 | 17,930,974 to 17,930,974 |  |
| `5734e15c` | `63b1f9ab` | 96 | 11,762,098 to 11,762,098 | an owner later |
| `595bf4ec` | `cfe058a7` | 5,184 | 23,084,207 to 25,396,564 |  |
| `595bf4ec` | the wallet | 2,430 | 26,508,197 to 26,508,210 |  |
| `595bf4ec` | `cb897203` | 320 | 26,244,652 to 26,244,652 |  |
| `595bf4ec` | `2c00df86` | 256 | 17,118,184 to 17,118,196 |  |
| `5b082bfa` | `4e4b1816` | 160 | 11,303,542 to 11,305,793 |  |
| `5b082bfa` | `42f7f371` | 128 | 11,307,725 to 11,308,175 |  |
| `5b082bfa` | `00604fcf` | 32 | 11,198,881 to 11,198,881 |  |
| `5c5251ca` | the wallet | 2,000 | 26,211,144 to 26,211,144 |  |
| `5e834523` | the wallet | 235 | 23,464,877 to 23,464,877 |  |
| `5e834523` | the wallet | 58 | 25,631,379 to 25,631,379 |  |
| `5e834523` | `f9875c16` | 32 | 23,391,921 to 23,391,921 |  |
| `5edd46e5` | `50485839` | 6,176 | 24,944,853 to 24,957,532 |  |
| `669d422a` | `84712cc9` | 12,800 | 20,798,936 to 20,910,678 |  |
| `669d422a` | the wallet | 12,516 | 22,537,601 to 22,767,721 |  |
| `669d422a` | the wallet | 4,534 | 26,237,052 to 26,293,919 |  |
| `73017ba6` | `2953fe67` | 448 | 15,543,652 to 15,550,300 |  |
| `735bfd34` | `5a436013` | 480 | 25,781,390 to 26,633,948 |  |
| `7ebcb27e` | `546da63a` | 1,344 | 18,949,951 to 19,645,546 | an owner |
| `84f7977e` | `728722c7` | 352 | 18,886,935 to 18,886,935 |  |
| `84f7977e` | the wallet | 128 | 23,056,238 to 23,056,238 |  |
| `857f74fb` | `91fd7e64` | 256 | 11,194,974 to 11,195,003 |  |
| `857f74fb` | the wallet | 45 | 22,646,908 to 22,646,908 |  |
| `91f20aa0` | `34cb778e` | 16,500 | 24,360,524 to 24,360,626 |  |
| `974eb987` | `9fcd533a` | 1,248 | 20,690,526 to 26,496,235 |  |
| `a09f3431` | `d21b3247` | 3,520 | 18,638,742 to 18,753,311 | an owner then, not today |
| `a09f3431` | `d2f35fc3` | 1,600 | 18,967,749 to 18,967,872 | an owner later |
| `a09f3431` | `6c26a07c` | 1,280 | 14,697,109 to 14,734,852 | an owner later |
| `a3a5ef80` | `43a0927a` | 512 | 11,478,650 to 11,478,660 |  |
| `a4961892` | `ea09738a` | 576 | 23,441,721 to 26,249,756 |  |
| `a4961892` | `2e2f4dfa` | 32 | 12,615,433 to 12,615,433 |  |
| `a4e9f941` | `964d416e` | 1,248 | 18,356,716 to 19,820,007 |  |
| `a4e9f941` | `c7433703` | 320 | 18,294,472 to 18,297,138 |  |
| `b4da5233` | `dc96b01c` | 2,304 | 13,805,927 to 13,805,997 |  |
| `b665c84e` | `9c29be3f` | 5,632 | 17,054,950 to 22,414,176 |  |
| `b665c84e` | `5bc40092` | 3,200 | 11,316,875 to 11,317,383 |  |
| `b665c84e` | `efb331ce` | 3,104 | 11,316,560 to 11,319,253 |  |
| `b665c84e` | `7a333ba3` | 2,240 | 11,371,514 to 11,371,634 |  |
| `b665c84e` | `4fa0af76` | 1,664 | 11,318,875 to 11,318,920 |  |
| `b665c84e` | `7023dcce` | 1,024 | 11,318,845 to 11,318,851 |  |
| `c3e925b3` | `95b7c838` | 640 | 19,213,204 to 19,632,555 | an owner then, not today |
| `c5c158c0` | `72a61050` | 6,400 | 20,790,995 to 22,731,949 | an owner |
| `c7599b60` | `e2c29d3f` | 6,176 | 16,089,676 to 16,190,081 |  |
| `c7599b60` | `ea5e89e3` | 384 | 11,191,772 to 12,155,647 |  |
| `c7599b60` | `a7252dea` | 64 | 13,513,508 to 13,519,012 |  |
| `c7f1754d` | `83477d2a` | 704 | 26,544,757 to 26,545,571 | an owner |
| `d286b452` | `3bbb9362` | 1,203 | 22,918,541 to 22,918,541 | an owner then, not today |
| `d530d401` | `e2c29d3f` | 3,072 | 16,231,714 to 18,699,103 |  |
| `d8cff6c6` | `743701dd` | 384 | 21,231,449 to 22,126,116 | an owner then, not today |
| `d9658436` | `0c560e8b` | 768 | 24,068,469 to 24,140,888 | an owner |
| `dcf0e9ff` | `5cbe28a9` | 1,800 | 23,740,841 to 23,741,058 |  |
| `e52bfe53` | `e8deb20a` | 608 | 13,923,509 to 17,153,885 | an owner later |
| `e52bfe53` | `2ea45832` | 32 | 11,584,245 to 11,584,245 | an owner later |
| `ede48ff3` | the wallet | 1,120 | 24,284,393 to 24,284,445 |  |
| `ede48ff3` | `72b6e127` | 128 | 17,382,788 to 17,382,814 | an owner before, removed at 17,156,064 |
| `ede48ff3` | `1274e749` | 32 | 17,219,879 to 17,219,879 |  |
| `ef2a2b46` | `4e212900` | 736 | 18,398,656 to 18,398,944 |  |
| `ef2a2b46` | `4b1f31eb` | 224 | 18,400,797 to 18,400,858 |  |
| `ef2a2b46` | `9d4b1b28` | 96 | 18,262,765 to 18,263,284 | an owner then, not today |
| `ef2a2b46` | `8ad770ca` | 32 | 18,398,616 to 18,398,616 | an owner |
| `ef2a2b46` | the wallet | 32 | 18,408,692 to 18,408,692 |  |
| `f05d66f3` | `900799e9` | 992 | 12,292,691 to 12,292,724 |  |
| `f05d66f3` | `7cb6113a` | 640 | 17,462,378 to 20,884,324 |  |
| `f05d66f3` | `8d29e853` | 192 | 12,292,482 to 12,292,949 |  |
| `f05d66f3` | `e5d81256` | 96 | 12,292,626 to 12,292,632 |  |
| `f468097a` | `354235df` | 480 | 14,065,016 to 14,125,544 | an owner then, not today |
| `f468097a` | `79b5c1b2` | 384 | 12,752,000 to 17,143,292 |  |
| `f63ea0c0` | `8b3ecac5` | 640 | 18,455,079 to 18,455,079 | an owner later |
| `f910ad6a` | `fe32fbf3` | 224 | 11,595,808 to 11,595,818 |  |
| `f910ad6a` | `6a64f3c0` | 224 | 11,441,326 to 11,441,335 |  |
| `f910ad6a` | `68586754` | 317 | 17,529,440 to 22,555,138 | an owner |
| `f910ad6a` | `f65ed197` | 96 | 13,936,737 to 13,936,761 |  |
| `f910ad6a` | `92d7737e` | 32 | 11,311,341 to 11,311,341 |  |
| `fb889b8a` | `90cd6319` | 480 | 22,276,637 to 22,276,691 |  |
| `fb889b8a` | the wallet | 188 | 24,750,245 to 24,978,613 |  |
| `a684e47a` | `a8e80231` | 17,248 | 17,558,848 to 17,576,941 |  |
| `a684e47a` | `dbe3c041` | 8,992 | 17,671,006 to 17,684,567 |  |
| `a684e47a` | the wallet | 13,360 | 22,527,396 to 26,259,545 |  |
| `a684e47a` | `bd3a980a` | 5,792 | 17,556,911 to 17,577,607 | the only owner then, not one today |
| `a684e47a` | `a46680f6` | 2,624 | 19,349,098 to 19,349,098 | an owner |

Payers below 1% are left out. Of `b665c84e` the table shows the six largest: 29 accounts paid for it, 26 of them in November and December 2020, before the wallet was named.
