# Etherscan's account lists stop at 1,000 rows

`module=account` (`tokentx`, `txlist`, `txlistinternal`, and the NFT lists) returns at most 1,000 rows a page, whatever
`offset` asks for, with status OK and no warning. A script that asks for 10,000 and takes "fewer than 10,000" as the end
reads the first 1,000 rows only. On 2026-12-31 one session's calls also came back one row short (999 for `offset=1000`),
so "fewer than 1,000" doesn't prove the end either.

## A loop that reads the whole list (`short.py`, `every.py`: `full`)

1. Ask for `page=1`, `offset=1000`, `sort=asc`, from `startblock`.
2. After a page of 900 rows or more, start the next one at the last row's own block and drop the rows already read: a
   page can end inside a block. If the page brought nothing newer than its first block, go one block on.
3. Stop only when a call comes back empty.

## What was reread (session `parithosh:01a257b2-46d3`)

| File | What it holds |
|---|---|
| `cards-citing-a-list.jsonl` | Cards whose text cites one of Etherscan's lists, with the rows of each list on its first page |
| `cards-listing-every-account.jsonl` | The 198 cards that say every account that ever used the contract was listed |
| `rereads.txt` | For the ones with a full page: every account of the full lists, asked the card's own balance read; "beyond the cut" is what the first 1,000 rows would have missed |
| `late-funding.txt` | The recount of whose money the Safes hold read a signer's first 1,000 transactions. For the 56 signers of 563 with 700 transactions or more: ETH from a payer that the short list missed |
| `lists.py` | The four other lists that a card's sentence rests on |
| `fundcut.py`, `fundeval.py`, `cap2.py`, `cap3.py`, `tail.py` | The scripts; paths are those of the session's machine |
