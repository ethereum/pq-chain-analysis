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
