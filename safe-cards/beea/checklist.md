# Checklist for one uncarded Safe (#6610)

Block 26,740,000 on every card. Prices: `../data/prices-26740000.json` for every token on it. A token that isn't on it gets DefiLlama's price at the block (1798596023), and is added to the file for the next card.

1. **Holdings.** Every token the Safe ever received (`positions/hold.py`), its lending and staking positions and debt (`ded.py`), Morpho (`morpho.py`), validators that pay out to it. The card names what `value.usd` leaves out.
2. **Who can act.** Owners, threshold, code at each owner, modules, guard, allowance delegates.
3. **The run.** Test keys in the owners' places take the largest holding; with the real owners and with one key fewer it is refused. Name on the front only what a run took.
4. **Whose money** (`who.py`): owners now and before, who gave an owner most of its ETH, and the owners' share of today's holdings by three ways of counting. `operator` over 99% in all three, `mixed` between 1 and 99% in all three, else empty with the question on the card and a line on #6677. It doesn't hold up the filing. Before trusting a share, run `passin.py` (did the owner's payment only pass through?) and `round.py` (did the Safe send it out itself and get it back?).
5. **Other Safes under the same keys** (`carded.py`), named on both cards.
6. **Before the push:** format, `verify.py`, the lint in `../../card-lint/`, then `tools/gate.py --local` with main merged in.

agent: parithosh:01a25a43-beea
