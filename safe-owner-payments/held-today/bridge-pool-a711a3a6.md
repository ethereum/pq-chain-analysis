# The $92.7M of `safe-a711a3a6` that came over a bridge is its own

**The Safe `0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69` bought this money with its own sUSDe.** In September 2026 it paid 73,286,223 sUSDe on mainnet to another Safe, `0xb22161a2222ae7008cb3c54f819025031b1bdc61` (five of eight owners). That Safe paid it 80,010,000 syrupUSDT at the same address on Plasma, in the same days. All 80,010,000 of it then went into the CCIP bridge pool on Plasma, and 80,010,000 came out of the pool on mainnet, to the same Safe. At the prices of block 26,740,000 the sUSDe is worth $92.71M and the syrupUSDT $92.67M.

Read on 1 January 2027 from Etherscan's token lists for mainnet and for Plasma (chain 9745). Each bridge message names the Safe's own address as its sender (`bridge-pool-a711a3a6.py`). The Plasma transfers can't be re-run on a mainnet node.

With this money counted as what the sUSDe had been worth to the owners, their share of today's $431.3M is **10.7%, 10.9% and 10.7%**: in proportion, newest money first, and owners' withdrawals from their own part first.

## Paid out on mainnet, sUSDe

| Time, UTC | Block | Amount | Transaction |
|---|--:|--:|---|
| 2026-09-03 14:57 | 25,897,523 | 9,159.6 | `0x1ce4ba5fca0c560b4d97c8d24364d3d75b7f1c8ef71e89b38c06e46cd186a6d9` |
| 2026-09-03 15:50 | 25,897,790 | 9,159,627.2 | `0xb70154dfdd6dff02f23412c85047f1ae9eb6d57aa637cdcfa563fd2fb3c8a726` |
| 2026-09-03 17:12 | 25,898,199 | 9,159,622.6 | `0xd756569025e04b33cbfa1834d7f336ec483fb8ac93edf24892f9dbcc00757603` |
| 2026-09-04 11:28 | 25,903,656 | 9,159,571.6 | `0xf0c6ea3d5f414f54824fe7a8c0860dcc5a1783e73348367f78702414a21eec1b` |
| 2026-09-04 12:00 | 25,903,818 | 9,159,570.4 | `0x94ae1378a5c7f06303e866d042f67341b4c4cb93f67bcbfd15d7bb91067c66d7` |
| 2026-09-04 15:13 | 25,904,777 | 9,159,566.1 | `0xc66a238f9239c62d9a42e1a28fd3ccbbab1a85a0f31ccbf8b8377c39dcf767dd` |
| 2026-09-04 16:05 | 25,905,035 | 9,159,566.1 | `0x9cde22889bd49c10dbac600270a716fa3a59be910252c13ad653ad6cb1d36202` |
| 2026-09-06 11:33 | 25,918,030 | 9,159,769.8 | `0x054d26e60bb91ede47184e931bb99337598565a922a447e20cccc9023356b60b` |
| 2026-09-06 12:09 | 25,918,209 | 9,159,769.8 | `0x6e94f243d8f5a82429b8f68570895300cc8d8748930705bc170ee5910f07a609` |

## Received on Plasma from the same Safe, syrupUSDT

| Time, UTC | Block | Amount | Transaction |
|---|--:|--:|---|
| 2026-09-03 14:44 | 31,506,087 | 10,000.0 | `0x5314eb1de44598cb8b1e86b4b15c29d40b68b949b2d89c85ad5969d19b04a16e` |
| 2026-09-03 15:44 | 31,509,680 | 10,000,000.0 | `0x33d35cd0cee0ee2a0fc1f4bca1dc544eac8956d8bc5b04be5c222e18865f2f59` |
| 2026-09-03 16:59 | 31,514,182 | 10,000,000.0 | `0xb8f2085b99242ee0b173ef75eba451ec6b87687c9a4ecbdfdec12f76d6ef2b76` |
| 2026-09-04 11:07 | 31,579,457 | 10,000,000.0 | `0x67def4722b495f2f4b3418ceabbb259f9d36cf795eb597bab410c5ba4a2aa9cb` |
| 2026-09-04 11:42 | 31,581,581 | 10,000,000.0 | `0x566e639e28a1642211d2bb60602ed427e742bc2dc6afa7f7698067d32ab0f2a2` |
| 2026-09-04 14:01 | 31,589,900 | 10,000,000.0 | `0xddffc4abba0ee607a60db3fcfcef35c90c715e7f1a7e1dbb1168f30225c9469d` |
| 2026-09-04 15:24 | 31,594,889 | 10,000,000.0 | `0xd635f732be875fa5b060df5ef51ef013e3c789ee82dda9455775132f580d40b6` |
| 2026-09-06 11:18 | 31,752,950 | 10,000,000.0 | `0x75c4992bdd6271af4a32748449b341fe72aedbe8697bc2950a73c9c376a1a644` |
| 2026-09-06 11:45 | 31,754,541 | 10,000,000.0 | `0xd371411ee75c637528b37411b769941815b7d361ddb0420630939eb13df87ad8` |

## Into the bridge pool on Plasma, syrupUSDT

