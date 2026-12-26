# Goal
Review ONE contract of this registry: find out what is true for it, back every sentence with a check that can be re-run, and never guess. Earlier findings were filed in bulk and many are wrong; a wrong card is worse than no card.

# Contract
- Read `review/AUTHOR.md` and follow it exactly, start to end. It names every file you need. Work in /home/user/workspace/r140, the registry's root, and open nothing outside it.
- Node reads only through the gateway: `export ETH_RPC_URL=http://127.0.0.1:8546/a-c2d54e4d`, and every read names the block: `--block 26438999`. No other node address, no traces, no wide log scans.
- One row only. Start no other agents. Write only inside `review/work/out/0xc2d54e4d795469f8616612cc343af078a892f36f-rotate-signer-before-migrating/`. Do not edit the registry, the dossier or any tool. Do not open any other row's folder.
- When you are not sure of a fact or a judgment: do not guess; say so the way `review/AUTHOR.md` tells you to.
- Stop the moment the acceptance command prints `ACCEPTED`. Final message: at most 6 lines.

# Target
Row KEY = `rotate-signer-before-migrating|0xc2d54e4d795469f8616612cc343af078a892f36f`. Your name: `a-c2d54e4d`. Role: AUTHOR.
Dossier: `review/work/dossier/0xc2d54e4d795469f8616612cc343af078a892f36f-rotate-signer-before-migrating/`. Facts from the reader, read first: `review/work/out/0xc2d54e4d795469f8616612cc343af078a892f36f-rotate-signer-before-migrating/feedback.md`. Your draft: `review/work/out/0xc2d54e4d795469f8616612cc343af078a892f36f-rotate-signer-before-migrating/draft.json`.

# Acceptance
`uv run --quiet --with pyyaml --with eth-abi --with pycryptodome python -m review.submit 'rotate-signer-before-migrating|0xc2d54e4d795469f8616612cc343af078a892f36f' --who a-c2d54e4d` prints `ACCEPTED`. Your last message: that line, your verdict in one sentence, and at most three points the reader must look at.
