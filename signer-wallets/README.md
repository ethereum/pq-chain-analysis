# Contracts with money whose signer keys can be forged

State at block 26,732,540, read-only simulations (`eth_call` with overrides). Test keys are put on each contract's
signer list, which stands for recovering the real keys. An account with no role sends the call, unless noted. Every
contract below refused the call with one signature fewer, and refused it when the test keys were not on the list.

| Contract | Signatures needed | Taken in the simulation | Can the check be changed? |
|---|---|---|---|
| `0x139cfd93dbaf2682b2ceae7aef2465470cfb9ee3` | 3 of 8 | 13,306,100 USDT | Yes: the owners can vote contract accounts in as owners |
| `0x8c33d309157553d69413d98ea853424689c0c2b1` | 3 | 5,397.70 ETH | No |
| `0x8e3a4a7208aa489cc0a1c7290070811b07e60c87` | 1 of 3, sent by another of the 3 | 5,361.57 ETH | No |
| `0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d` | 3 of 8 | 5,485,709 USDT | Yes: the owners can vote new code in (`nxvup.py`) |
| `0xf8a1c5c010c4028123fcbe75391f588b74e69b83` | 2 of 31 | 5,000,000 RLUSD | Only to other ECDSA signers |
| `0xd48ede10152fcad67621fc5a6ae30b5b79fedd68` | 2 of 31 | 1,500,000 RLUSD | Only to other ECDSA signers |
| `0xa2eea193444b16fe2d18cfe977aceeea6dd9c367` | 2 of 31 | 2,004,777 RLUSD | Only to other ECDSA signers |
| `0xe7bfde727524f913118cb7756cde33af1ff29071` | 2 of 5 | 873,746 USDT | Yes: the owners can vote new code in |
| `0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81` | 2 of 3 | 174,991 USDT | Yes: the owners can vote new code in |
| `0x38968cd2ab1630c74769f7a90d173c243c6a3dcd` | 2 of 2 | 1,166.25 ETH | No |
| `0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754` | 2 of 3 | 1,111,236 USDT | No |
| `0xac48c3712cc677d59566c37e6eb5eccccd207d1b` | 2 of 2 | 1,227,639 USDT | No |
| `0x5481fd7c9b121135f2425c58bc55972621e3e44f` | 2 of 3 | 1,027,598 USDT | No |
| `0x14a635549fc5d087d39a0cd1339345b8b8c6fdba` | 2 | 1,147,653 USDC | No |
| `0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1` | 2 of 3 | 1,425,209 USDT | No |
| `0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433` | 1 trader key | 195,928 USDC, through 1inch | Yes: the owner can remove the trader |

The contracts between $100,000 and $1M, same block and same controls (`scripts/w3.py` to `w6.py`):

| Contract | Keys forged | Taken in the simulation |
|---|---|---|
| `0xf2c5001639628e63c866815e55ab5cb24bb3cae4` (now $9.0M) | 2 of 2 | 8,816,333 USDC |
| `0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b` | 1 role key, through USDC's transfer by signature | 873,517 USDC |
| `0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1` | 2 of 3 | 142,000 USDT, the limit of one payment |
| `0xd19d8ee0a736bf643f53e3dc5489ac94e947a482` | 3 of 7 | 507.34 ETH |
| `0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37` | 1 of 3, sent by another of the 3 | 503 ETH |
| `0x8668ae237a1ce6ec475a1ca19b1415e56912f025` | 2 | 473.91 ETH |
| `0x2e69797d37e888d62974a1ffa20816a5f55f898d` | 1, through USDC's transfer by signature | 175,025 USDC |
| `0x33b41fe18d3a39046ad672f8a0c8c415454f629c` | 1 of 3 fixed keys, through USDC's transfer by signature | 438,298 USDC |
| `0xc6e50432a79674e9b8ca0c158246302a658a067c` | 1 of 3, sent by another of the 3 | 533,039 USDC |
| `0xb7edb5d79c1cde621f0ad0bdd01cfe85e017d60f` | 2 of 3 | 466,464 USDT |
| `0x2b9f31f8d148621e601bfc840f2a65d991889709` | 2 of 3 | 453,246 USDC |
| `0x5dc76fd132354be5567ad617fd1fe8fb79421d82` | 3 of 5 | 2.72 WBTC |
| `0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108` | 3 of 8 | 212.55 ETH |
| `0xfac18537eb3edaba15e81ce545fccd5138a02c15` | 2 of 3 | 253,560 USDT |
| `0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc` | 2 of 2 | 250,387 USDC |
| `0x850a21e4fccbe844d809b270e29b05239c157bda` | 4 of 4, sent by an operator account | 135,577 USDT at once |
| `0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7` | 3 of 3, sent by an operator account | 207,694 USDT |
| `0xa2a4bcc34616381e91f304bb18673652d01f8b3c` | 1 | 200,000 USDT |
| `0x9bf1fde54be790a5e33815b72987673223468328` | 1 | 183,357 USDT |
| `0x3ef1c8133d80665ec873ac41e152dda3251a7606` | 1 | 125.49 WETH |
| `0xe2d86d998a497211648db0a18883e6b9d25d0400` | 3 of 5 | 118.02 ETH |
| `0x794c60af4541a30e6c7e9684c96331b1d55e282f` | 1 of 3, sent by another of the 3 | 113.50 ETH |
| `0xd5a21a6a5fa059d54e620fc29f3364ed2e0ffa3e` | 3 | 160,008 USDT |
| `0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4` | 2 | 126,064 USDT |
| `0x98a4def73d8c5ad31c513ca7f8a8008840508cad` | 1 | 82,077 USDT |
| `0x5978c6153a06b141cd0935569f600a83eb44aeaa` | 1 | 20 ETH in one day |
| `0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237` | 1 of 11 engine keys | 112.52 ETH, all of the pool, to an account that never deposited |

