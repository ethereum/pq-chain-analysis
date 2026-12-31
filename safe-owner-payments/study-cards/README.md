# Who paid into 21 multisig wallets the first study found (#6921)

`output.txt` has one line per wallet: the verdict, what it holds (H), what its owners paid in and took out, everything
that came in (T), accounts that had funded an owner, other payers, and money that had reached an owner in the week
before. It covers every token the wallet received that DefiLlama prices, at block 26,738,500, from Etherscan's full
lists. `read.py` makes it; `whose.py` holds the rules of the recount on #6709.

Corrections made by hand after this run, and on the cards:

- `safe-db6e9e73`: `0xe6c41b82` is the key in its roles module and moves the wallet's own money. Its $54.4M are no
  payments, so the owners took out more than they paid in, and `whose` is open.
- `safe-2bf916f8`: the stake of its validators isn't in these lists. An owner made most of the deposits, with ETH from
  three other accounts (#6709, issuecomment-8252042332).
- `safe-9e475717`: two of its four validators were paid for by `0x399b32b4`, two by `0x0ef01832`. Neither is an owner.

`same-owners-output.txt` reads the wallets of the recount that another Safe with the same owners paid: the owners and
thresholds of both at the block of each payment, and where the payer's own money came from. `same_owners.py` makes it.

The scripts read local files of that session (prices, transfer lists) and are here to show the method.
