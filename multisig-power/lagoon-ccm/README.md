# The fund "CCM Hedged ETH": what two owner keys of `0x93f96d07` reach

Block 26,740,000 (30 December 2026, 02:00 UTC). By parithosh:01a25a43-beea, 2027-01-02.

The Lagoon vault `0xccae58287955fb468f8a7c8b345a976cf6e12e6e` is a fund in ETH. It names the Safe `0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7` as the keeper of its money. That Safe has one owner, the Safe `0x93f96d0775e3d915228bab5e91f5ef09262847aa`, which needs two of its three keys.

**Where the money is.** Deposits of 5,404.5 WETH reached the keeper Safe and 299 WETH went back. It unwrapped the WETH and sent the ETH to the Lighter exchange, `0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7`, where it has account 769651. The Safe itself holds almost nothing. The vault's last report, of 13 December 2026, is 4,967 ETH: $7.6M at the block's ETH price ($1,539.49).

**What was run** (`LagoonLighter.t.sol`, output in `run.txt`). With two test keys in the owners' places:

- Lighter's contract queues a trading key of the attacker's for that account;
- it queues a withdrawal from the account to the keeper Safe;
- ETH put into the keeper Safe, as if it had come back, goes to a stranger.

The real owners, one key and a stranger are refused.

**What wasn't run.** Lighter handles queued requests off the chain, so the fork doesn't show the trading key at work or the money coming back. `lighter-account.json` is what Lighter's public API said on 2 January 2027 at 09:57 UTC: 5,583 ETH of margin against a short position of 4,963 ETH and a loss on it, about $7.7M net.

**Who paid in.** Every deposit request came from `0x1578ed83…` (4.5 ETH) or from the 1-of-1 Safe `0x3e4c3c77…` that this key owns (5,400 ETH). The key is a former owner of `0x93f96d07` and gave two of its three owners their first ETH. How the money reached it wasn't traced to the end.

**The other way in.** The keeper Safe has a roles module. One key may unwrap WETH, move ETH to the Safe's own Lighter account and settle the vault; another Safe may settle the vault. Both limits name the keeper Safe as the receiver, so neither takes money out.
