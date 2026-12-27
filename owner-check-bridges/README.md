# The one-time-signer route on two bridges that check `owner()` themselves (#5477)

Both contracts accept a payout only with an ECDSA signature that recovers to `owner()`, and both use a plain `Ownable` `transferOwnership`, gated by `msg.sender == owner()`. A contract can't sign, but it can hold ownership. So the route of "The one-time-signer route" (AGENTS.md) runs here as well:

1. The owner hands ownership to `C`, a contract with its own (stand-in) post-quantum check.
2. For each payout, in one EIP-7702 transaction, `C` passes ownership to a fresh key `K`. `K`'s delegated code makes the signed payout and hands ownership back to `C`.
3. While `C` owns the contract, no ECDSA signature matches `owner()`. After the transaction `K` is not the owner, so its exposed key is useless.

Runs are on a local mainnet fork (anvil, Prague rules) at block 26,600,000, the cards' block. `run.sh` needs `ETH_RPC_URL` set to an archive node and makes a fresh `K` each run.

| Card | Contract | Result |
|---|---|---|
| `bridge-10248cd8-owner-key` | `0x10248cd8…` (renBTC bridge) | `release` pays 1,000 renBTC to the recipient. The owner is `C` again afterwards. |
| `bridgemanager-919db973-owner-key` | `0x919db973…` (NFT bridge manager) | `pullFromBridge` moves Arties 1892, 1893 and Crash 1301 to a stand-in new contract. The owner is `C` again afterwards. |

Controls, refused in each run:
- a payout without the stand-in proof;
- `K`'s signature while `C` is owner;
- a replay of `K`'s signature after the transaction;
- for the manager, `K` signing a mint or calling `transferOwnership` afterwards.

**What the runs don't show:** the owner's handover to `C` is sent as the owner's own account.

Readers: census readers StampD and StampE (Claude), 2026-12-27.
