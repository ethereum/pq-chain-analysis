---
id: uncovered-stakeholders
title: "Who has something at stake in the cards the amended EIP-8151 does not cover (PQ-15, 20, 22, 23, 26, 35), and does each account already have code or a delegation?"
authors: [parithosh]
status: published
started: 2026-12-18
published: 2026-12-18
topic: eip-8151
code:
  - https://github.com/ethereum/pq-chain-analysis/tree/a557f4205bbb31adfbb992d4d5c202124dfc034f/studies/uncovered-stakeholders/code
spec:
  repo: ethereum/EIPs
  path: EIPS/eip-8151.md
  commit: "aa898f9d7fb96663cb153d90f97319749a0bffa0"
---

## Goal

The cards of the uncovered patterns say what each contract holds, not who holds it. Outreach and severity need the
accounts with a balance, stake, open channel or deposit in each contract, and whether each account already has code
or an EIP-7702 delegation. An account with code is already in the state that the card describes (for PQ-26 it is
refused today), so those accounts matter most. The study covers the 592 cards of PQ-15 (77), PQ-20 (465), PQ-22
(10), PQ-23 (4), PQ-26 (16) and PQ-35 (20) that were in `findings/` at block 26,650,000 and at this pull request's
base, `bb7550b2c`. Cards filed or re-filed later
are not covered (Limits). This is a list for outreach. It files no finding.

## Setup

- The change: EIP-8151 (ethereum/EIPs at `aa898f9d`) makes `ecrecover` return no address for an account that has
  real code, unless that account's own code vouches for the signature in the same transaction. A contract that checks
  a signature, or a "no code" condition, of an account that has since taken code then refuses it. These cards are the
  patterns where that vouch does not help the party at stake.
- Tools: Foundry `cast` 1.10.1, Python 3.13.5 run through `uv` 0.12.9, the batch reader compiled with solc 0.8.x
  (`pragma ^0.8.20`) through Foundry 1.10.1, and the XATU ClickHouse service as of 2026-12-18.
- State at block 26,650,000, read through a reth archive node. Every account's code (none, an EIP-7702 delegation,
  or other code) and its ETH balance come from the node at that block.
- XATU `clickhouse-raw` (mainnet: `canonical_execution_logs`, `_transaction`, `_code_diffs`, `_storage_diffs`,
  `_balance_diffs`, `_contracts`), up to the same block, finds the candidate accounts and counts them. XATU's tool
  returns rows as text, so large populations are counted there and only the subsets below are listed. The SQL is in
  Procedure.
- "Delegated at the block" in XATU: the latest `code_diffs.to_value` (by block, transaction index, internal index)
  between block 22,431,084 (Prague) and 26,650,000 starts with `0xef0100`.
- Per-account reads go through one `eth_call` for each batch of 300 to 400 accounts. The call runs a small read-only
  batch contract that is never deployed. A state override places its code at an unused address. It reads each
  account's code size, the first 23 bytes of its code and its balance, and makes the same view call on a target with
  many calldatas.

## Procedure

1. **The cards.** Every file in `findings/` whose `pattern` is one of the six, with its address (`results/summary.csv`
   lists all 592).
