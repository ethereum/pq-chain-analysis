# Cards filed on an implementation that only proxies use (#6053)

The scripts behind the list on #6053 of 2026-12-29, kept as used: paths are those of the machine they ran on, and the node is a local gateway. State at block 26,732,540.

- `im1.py`, `im2.py`: all cards, and those that `review/data/runs.tsv.gz` says a proxy points to.
- `im3.py`: for the 42,124 addresses no card calls a proxy, the code's size, whether it holds the UUPS or Initializable words, and its first storage slots.
- `im6.py`: the 1,322 of them worth looking up: upgrade or set-up code, or empty first slots.
- `ptr1.txt`, `ptr2.txt`: implementation and proxy, from Xatu's storage history (`canonical_execution_storage_diffs`, implementation slots) and from the clones' code. `ptr1.txt` names an implementation by its first eight hex digits.
- `im4.py`, `im7.py`, `im8.py`: what each proxy runs now, its card or row, and the tables. The counts of own use come from the same storage history, by address.