`scripts/` holds every script: `w*.py` run the simulations, `w_w21.py`, `g1.py` to `g4.py` write the entries, `gap*.py`
and `cnt.py` make the list. Paths inside them point at one orb and need changing.

Contracts below $100,000 that answer `isValidSignature` (`scripts/w7.py`, `w8.py`; the search is `iv.py` to `iv3.py`):

| Contract | Keys forged | Taken in the simulation |
|---|---|---|
| `0xb49781e8c39c75f413c1178f395bf68b0bee8d00` | the owner's, through Permit2 | 87,957 AUSD |
| `0x60330141cf5911c14cdb400b7ad400b3c3dfdc7a` | 1 role key | 57,113 USDC |
| `0x454bc12c00ad723f93d7c79cdc0e97b5f9ca5ec1` | 1 role key | 45,141 USDC |
| `0xbfb3b7390eab60705e3689dc1f971ac59326f123` | 1 role key | 38,882 USDC |
| `0xdc206fda0b55dbf109e93937c31394fc20c980b7` | 1 role key | 15,773 USDC |
| `0xb0b929571985d6bb8d0cf6d18faf14f0c6f0e276` | 1 role key | 15,331 USDC |
| `0xca0f3f9200e14c07ff848ef42e2a678c2189eb24` | 2 of 3 chairmen, who name a signer | 5,724 USDC |
| `0x1c4a02fec7bc0c17cbc4084b362b192e12171196` | 1 role key | 5,320 USDC |
| `0xf28f6d582b29d26f3e99c67110324e35c1e273de` | 1 admin | 4,865 USDC |
| `0x0c0988e882ceffff0f8da4a645759265d2ca51a5` | the owner's | 2,989 USDC |
| `0x00000000a892451ab99290edbf4179f0c90f078f` | 2 of 3 members, who name a signer | 2,527 USDC |
| `0x5772e60d62f0d670d0523d516cd47419fe832e47` | 1 role key | 2,299 USDC |
| `0x00000000046534fc66d46673efd54583bf8f38cd` | 1 solver | 2,241 USDC |
| `0xc25ee4ab32e412a4c0972dce8e093bddae6d14ce` | 1 role key | 2,091 USDC |
| `0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a` | 1 admin | 1,699 USDC |
| `0xd8279d07f291e125e9f9b8d2560120350763afbc` | 1 admin | 1,699 USDC |
| `0xcd646a9095dac794db453e616a17e8dfe0265b80` | 1 admin | 1,500 USDC |
| `0x7ff15e6412e2f32644cdd8921627ba27c5a803fd` | 1 admin | 1,454 USDC |
| `0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf` | the owner's, through stETH's permit | 0.80 stETH |

A forged signature takes nothing from these:

- WLFI staking `0x196fee96efeaad585483a6d950e70286b6851923`: the signature names no amount. claimRewards pays
  `_claimRewards($, _lockId, msg.sender)` (WLFIStakingAccountingLib.sol 190), so the caller gets its own position's rewards.
- Ethfinex's wrapper `0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011`: withdraw pays the caller from the caller's own
  balance; the signature only ends the caller's own lock early.
- USDm minting `0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2`: an order is also sent by a role holder, names a
  whitelisted benefactor and a beneficiary that benefactor approved, and stable orders are held to a price limit.

These three are read from verified source, not run. The RFQ pool `0x6ddab021daedcfba8c4e12911b906a69da0e6795` holds
nothing any more, so there was nothing to take.

`w21.py N` and `w21c.py N` run one contract; `c_tv.py` needs the order that `TradingVault.t.sol` prints.
`NativeRouterPool.t.sol` is the run behind Native's router and pool. The scripts expect a node gateway on port 8546.
Ratings are not part of this record.
