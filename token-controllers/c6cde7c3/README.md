# The wallet behind USDT, XAUt and LEO: `0xc6cde7c3`

Block 26,740,000 (30 December 2026, 02:00 UTC). By parithosh:01a25a43-beea, 2027-01-02.

`0xc6cde7c39eb2f0f0095f41570af89efc2c1ea828` is a MultiSigWallet of 2017. It needs three of six owners. All six are plain accounts that have sent transactions, so their public keys are known. The wallet has no delay, no modules and no guard.

| Token | All of it | In dollars | What three keys do |
|---|--:|--:|---|
| USDT `0xdac17f95` | 80,277,818,764 | $80.2B | `issue` mints any amount to the wallet; `deprecate` points the whole token at another contract |
| LEO `0x2af5d2ad` | 660,000,000 | $5.9B | `issueTokens` on the controller `0xf17ebb3a`, which the wallet owns, mints any amount to the wallet |
| XAUt `0x68749665` | 827,417.63 | $2.9B | `mint` gives any amount to any address |

These are whole supplies, a ceiling for what holders lose. The wallet doesn't hold them and an attacker doesn't get that much. Prices: DefiLlama at the block's time ($0.99927, $8.9765, $3,541.64).

## What was run

`Tether.t.sol`, output in `run.txt`. The wallet counts confirmations by who sends the transaction. A forged key signs a transaction from the owner's account, and the test sends it from there.

- In every run a stranger's call is refused, two keys do nothing, and the third runs the order.
- 1 billion USDT, 1 billion LEO and 1 million XAUt are minted and reach the attacker.
- After `deprecate`, a holder of 15.16 billion USDT shows a balance of 0 and can send nothing. USDT then asks the attacker's contract.
- Three keys remove the other three owners, with no wait.

## What could stop it

USDT's code lets its owner freeze an address. The owner is this same wallet, so the real owners could try to freeze the attacker with their own keys. Three forged keys can remove the other three owners first. Nothing on chain pays dollars or gold for these tokens: USDT's `redeem` only destroys units that the wallet itself holds. So what made-up tokens bring depends on markets and on Tether's own decisions. That was not counted.

## What else the wallet runs

`owns.py` reads 113 contracts that the wallet ever called, held or was named owner of. 22 name it as owner at the block.

- **Smaller tokens it can issue:** aUSD₮ `0x9eead9ce` (50,119,208), two EURT `0xabdf1478` and `0xc581b735` (50,000,050 each), CNHT `0x6e109e9d` (25,000,000), MXNT `0xed03ed87` (20,000,000) and a few empty or test tokens.
- **The gold vault behind aUSD₮**, `0x4c1ec3d1`, and its price and permission contracts. The wallet can replace the vault's code. It held 0.0139 XAUt at the block, so almost nothing could be taken there.
- Four ProxyAdmins: for XAUt and MXNT, for one EURT, for aUSD₮ and its vault, and one with no proxy found.

The supplies say how many units exist, not how many people hold. Most may still be the issuer's own.
