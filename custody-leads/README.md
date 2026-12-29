# Two signature checks that guard more money than their cards show

State at block 26,734,000, on a fork. Test keys replaced the real signers in storage, which stands for forging their signatures; nothing else was changed. All contracts are unverified and were read from the bytecode. Prices are those of `tools/tokens.json` at the block.

## The multisig `0x9188db2825bd0ad76a2ba3aba21274428dc696e5`

It runs any call once two of its four owners signed it. Anyone may send the call, because the signed data carries the sender's own nonce. There is no delay.

| Contract that obeys it | ETH | USDC | USDT | Together |
|---|---|---|---|---|
| `0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4` | 1,339.19 | 345,209 | 437,085 | $2,900,306 |
| `0x0ae7106b8022a771bf1e81dcdd1eacd9a5814c94` | 7.68 | 19,285 | 0 | $31,436 |

- With two test keys as owners, an account with no role took everything in the table (`multisig_custody.py`, `multisig_second_contract.py`).
- Refused: the real owners listed, one key, one key twice, a nonce of another account, and a direct call by a stranger.
- Both contracts have the multisig's address as a constant in their code. No function changes the owners, the threshold or the code, and nobody else can move the money.
- The four owners are accounts without code that have sent no transaction. Their public keys follow from the signatures they gave on chain.

## The vault `0xbba3c74a006f199193645e35a936b75b605cb2bc` and its cold store

The vault holds $146,361. Its cold store `0x230731528a32a11122426e7688e8d9050a484a77` holds $2,284,358: 509.62 ETH, 825,556.50 USDT, 137,250.64 USDC and 10.5 WBTC. The store obeys only the vault.

- Store to vault: two of three cold custodians sign, and a hot custodian's account sends it. Vault to anyone: two of three hot custodians sign, and any account sends it.
- With two hot and two cold test keys, 512.64 ETH, 875,556.50 USDT, 158,561.47 USDC and 10.576 WBTC were paid out (`vault_cold_store.py`). Two hot keys alone reach only what the vault itself holds. Hot keys on the cold call, or one key twice, are refused.
- **The check can be replaced** (`vault_upgrade.py`). The vault's one pauser, `0x7808501d56feb39533c151939e69ef1b89d30026`, pauses it; it got the role in block 11,147,996, no event removes it, and it last paused the vault in block 13,546,741. The owners' multisig `0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02` then names the new code and applies it with two cold signatures. It can also hand the store to another contract while the vault is paused. Hot signatures, or a stranger with the right signatures, are refused.
