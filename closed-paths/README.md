# Is anyone waiting behind a closed path? (#5908)

The census rates a path that is closed today LOW only when nobody waits behind the guard. These reads compare deposits
with payouts for the contracts where that wasn't clear. State on Ethereum is read at block 26,700,000; event lists are
Etherscan's.

| Contract | What the reads show |
|---|---|
| `0x06291eee038e94e8dec2b3bfb6e030c0b5615506` | The PulseChain pool `0xe7ee706a6708b691a232452c9cb267d186942f09` logged 7,041 requests to be paid on Ethereum. `isSwapIdUsed` is false for 103 of them, from 31 accounts, for 100,395.449897 USDC (`pulse-unpaid.tsv`). Whether they were paid or refunded elsewhere was not read |
| `0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0` | 75 `AssetLocked` events from 13 accounts and 11 `AssetReleased` events. The last eight releases, at blocks 26,647,464 to 26,647,992, all went to `0x2b46757ffb7bdd5e31a8b12953d9a748f377736c`. What the depositors hold on the other chain was not read |
| `0x16dcdb978e0c466d617af028be814be6528be4dc` | 98 `Deposit` events from 98 accounts, 14,415 LWC in all, and no `Withdraw` event. The refund contract `0xcea2bdc80decfcc5b942f31963f097b0ab077ec0` never received a token. Whether any depositor is owed one was not read |
| `0x203e8785b4d4312c4152d0c42ba3fa8bd79086da` | The bridge `0x609c690e8f7d68a59885c9132e812eebdaaf0c9e` stopped swaps on 2026-07-19. The messenger recorded 262 messages from block 25,500,000 to the last at 25,568,554, and the bridge has processed all 262. Earlier messages, and transfers sent on another chain but never recorded here, were not read |
| `0x15da62caae17bc3b526483897a14196c43377c72` | Last used on 2022-07-11, closed on 2022-07-12. Who still holds game tokens on the other chain was not read |
| `0x151c89a5584a91d1b8369596dd4d671e2d53f833` | Three deposits and three withdrawals of the same amounts: 550.164712 USDC, 0.244820826366440280 ETH and 50.644567219152854511 LINK. A fourth withdrawal was for zero. It holds none of them. Its other side is the WPD chain (`wpd-mainnet-1`): the deposits name `wpd1…` receivers. Whether anyone there waits to withdraw could not be read: on 2026-12-28 at 01:58 UTC its public API and RPC (`api.peaceism.io`, `rpc.peaceism.io`) answered 502, and cosmos.directory listed its last block, 861,395, as about 35 hours old |
| `0x84254da34abe4678017a5bf78506b48490ce4547` | 110 `TransferToUnwrapEvent` orders. By `unwrapSent`, 68 were stored and all 68 are marked sent; the other 42 were not stored, which the code does for a burnable token that it mints at once to the receiver or, above a limit, to the time lock `0x858d1dbd14a023a905535823a77925082507d38b`. None waits here |
| `0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4` | The same read: 22 orders, 10 stored and all sent, 12 not stored. None waits here |

`pulse.py` reads the PulseChain requests and checks each id on Ethereum. Run: `ETH_RPC_URL=<archive node> python3 closed-paths/pulse.py`, with `cast` on the path.
