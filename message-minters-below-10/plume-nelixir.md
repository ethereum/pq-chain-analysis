# nELIXIR on Plume, read for the paused-teller card (#6611)

Read from Plume's public node (`https://rpc.plume.org`, chain id 98866) at block 115,656,880. Its timestamp is 1798596023, the same second as Ethereum block 26,740,000.

| Read | Result |
|---|---|
| `totalSupply()` of the nELIXIR vault `0x9fbC367B9Bb966a2A537989817A088AFCaFFDC4c` | 2062822047 (2,062.82 nELIXIR, 6 decimals) |
| `isPaused()` of the teller `0xd65D39c859C6754B3BC14f5c03c4A1aE80FC4c15` on Plume | true |
| `selectorToChains(30101)` of that teller (the route to Ethereum) | true, true, `0xd65D39c859C6754B3BC14f5c03c4A1aE80FC4c15`, 200000, 0 |

So 2,062.82 nELIXIR exist on Plume. The teller that would send them back to Ethereum is paused there too, so while both are paused their holders cannot bridge them back.

Commands: `cast call <address> "<fn>" --block 115656880 --rpc-url https://rpc.plume.org`.
