# Cards whose value changes when lending deposits get a price

`changed.tsv`: every card in `findings/`, `triage/` and `fixed/` with `basis: held` whose `value.usd` would move by more
than `tools/verify.py` allows (1%, at least $5) once deposit tokens of Aave v2, v3, Prime, EtherFi and Spark count as
the token deposited, 1:1. Balances were read at each card's own block. `deposits_usd` uses the prices
that the tool reads from the feeds at that block. For `fixed/`, only addresses that ever received one of
the tokens (Xatu's transfers) were read; all 141 holders found before that filter were in the set.
