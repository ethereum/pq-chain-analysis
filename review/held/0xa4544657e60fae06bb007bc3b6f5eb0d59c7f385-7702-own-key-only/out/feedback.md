# Facts from the reader (event data and history you cannot read through the gateway)

Not a verdict. Check on the node whatever you cite.

This address is an account that delegates to unverified logic. XATU's code diffs to block 26,438,999: it is the only account on that delegate, and no card covers the delegate. The registry files one card per delegate, on an account that uses it (PQ-20). `funds-locked` applies when the account holds value; when it holds nothing, `liveness`. A signature test can run as an `eth_call` with an `override` that puts the delegation (0xef0100 + delegate) at a stand-in account whose throwaway key you generate (`cast wallet new`, never printed in the draft): the account's own signature passes, another key's fails. findings/hinkalwallet-6d3efec7-7702-own-key-only.md shows such checks. The implementation decompiled is at decompiled.sol if present; otherwise read the bytecode with `cast disassemble`.
