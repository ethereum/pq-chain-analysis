# Accounts on the delegates of #3497

#3497 filed PQ-20 entries for EIP-7702 delegates whose code accepts only the account's own key. Each entry sits on
the delegating account that holds the most, and its `copies` counts every account on the same delegate. This folder
lists those accounts for the delegates with `copies` above 1, so that a reader can check the counts (#3550, #3551).

- `<delegate>.tsv`: every account whose code at block 26,650,000 is `0xef0100` + that delegate, with its ETH balance
  in wei at that block. Columns `address`, `balance_wei`.
- `delegates.tsv`: each delegate, its entry's `copies` (`card_copies`), the entry's address (`card_address`), and the
  number of rows in its file (`listed`).
- `blocks.txt`, `scan.py`: how the files were made (below).

65 delegates are listed here, 1,468 accounts in all. **For every one of them `listed` equals `card_copies`, and the
entry's own address is in its file.** Three of the entries were refuted and removed later (#3568, #3588), so the lists
of their delegates `0x77fb3d2f…` (9 accounts), `0x827af3ab…` (2) and `0xca7dd013…` (11) belong to no card today. 260 of the accounts hold ETH, 1.84 ETH together.

## How the files are made

1. **The blocks (XATU).** Each account's last code change up to the block, and the block it happened in. The blocks
   of the accounts now delegated to one of these delegates are `blocks.txt` (1,102 blocks):

   ```sql
   WITH d AS (
     SELECT address,
            argMax(to_value, (block_number, transaction_index, internal_index)) AS v,
            argMax(block_number, (block_number, transaction_index, internal_index)) AS b
     FROM default.canonical_execution_code_diffs
     WHERE meta_network_name = 'mainnet' AND block_number <= 26650000
       AND (startsWith(to_value, '0xef0100') OR startsWith(from_value, '0xef0100'))
     GROUP BY address)
   SELECT DISTINCT b FROM d
   WHERE length(v) = 48 AND substring(v, 9) IN (<the delegates, lowercase, without 0x>)
   ORDER BY b
   ```

   The same `d` gives the count per delegate (`SELECT substring(v, 9), count() ... GROUP BY 1`).

2. **The accounts (archive node).** `scan.py` reads each block of `blocks.txt` with its transactions and recovers the
   authority of every type-4 authorisation to one of the delegates (chain id 0 or 1). It keeps an authority whose
   code at block 26,650,000 is `0xef0100` + that delegate, and reads its balance there. Run:
   `RPC=<archive node> uv run results/7702-accounts/scan.py`.

Every account delegated to one of these delegates at the block got that code in one of these blocks, so step 2 finds
them from the chain; XATU only says where to look. The blocks named 1,643 authorities; 1,468 still delegate to the
same delegate at block 26,650,000, which is the count on the entries.

## Pending: the three largest delegates

| Delegate | Entry | Accounts (`copies`) | ETH held by all of them |
|---|---|---|---|
| `0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2` | contract-73ffff35 | 22,319 | 0 |
| `0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039` | contract-adf2d818 | 5,119 | 0 |
| `0x51f286db35d9d97dca64590ee49c07ccb6698730` | contract-3e3f141f | 1,665 | 0 |

Their 29,103 addresses are not listed here. The node scan of step 2 over their 9,800 blocks would take a day or more
of a shared node, and XATU has no export path that lets an agent write 29,103 rows to a file. Anyone with direct
ClickHouse access can export them with `d` above:

```sql
SELECT address, substring(v, 9) AS delegate FROM d
WHERE length(v) = 48 AND substring(v, 9) IN ('411d38d2…', '4ac40fa1…', '51f286db…')
ORDER BY delegate, address
```

What is established for them, at block 26,650,000:

- **Counts.** The query above, counted per delegate, gives 22,319, 5,119 and 1,665: each entry's `copies`.
- **Balances.** The latest `to_value` per account in `canonical_execution_balance_diffs` (same block bound), summed
  over the accounts of each delegate, is 0: no account on these three delegates holds ETH.
- **Node spot check.** 20 accounts drawn at random (seed 3550) from the authorisations to `0x411d38d2…` that the
  node scan had recovered before it was stopped: all 20 have code `0xef0100411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2`
  and balance 0 at block 26,650,000.
