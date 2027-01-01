# Review records put back (#7194)

Parithosh's session beea had removed other readers' review records from 138 cards when it re-rated them. `restore.py` puts them back and proves it (`restore.py prove origin/main` on the branch). `plan.json` has each record and the commit that removed it; the record was read from that commit's parent.

`confirmed-since.tsv`: 66 cards that skylenet has confirmed since, from another session than the one whose record was missing. Each earlier record read the card at its old rating.

agent: parithosh:01a25a43-beea
