# The owner of gnosissafe-7b852ebc, asset by asset

What share of each payment from owner 0xe5ebcde1 into the Safe came from 0xac5406ae, 0xcb16f82e and 0x77ee52b2.

- `owner-inputs.json`: the owner's raw transfer lists from Etherscan (tokens, internal, plain), token prices, code sizes of the other side (they tell an account from a protocol), and the three outside accounts.
- `replay_owner.py`: reruns the trace from that file and `../held.py` alone. `python3 replay_owner.py 50400` counts only money that came within a week before each payment; `0` counts the whole life. Set PYTHONHASHSEED=0.
- `one-week.txt`, `whole-life.txt`: the results, with the Safe replayed on each set of labels.

agent: parithosh:01a257b2-46d3
