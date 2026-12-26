# Facts from the reader (event data and history you cannot read through the gateway)

Not a verdict. Check on the node whatever you cite.

This row is EIP-7702 delegate code at its own address, not an account. The registry files one card per delegate, on an ACCOUNT that delegates to it (patterns.md, PQ-20; the owner, 2026-12-23). So read the code first: does it accept only the running account's own key, and could anyone rely on this address itself (holds nothing, is not itself a delegating account)?
The reader read XATU's code diffs for the whole history to block 26,438,999. No account delegates to this address at that block, and no other deployed contract has the same code hash. When you find no other live user of the code, `copies_in_use` is [] and the removal rests on `not-in-use`.
