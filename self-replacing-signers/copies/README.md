# The vaults' copies, ready for tools/copies.py (#6053)

`tools/copies.py` writes a copy's card from a reviewed card in `findings/`, so each line waits until its parent is confirmed there.

| Version | Code size | Parent | Copies without a card | Trial run |
|---|---|---|---|---|
| v1 | 11,849 bytes | `contract-624a356c` | `0x53b25825` | passes |
| v2 | 12,236 | `contract-c884a551` | ten | passes for the two tried |
| v3 | 15,442 | `contract-fe5b2c60`, re-rated on 29 December | `0x21b6d4bd`, `0xa39ec74f`, `0xc226dc64`, `0x3442e07b`, `0x24d4890f` | not run: both cards say INFORMATIONAL |
| v4 | 17,629 | `contract-bd399dae` | `0x51e60f24`, `0xc03aa3fa` | passes |
| v5 | 17,680 | `contract-4d8710f7` | `0xc38c5016`, `0xfb2d40dd` | passes |

    ETH_RPC_URL=<node> uv run tools/copies.py contract-624a356c-rotate-signer-before-migrating --accounts accounts-v1.txt --codes codes-v1.txt --map signers-v1.tsv --write
    ETH_RPC_URL=<node> uv run tools/copies.py contract-c884a551-rotate-signer-before-migrating --accounts accounts-v2.txt --map signers-v2.tsv --write
    ETH_RPC_URL=<node> uv run tools/copies.py contract-bd399dae-rotate-signer-before-migrating --accounts accounts-v4.txt --codes codes-v4.txt --write
    ETH_RPC_URL=<node> uv run tools/copies.py contract-4d8710f7-rotate-signer-before-migrating --accounts accounts-v5.txt --codes codes-v5.txt --write

Inside a version the code differs in the vault's factory address, and in the compiler's metadata for some of v3 and v4. The signers differ for each vault of v1 and v2; `signers-*.tsv` holds them, read from each vault's `signerList()`. In v3 to v5 all vaults name the same three.

All vaults were read at block 26,732,540: the guardian is `0xc4e5bb484f97a99169732931fcc0b5ab503a798d` in each, the EIP-1967 slots are empty, no branch runs a `DELEGATECALL`, and none holds ETH, USDC, USDT or USDG.
