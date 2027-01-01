# Which escrows trust one deciding contract

Some bridges keep their money in several contracts that all believe one messenger or core. Whoever speaks for that one contract empties all of them (#209).

`called-by-messenger.tsv`: every contract that 99 messengers, bridges and rollup contracts of Ethereum's chains called with calldata at least twice, from block 12,400,000 to 26,740,000, with what each holds at block 26,740,000.

- **How the messengers were found:** by the functions that hand over a finished withdrawal (`finalizeBridgeETH`, `finalizeBridgeERC20`, `finalizeInboundTransfer`, `exitTokens`, `completeBridging`, `onMessageInvocation` and about 20 more) in Xatu's call traces.
- **Prices:** ETH and the 400 largest tokens, partly by prices the review tool does not use. The amounts are leads, not card values. Amounts in rows marked as a token are tokens left in a token's own contract; no bridge pays them out.
- **Not covered:** contracts that read from a core instead of being called by it (Starknet, ZKsync), and money kept beside the called contract.
- **Not a result:** a called contract with money is a lead. Whether the messenger can take the money has to be read or run for each.
