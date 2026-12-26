# Facts from the reader (event data and history you cannot read through the gateway)

Not a verdict. Check on the node whatever you cite.

This row is EIP-7702 delegate code at its own address, not an account. The registry files one card per delegate, on an ACCOUNT that delegates to it (patterns.md, PQ-20; the owner, 2026-12-23). So read the code first: does it accept only the running account's own key, and could anyone rely on this address itself (holds nothing, is not itself a delegating account)?
The reader read XATU's code diffs for the whole history to block 26,438,999. Exactly 1 account delegates to this address at that block: 0xd6329f869e4a992a516207c683cece00c0e6a199 (check with a `code` check, `is: delegation`, `target`). It has no card yet; the reader adds a row for it. No other proxy or clone was looked for.
One other deployment has the same code: 0xb6ebf69e3639069122d161625583f24cfe581608, another delegate with a card of its own on the account 0xfb4fd8c87b6782374cf4f3fa04b76f33527ed2ca (contract-fb4fd8c8-7702-own-key-only).
