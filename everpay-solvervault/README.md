# everPay, its two copies and a solver vault: what forged keys take

State at block 26,732,540, read-only simulations (`run.py`, `eth_call` with overrides). Test keys stand where the real signers are stored, which stands for recovering those keys. Ratings are not part of this record.

## everPay and its copies

One code under three names. `submit` takes two of three signers' signatures from any sender.

| Contract | Taken with two test keys | One signature | One signature twice | Test keys not listed |
|---|--:|--:|--:|--:|
| everPay `0x38741a69785e84399fcf7c5ad61d572f7ecb1dab` | all 130,847.23 USDC | 0 | 0 | 0 |
| HymxBridge `0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d` | all 7,249.01 USDC | 0 | 0 | 0 |
| Aox `0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae`, with 1,000 USDC placed in it | all 1,000 USDC | 0 | 0 | 0 |

`submit` does not revert when signatures are missing. It stores the confirmations and pays nothing.

## SolverVault `0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf`

It fills LI.FI orders with its own money. `execute` needs a signature of the stored signer and the gas wallet as sender, and a guard checks the call. **The guard doesn't check that the order exists**, and its source says so. So whoever forges the signer's key and the gas wallet's key signs a fill of an invented order that names itself as recipient.

| Run | Result |
|---|---|
| Signer's test key, sent by the gas wallet | all 106,400.74 USDT go to the attacker |
| The same, sent by another account | refused: "Not gas wallet" |
| Another key's signature, sent by the gas wallet | refused: "Bad signature" |
| The test key's signature with the real signer stored | refused: "Bad signature" |

The vault also held 30,679.32 USDC, 35.91 WETH and 0.47 ETH. The settler has a standing allowance for USDC, USDT and WETH, so the same call reaches those tokens; that wasn't run.
