# Who paid into 17 wallets whose signers nobody can change

Read on 2026-12-29 for #6497, up to block 26,732,540, from Etherscan's lists of transactions, internal transfers and transfers of USDT,
USDC, WETH, WBTC and DAI (`payers.py`), and from each payer's own first transactions, code and owners (`links.py`). Etherscan gives at most 1,000 rows a call, so `payers.py` cut the lists of `0x14a63554` (17,084 token transfers and 1,119 transactions); they were read again in full on 2026-12-31. The lists of the other sixteen are complete.
Xatu's transfer table gave the counts for it and for the payment hub. No signer of any of the 17 ever paid into its wallet from its own account.

## The money came from an account tied to a signer

- **`0xac48c371`** (1,227,639.83 USDT). Everything came from the Ownbit multisig `0x0d2fa638` in blocks 12,177,925 (100 USDT) and 12,177,933
  (1,227,539.83 USDT, all it held). That multisig needs all three of its owners, and one of them, `0xa905a19a`, is one of this wallet's two owners. It had
  got the money from two accounts, `0x0681d8db` (692,466.72) and `0x8f22f206` (535,173.11), which aren't identified.
- **`0x8e3a4a72`** (5,361.57 ETH). Everything, 20,409 ETH, came from `0x14e318c0` on 31 December 2020. That account first sent 1 ETH to
  `0x6791a837`, which had no money before (block 11,561,027). `0x6791a837` deployed the wallet 18 blocks later and is one of its three signers. In block 11,561,182 it
  sent the call that paid 1 ETH back to `0x14e318c0`.

## One payer, tied to whoever deployed the wallet, not to a signer

| Wallet | Payer | Tie |
|---|---|---|
| `0x5481fd7c` | `0x64120554`, another Ownbit multisig with three other owners | Paid 20 USDT to the wallet's deployer, sent 10 USDT and got it back on this wallet's signatures, then sent all it held, 1,027,598 USDT |
| `0x2b9f31f8` | `0x49ff942c` | Sent 10 USDC and got it back, then sent the rest. The account that sent the test's return also paid for the deployer |
| `0xb7edb5d7` | `0xa3f9d633` (314,871 USDT) and `0xc15528d0` (151,693), which paid for the first one's gas | A test of 100 USDT went back to `0xa3f9d633` |
| `0x6ee9c261` | `0x6a453ed0`, all 250,387 USDC | One account, `0x302b973f`, paid for the gas of the payer and of the deployer, 18 blocks apart |
| `0x38968cd2` | `0x69598f88` (564.25 ETH) and `0xef1421de` (602.10 ETH) | The first paid for the deployer and for the account that sends the wallet's payments, and got 0.05 ETH back. The second has no tie |

## Many payers, or a payer that serves many

| Wallet | What the transfers show |
|---|---|
| `0xf2c50016` | The payment business described below |
| `0x14a63554` | USDC from 4,425 accounts in 15,965 payments (Xatu), and ETH from 102 accounts; nine accounts were paid in tokens and three in ETH. Several of the largest payers got their gas from the wallet's deployer, `0xbd690d11`, as collecting addresses do. In the full lists two accounts stand on both sides |
| `0x3e408dfe` | 9,851,978 of 9,852,076 USDT in 714 payments from `0xd8fcb19e`, whose last 300 transfers have 203 payers; seven accounts were paid. No account on both sides |
| `0x8668ae23` | ETH from 77 accounts, 15 paid, three on both sides |
| `0xe2d86d99` | ETH from `0x416299aa`, an account that has sent 1.4 million transactions, and from the BitGo wallet `0x3a5cc868` |
| `0xfac18537` | USDT from `0xaa8ba7d4`, an account that has sent 1.7 million transactions |

No payer gets its money back on a scale that would show depositors.

## Nothing to go on

- **`0x8c33d309`:** see `five-wallets.md`: the custodian behind `0x9188db28`.
- **`0x999d6bbd`:** one payment of 503 ETH from another BitGo wallet, `0xee10d544`. BitGo signs for all its customers, so a shared signer would prove nothing.
- **`0xc6e50432`:** USDC from `0xfc303858` and `0xa9db52f6`; neither is tied to a signer.
- **`0x794c60af`:** ETH from `0xcda9d71b`; not tied to a signer.

## `0xf2c50016` in full

- **Signers can't change.** `getOwners` gives two accounts, both needed. Neither has ever sent a transaction or held money. The code at `0x8ff6ebd1` sets owners only in
  `initialize`, which refuses a second call; it has no function that adds, removes or replaces an owner, or changes how many must sign, and no upgrade function. The
  wallet itself only passes calls to that fixed address.
- **What it holds came from swapping.** Since it was set up in November 2026 it took in 17.4 million USDT and 40.4 million USDC. It collects USDT, sends it to `0x6209890c` and gets the same sum in USDC back
  within minutes. 8.69 million of the 8.82 million USDC it holds came back like that on 28 December. The rest is left over from earlier swaps with the same account.
- **The USDT comes from a payment hub.** `0x49f1f136` sent 8.0 million in 44 payments, about twice a day. Since block 26,300,000 that hub was paid by 740 accounts and paid 1,561 others, and no account
  is on both sides. The next largest payers are another multisig, `0x316f7785` (2.4 million), and `0xf6112e49` (2.0 million in 71 payments).
- **It pays out in round sums** of 6 to 8 million USDC to `0x3348bfe6`, `0xf756353c` and `0xaec8ad08`, which few others pay.
- **Who runs it isn't shown.** One account, `0x9e8f59b0`, sends all of its payments, and that account used to collect from the same hub. It isn't a signer.
- **So:** a business that collects other people's payments. Whether what it holds is its own by then, or is still owed to merchants, isn't on chain.
