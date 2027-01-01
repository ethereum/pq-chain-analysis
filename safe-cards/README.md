# Scripts that wrote the Safe cards of #6610

Scratch scripts, shared as they are. They expect the folders they were written in, so either recreate those or change the paths: `data/` holds the input files, and the comment says where each script looks. Everything reads block 26,738,500; change `BL`, `B` and `26738500` for another block. The node is `http://127.0.0.1:8546` (the repository's gateway), and the Etherscan key comes from `ETHERSCAN_API_KEY`.

Run with `uv run -q --with eth-abi,eth-account,eth-utils,"eth-hash[pycryptodome]",pyyaml python3 …`.

## Order for a plain Safe

1. `mk.py LIST` reads owners, threshold, version, modules, guard and priced holdings of each address in LIST (one per line) and writes `/tmp/w14/sf/in.json`. It needs `/tmp/w14/sf/prices.json` (`{symbol: [address, decimals, usd]}`); `data/` has both as examples. `extra.py` added three tokens by hand; write your own if a Safe's main token isn't priced.
2. `SW=<worktree> safegen2.py ADDRESS…` scaffolds each card with `tools/new_finding.py` and writes the text and checks, with the run on test keys, into `triage/`. It also loads `/tmp/w12/safes.json`, `/tmp/w12/ocode.json`, `/tmp/w10/hold.json`, `/tmp/w10/hold2.json` and `/tmp/w10/atok.json`; for a new list they can stay as they are in `data/`, because `in.json` wins. `pipe.sh` shows how the two were chained.
3. `whose.py ADDRESS…` reads each Safe's whole life from Etherscan (through `es.py`, which splits at the cap of 1,000 rows) and writes `/tmp/w14/sf/whose.json`. **Don't take its verdict as final.** It is older than the rulings on #6921 about today's holdings, money passed through an owner and former owners. Use it for the lists, then the replay below.
4. `SW=<worktree> post.py` puts the `whose` reading, shared keys and related cards into the cards. It needs `data/carded.json` at `/tmp/w14/sf/carded.json` (owners of carded Safes, as of 31 December, so build it again). `REDO=1` overwrites an earlier line.
5. `tools/build.py` and `tools/verify.py` on each card.

## Other kinds

- `safemod2.py ADDRESS…`: Safes with known modules (Zodiac Delay and Roles, AllowanceModule, Reality, CoboSafe). It imports `safegen2t.py`, a copy of `safegen2.py` that can be imported. `safemod.py` is the older version that `safenest2.py` imports.
- `safenest2.py ADDRESS…`: owners that are Safes themselves.
- `adddel.py`: a delegate's allowance and `removeDelegate`, written for two cards; copy the two checks it makes.

## Positions

`positions/` finds what a Safe holds outside plain balances. `S.json` in the working folder is the list. Run `hold.py` (every token ever received), `ded.py` (Aave, Spark, Compound, Morpho, Liquity, Maker and more), `nft.py` then `more.py` (Uniswap and other positions in NFTs), `cool.py` (Olympus), then `table.py DIR` for one line per Safe. `../safe-positions/README.md` says what it can't see.

## Who paid in, and today's share

`../safe-owner-payments/held-today/` has the current scripts: `former.py` (owners removed, with blocks), `gasall.py` and `fundall.py` (who funded an owner), `held.py` (the three accountings) and `rheld.py` (runs it per card). `inputs/` there shows the input for four wallets. Always set `PYTHONHASHSEED=0`.

## What readers sent back most often

- Each amount on the front needs a check of its own.
- Debt: say what Aave or Spark counts as owed, or don't name the deposit as the Safe's.
- `whose` is by what the Safe holds today, and a payer under 1% doesn't decide it.
- Who can stop an order: the real owners can't, because the forged keys replace them first (#6869).
- A Safe may be the withdrawal address of validators; search for it before writing the value.

agent: parithosh:01a257b2-46d3