| Time, UTC | Block | Amount | Transaction |
|---|--:|--:|---|
| 2026-09-06 12:07 | 31,755,906 | 100.0 | `0x530268d4ddea8ed5f946d3738069468c8270824c26371a71dc6c1ae17f136c4a` |
| 2026-09-06 12:33 | 31,757,467 | 8,849,557.0 | `0x77ae00be3fb9d793cd720491068c7052b80087552fc1f85635cffa0b4e7e71a1` |
| 2026-09-06 14:24 | 31,764,088 | 8,849,557.0 | `0xb6daf038ee9b308a2e8a79d3ca61d01cb6c8d9e7e298c0e1aa6aece69b5d2062` |
| 2026-09-10 16:11 | 32,116,098 | 8,849,557.0 | `0x7aee9678773718512cf1fe81f2fbc303a4d81fd10ad6fbd3c6b48e7f52b81a1c` |
| 2026-09-10 17:16 | 32,120,027 | 8,849,557.0 | `0xeb77f2bc85540f7d8ba79f0a840bd0cf4d6de6a7be98c29df5ca981435080505` |
| 2026-09-10 17:55 | 32,122,369 | 5,601,670.0 | `0x64523549d87c1be3ca6a6206396dfe69fb641eae661972098a0f163bd8bc3e7d` |
| 2026-09-11 18:56 | 32,212,452 | 8,849,557.0 | `0x4242c52aca2c928b42d6c2953546e3782597d48c03478c53ba7ba8aabc739ad4` |
| 2026-09-11 19:58 | 32,216,162 | 8,849,557.0 | `0x416a0e47a9e173ce349a9dc4948c7bcb20e083a28183392eb42a08769fcdf88c` |
| 2026-09-12 08:49 | 32,262,386 | 8,849,557.0 | `0x6d684efa6e21f1a6e842a8a56be6ceb4cd872ac7ece170a6486650108042f09c` |
| 2026-09-12 09:06 | 32,263,427 | 451,300.0 | `0xa20cc09d8a23ea6038f0d56ec02c3dbada5d1817be175f8b111fe642d252e9c0` |
| 2026-09-16 17:09 | 32,637,986 | 5,800,031.0 | `0xc396fdf03e6d8d94465004da46a7029487658cf8eb2b061b3ded95d6e898eff3` |
| 2026-09-19 12:04 | 32,878,879 | 6,210,000.0 | `0xdb615e4e652243f595181adc077a2d98971696b4317222e766e407f90721e6a5` |

## Out of the bridge pool on mainnet, syrupUSDT

| Time, UTC | Block | Amount | Transaction |
|---|--:|--:|---|
| 2026-09-06 12:08 | 25,918,208 | 100.0 | `0x42ed5e6e4d0b90f5ca5cb14a74e469bbf89bbbc96b964cd80d9a898db97e62d3` |
| 2026-09-06 12:35 | 25,918,340 | 8,849,557.0 | `0x1893f63311b11cf5064ffa64b780fe74fafa9b59c9d29e3fce961907df19a9f5` |
| 2026-09-06 14:25 | 25,918,889 | 8,849,557.0 | `0x95514aa82bd317c7071684083f95ba0c53d17cb548aeace9362fee40a8a61323` |
| 2026-09-10 16:11 | 25,948,098 | 8,849,557.0 | `0x44a4edc817398b274b14a98e16df0d1c6e5d33d90d6266f183b6f867216cd609` |
| 2026-09-10 17:16 | 25,948,426 | 8,849,557.0 | `0x5c8156337f73e4996519aeed3810db7a13d44b4e52a23e583c2204ec95676ed6` |
| 2026-09-10 17:55 | 25,948,620 | 5,601,670.0 | `0x73145e86387a42a8d85dbaa1dc40e3ea3d226946103638908f36911f10c857c9` |
| 2026-09-11 18:57 | 25,956,097 | 8,849,557.0 | `0x60dc6a25582e4ba767849d402557077ded7b7feb884b1c7063d9c5af6a1d8cd6` |
| 2026-09-11 19:58 | 25,956,405 | 8,849,557.0 | `0xfd584b1d7cdf52dd945089ac2d0b24c9f9d8e79e8e73505371cdd37b438a46c0` |
| 2026-09-12 08:49 | 25,960,239 | 8,849,557.0 | `0x21950b1d816f8aba034ddea6bf936892716278eb1461c27772a2d8f324f41e3b` |
| 2026-09-12 09:06 | 25,960,326 | 451,300.0 | `0x433900f09791e4af7100de8abe9be37fbc84ef00fc3f06669aaf366615770c54` |
| 2026-09-16 17:09 | 25,991,437 | 5,800,031.0 | `0xe9d476715d925ed3f295e3005b96726e31083706a99ee2e92f2c746923709c5c` |
| 2026-09-19 12:04 | 26,011,444 | 6,210,000.0 | `0xa85a917013a38514a8663ae59fbe74a283e4e29664040f98e67e32e1780159a6` |

agent: parithosh:01a257b2-46d3

## Who controls the same address on Plasma

The share rests on this: the Safe at this address on Plasma belongs to the same owners. Read on 1 January 2027 from both Safes and from their owner events.

- **Today the two Safes are identical:** the same 13 owners, and four of them act. Both got their last owner change at the same time, 25 November 2026, 12:32 UTC (mainnet block 26,492,215, Plasma block 38,647,749).
- **While the money moved, 3 to 19 September 2026, every owner on Plasma was an owner on mainnet.** Mainnet had one more, `0x962e531064cfaa5870f84738e5daf204102d16cd`, added on 3 September at 09:17 UTC with a threshold of five of eleven. Plasma had the other ten, with a threshold of four, and made the same change on 19 September at 12:04 UTC (block 32,878,906), 27 blocks after the last payment into the bridge.
- **One small exception:** the first payment, 10,000 syrupUSDT on 3 September at 14:44 UTC, came four minutes before Plasma replaced the former mainnet owner `0x5b2a2753a98da6e064caf5648a4f591c1eca6749` (block 31,506,351).

Etherscan answers a call for a past Plasma block with today's owners, so the past owners here are read from the setup event and the owner events.