2. **PQ-20 (an account's own logic).** XATU: the accounts whose delegation at the block points to each of the 465
   delegates, with their ETH from `balance_diffs`. Only 12 delegates have any account. Their 79 accounts are re-read
   at the block (`rows-pq20.csv`).
3. **PQ-23 (EntryPoints).** XATU: the accounts in `Deposited` logs (topic0 `0x2da466a7…`). The deposit is the low 112
   bits of slot `keccak256(account . 0)` (`StakeManager.deposits`) in `storage_diffs`. Two spot checks match
   `balanceOf` on the node. XATU counts depositors, deposits above zero and those delegated. The 25 largest
   deposits per EntryPoint are listed and re-read with `balanceOf` at the block (`rows-pq23.csv`).
4. **PQ-26 (only an account without code may withdraw).**
   - The nine FoMo3D-style games (f3dplus, fomo3dlightning, fomo3dlong, the two fomo3dshort cards, fomogame,
     readyplayerone, star3dlong and supercard): every player id, with `plyr_(id)` and `getPlayerVaults(id)` read at
     the block, until five empty batches of 300 ids in a row. Each player with `win + gen + aff > 0` is listed
     (`rows-pq26_fomo.csv.gz`).
   - DCBVault: `users(0, account)` shares for its transaction senders that are delegated at the block.
   - CryptoCyte: `balanceOf` for every recipient of its `Transfer` logs.
   - The four unverified games have no per-player getter. Their transaction senders that are delegated at the block
     are listed without an amount (`rows-pq26_other.csv`). XATU counts every contract's senders and delegated senders.
5. **PQ-15 Connext Vector channels.** `getAlice()` and `getBob()` of each of the 19 channels at the block
   (`rows-channels_vector.csv`).
6. **The rest of PQ-15, plus PQ-22 and PQ-35.** XATU: the addresses in indexed topics 1 to 3 of each contract's own
   logs (a 32-byte word with 12 zero bytes), counted per card with those delegated at the block. The SQL also drops
   words whose first four address bytes are zero (`substring(tp,27,8) != '00000000'`): precompiles, protocol and
   chain ids and other address-shaped values, such as zkLink's `0x0000000000000000000000000000470000000001`. A real
   account whose address starts with four zero bytes would be dropped too; none of the listed rows has that form. A
   card naming at most 30 is listed in full; for the others, only the delegated ones. The four largest
   (TransactionManager 0x31efc4ae, the tBTC Bridge 0x5e4861a8, the GSN RelayHub 0xd216153c, zkLink 0x35d173cd) are
   counted only (`rows-named.csv`). A name in a log is a lead: a party, a counterparty or a token. It is not a stake.
7. **Summary.** One row per card: the population counted, how many of it are delegated at the block, and what the
   listed rows show (`summary.csv`).

The XATU queries, with `<…>` for the address lists taken from the cards:

```sql
-- delegated at the block (used in every query)
SELECT address, argMax(to_value,(block_number,transaction_index,internal_index)) cur
FROM default.canonical_execution_code_diffs WHERE meta_network_name='mainnet'
  AND block_number BETWEEN 22431084 AND 26650000 AND address GLOBAL IN (<candidates>)
GROUP BY address HAVING startsWith(cur,'0xef0100')
-- PQ-23 deposits
WITH dep AS (SELECT DISTINCT address ep, concat('0x',substring(topic1,27)) acc,
       lower(concat('0x',hex(keccak256(concat(unhex(substring(topic1,3)),unhex(repeat('0',64))))))) slot
     FROM default.canonical_execution_logs WHERE meta_network_name='mainnet' AND block_number<=26650000
       AND address IN (<EntryPoints>) AND topic0='0x2da466a7b24304f47e87fa2e1e5a81b9831ce54fec19055ce277ca2f39ba42c4'),
 st AS (SELECT address ep, slot, argMax(to_value,(block_number,transaction_index,internal_index)) v
     FROM default.canonical_execution_storage_diffs WHERE meta_network_name='mainnet' AND block_number<=26650000
       AND address IN (<EntryPoints>) AND slot GLOBAL IN (SELECT slot FROM dep) GROUP BY ep, slot)
SELECT dep.ep, dep.acc, bitAnd(reinterpretAsUInt256(reverse(unhex(substring(st.v,3)))),
       toUInt256('5192296858534827628530496329220095')) deposit
FROM dep LEFT JOIN st ON dep.ep=st.ep AND dep.slot=st.slot
-- PQ-26 senders
SELECT DISTINCT to_address, from_address FROM default.canonical_execution_transaction
WHERE meta_network_name='mainnet' AND block_number<=26650000 AND to_address IN (<PQ-26 contracts>)
-- PQ-15, PQ-22, PQ-35 named addresses
SELECT DISTINCT address, concat('0x',substring(tp,27)) FROM (SELECT address, arrayJoin([topic1,topic2,topic3]) tp
  FROM default.canonical_execution_logs WHERE meta_network_name='mainnet' AND block_number<=26650000
  AND address IN (<contracts>)) WHERE startsWith(tp,'0x000000000000000000000000') AND substring(tp,27,8) != '00000000'
-- PQ-20 accounts per delegate: the "delegated at the block" query, grouped by substring(cur,9), joined with the
-- latest canonical_execution_balance_diffs.to_value of each account.
```

## Reproduce

The code is in [`code/`](code/): `queries.sql` (the XATU queries), `Lens.sol` with its bytecode `Lens.hex` (the batch
reader), `lens.py`, `stake.py` (one function per family), `agg_inputs.py` (the counts that the queries returned) and
`summary.py`. With direct XATU access and an archive node:

1. Write `cards.tsv` next to `code/`: one tab-separated row per card of the six patterns at the base commit, with its
   pattern, id, address, name, `value.usd` and status.
2. Run `queries.sql` and save each candidate list next to `code/`, under the file name that `stake.py` opens. These raw
   lists are not in the repository.
3. In `code/`, run each family, then the summary. The results go to `out/`.

```sh
export ETH_RPC_URL=<archive node> LENS_BLOCK=26650000
for f in channels_vector pq20 pq23 pq26_fomo pq26_other named; do
  uv run --with eth-abi --with eth-utils --with pycryptodome python stake.py $f; done
uv run python summary.py
```

The FoMo3D id scan is about 300 calls and took about 20 minutes. Everything else took a few minutes.

## Results

| Pattern | Cards | Population counted (XATU) | Of it delegated at the block | Listed rows | Listed with code or delegation |
|---|---|---|---|---|---|
| PQ-15 | 77 | 45,294 named addresses and channel participants | 3,181 | 349 | 211 |
| PQ-20 | 465 | 79 accounts on 12 delegates | 79 | 79 | 79 |
| PQ-22 | 10 | none (the oracles emit no logs that name accounts) | 0 | 0 | 0 |
| PQ-23 | 4 | 326,642 accounts with a deposit | 110,616 | 100 | 100 |
| PQ-26 | 16 | 35,227 transaction senders | 2,011 | 18,776 | 626 |
| PQ-35 | 20 | 109 named addresses | 8 | 40 | 14 |

- **PQ-26 is where accounts with money are already locked out.**
  - The nine FoMo3D-style games owe 18,646 player entries 1,299.6 ETH in unwithdrawn vaults. A player entry is one
    account in one game; the entries belong to 17,668 distinct accounts.
  - **499 of those entries belong to accounts that already have code or an EIP-7702 delegation**, so `withdraw()`
    refuses them at the block. They are owed 13.57 ETH, 12.79 ETH of it in FoMo3Dlong (425 entries). They belong to
    **477 distinct accounts**: 255 contracts and 222 delegated accounts. Outreach would contact 477 accounts.
  - The 244 delegated entries (222 accounts) can each clear the delegation with the account's own key and withdraw.
    The 255 contracts are refused by `withdraw()` for good.
  - A DCBVault staker that is delegated at the block holds 21,572 pool-0 shares.
  - The four unverified games have 112 delegated players, with balances not readable.
- **PQ-23 (EntryPoints):**
  - v0.6 (0x5ff137d4) holds 327.2 ETH of deposits for 221,755 accounts, 43,738 of them delegated.
  - v0.7 (0x00000000…a032) holds 66.5 ETH for 103,563 accounts, 65,763 delegated.
  - v0.8 (0x4337084d…f108) has 1,247 accounts with a deposit, 1,087 delegated.
  - v0.9 (0x43370900…d009) has 77 accounts, 28 delegated.
  - Of the 100 largest depositors listed (25 per EntryPoint), 97 are contracts and 3 are delegated, so all have
    code: these are smart accounts and paymasters. The rest of the 326,642 were counted, not classified. Deposits are
    small: 6,652 accounts hold 0.01 ETH or more.
- **PQ-20:**
  - 453 of the 465 delegates have no account pointing to them at the block.
  - The other 12 have 79 accounts holding 0.0036 ETH in all.
  - The account at stake in PQ-20 is the delegating account itself, so its "code" is the delegation by definition.
- **PQ-15:**
  - The 19 Connext Vector channels have 21 distinct participants. None has code or a delegation, and one node,
    0xe6887c0c…a910, is Alice in 18 of them.
  - Delegated addresses named in logs concentrate in the Gluon apps (Derivatives 22, Spot 15), the dToken channels
    (0xdfa6edae, 44), Choon (24) and Dicether (23). These are leads for each card's second reading, not stakes.
- **PQ-22:** the parties at stake are the users of the OP Stack bridges and the bond holders of their dispute
  games, not accounts of the PreimageOracle. This method does not list them (Limits).

## Limits

- **The card list is a snapshot.** It is the 592 cards at block 26,650,000 and base `bb7550b2c`. Later cards of these
  patterns are not covered, and some of the 592 have since been removed or re-filed (the PQ-20 cards on delegate
  logic moved to their accounts).
- **Large populations are counts, not lists:** PQ-23's 326,642 depositors and PQ-26's 35,227 senders. PQ-15's four
  largest log populations are counts only, and the FoMo3D lists contain only players owed something. The SQL above
  produces the full lists for anyone with direct ClickHouse access.
- **Names in logs are a lead.** They include tokens and counterparties. They miss accounts that appear only in data
  fields (AdEx's channel ids, for one) and contracts that emit no logs (the PreimageOracles).
- **The four unverified PQ-26 games have no per-player getter,** so their delegated players are listed without an
  amount. Players without code are not listed there.
- **DCBVault is read for pool 0 only.**
- **XATU coverage.** Delegations are read from `code_diffs` since Prague. ETH balances for PQ-20 come from the
  node; the XATU totals in the table use `balance_diffs`.
- **PQ-22's real stake is outside these contracts:** the bridges' TVL and the dispute games' bonds. A study of the
  OP Stack chains' games would list it.
