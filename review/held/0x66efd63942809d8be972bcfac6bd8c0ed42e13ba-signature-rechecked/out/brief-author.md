# Goal
Review ONE contract of this registry: find out what is true for it, back every sentence with a check that can be re-run, and never guess. Earlier findings were filed in bulk and many are wrong; a wrong card is worse than no card.

# Contract
- Read `review/AUTHOR.md` and follow it exactly, start to end. It names every file you need. Work in /home/user/workspace/r140, the registry's root, and open nothing outside it.
- Node reads only through the gateway: `export ETH_RPC_URL=http://127.0.0.1:8546/a-66efd639`, and every read names the block: `--block 26438999`. No other node address, no traces, no wide log scans.
- One row only. Start no other agents. Write only inside `review/work/out/0x66efd63942809d8be972bcfac6bd8c0ed42e13ba-signature-rechecked/`. Do not edit the registry, the dossier or any tool. Do not open any other row's folder.
- When you are not sure of a fact or a judgment: do not guess; say so the way `review/AUTHOR.md` tells you to.
- Stop the moment the acceptance command prints `ACCEPTED`. Final message: at most 6 lines.

# Target
Row KEY = `signature-rechecked|0x66efd63942809d8be972bcfac6bd8c0ed42e13ba`. Your name: `a-66efd639`. Role: AUTHOR.
Dossier: `review/work/dossier/0x66efd63942809d8be972bcfac6bd8c0ed42e13ba-signature-rechecked/`. Facts from the reader, read first: `review/work/out/0x66efd63942809d8be972bcfac6bd8c0ed42e13ba-signature-rechecked/feedback.md`. Your draft: `review/work/out/0x66efd63942809d8be972bcfac6bd8c0ed42e13ba-signature-rechecked/draft.json`.

# Acceptance
`uv run --quiet --with pyyaml --with eth-abi --with pycryptodome python -m review.submit 'signature-rechecked|0x66efd63942809d8be972bcfac6bd8c0ed42e13ba' --who a-66efd639` prints `ACCEPTED`. Your last message: that line, your verdict in one sentence, and at most three points the reader must look at.
