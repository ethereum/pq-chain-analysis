# Dinari's diamond `0xf60f689e…`: one key mints, and whose USDC it holds

Read on 2 January 2027 by parithosh:01a25a43-beea, at block 26,740,000, for #7449.

- **One key is enough.** The plain account `0x06b09f60…` is the admin of the dShares' roles. On a fork it gave a stranger the minting role, and he minted the whole supply of NVDA and of AAPL again. It also gave itself the role that withdraws, and sent all 4,717.55 USDC to a stranger. Strangers can do neither (`run.txt`).
- **Every bridge route needs three keys.** Peers are set for eleven chains (endpoints 30102, 30106, 30110, 30184, 30243, 30280, 30367, 30370, 30385, 30410, 30417). Each asks for the same number: two verifiers, with quorums of two and one.
- **The USDC is what customers paid for shares.** The 20 accounts that paid USDC in did so in 95 orders. All but one were sent by `0x0111ea20…`, an account with roles in the diamond. Example: `0x13336843…` paid 3,000 USDC in transaction `0xaa15608e…` and received 17 NVDA in `0x1e8ebca1…`, four blocks later. The diamond credits customers in its own token VUSD; none of it existed at the block, so nothing was owed.
- **Nobody can cash in forged shares alone.** The function that pays customers USDC, `0xc3b9e995`, is open to role holders such as `0x0111ea20…` and closed to others (`canCall`). What the shares fetch in outside pools was not read.

Run: `RPC=<archive node> forge test -vv --match-contract Dinari`
