[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
SHROUD holders with real-code accounts lose permit, keep direct approve

Contract: Shroud 0x02e64478b32bc2a075d598e8981dbd89f76bb6e9 · project shroud
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x02e64478b32bc2a075d598e8981dbd89f76bb6e9#code)

Why this severity: Nothing is locked: a holder whose account takes real code loses the signed approval and keeps the direct one.

What happens: The SHROUD token lets a holder approve a spender by permit signature instead of a transaction. Permit recovers the signer and reverts unless it is the holder named in the call. A holder whose account takes real code loses permit and keeps the direct approve; an EIP-7702 delegation still permits.

What the team can do: Tell holders that once an account takes real code, permit stops for it; the holder can still approve directly from that account.

Evidence:
- [The token's code](https://etherscan.io/address/0x02e64478b32bc2a075d598e8981dbd89f76bb6e9#code) recovers the signer in permit and reverts with an invalid-signer error when it differs from the holder named in the call.
- [What the change does](https://github.com/skylenet/pq-chain-analysis/blob/050d5f5c2854d40da2f3f51a61ff33d8404732f2/studies/eip-8151-impact/README.md): the signature-recovery precompile stops answering an account holding real code; a 7702 delegation still gets an answer.
