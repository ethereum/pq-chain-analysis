# Which contracts rely on 104 Hyperlane modules (block 26,700,000)

The record behind the contract counts on the Hyperlane cards of #6071. `routes.tsv` has one line for each contract and
module: 2,497 lines for 95 of the 104 modules and 570 contracts. No contract was found for the other nine modules.

| Column | What it says |
|---|---|
| `token route` | `yes` when users' tokens cross through it by design (collateral, burn and mint, or a vault), also when it is empty |
| `chains it is stuck for` | Origin chains (Hyperlane domains) from which the contract gets no message once every validator of the module is gone |
| `chains with another way` | Origin chains for which other validators can still pass a message |
| `releases_usd`, `unpriced` | What one message can pay out: priced tokens in dollars, and tokens without a price. `not read` marks a contract not read for tokens |
| `who can switch`, `account` | How the contract can get another module and by whom: its own setting, an upgrade, another call, or Hyperlane's Safe where the message passes through that Safe's default routing. `nobody` when every way was read and none exists |

## How the contracts were found

1. **Used contracts:** every address that had used one of Ethereum's 33 Hyperlane Mailboxes up to the block, 699 in all.
2. **Contracts no message had reached:** every contract with a Mailbox's address in its deployed code or in a storage
   slot (2,609, blocks 15,500,000 to 26,700,000, all 33 Mailboxes), and every EIP-1967 proxy of such a contract (675,
   the two main Mailboxes). 318 that weren't in the first list name a module or serve a chain.

Each contract's module was read with `interchainSecurityModule()`, or the Mailbox's default when it names none, and
followed through routing and aggregation modules for each chain in `domains()`, for a small and a large amount. The
second search added 186 contracts that reach one of the 104 modules; 18 of them hold or pay out tokens.

## Who can switch: corrected on 2026-12-28

An earlier version of `routes.tsv` said `nobody` for every contract without tokens. That was a default, not a reading.
All 570 contracts have been read since, whatever they hold: 1,122 of those lines have an account that can switch.
`nobody` now stands on 14 lines:

- **Eleven coins of one launchpad** on `0xb6f86563` (below).
- **The Pangea bridge's adapter `0x0dc0deb0`** on `0x1227e98d`, for messages from Solana (`HyperlaneAdapterV4`, verified).
  Its owner `0xb791cb08` can replace a second set of validators, but `replaceIsm` keeps the project's own one-validator
  module in every choice (lines 129-157 and 204-217), and that module is `0x1227e98d`. The bridge's `setTransport` refuses
  to replace an adapter (`PangeaBridgeV4.sol`, line 118).
- **The vault `0xf993dba1`** on `0x0f23d32c` (unverified code, read from its bytecode). Function `0x3bf23140` is the only
  one that writes its module, and it wants signatures of the module's present validators; its governance can't do it.
- `0xe0e96a39` on `0xee3a7cbf` only records an event for a message it gets. It is no token route.

15 lines were removed: the coins of Pangea's older bridge name an adapter (`0xc66d2474`) that sends messages from Solana
to `0x1227e98d`, but the coins list only Base, BNB Chain, Robinhood Chain and Elysium (99901) as chains. No remote coin
is set for any chain on any of them at the block, so they take no message at all yet.

## Coins that can't switch their own module

Eleven coins of one launchpad (deployer `0x72b3288863ba7d39b329667baa4878a19d4db9f7`, `CoinDeployer`) take their module
from their deployer, which can set it once and has. Three older ones (deployer `0xee3b825351e4c1ae629bccdce5253c91768a99f3`)
can still get another. A bridge transfer burns a coin on one chain and mints it on the other. No bridge transfer from or
to Ethereum is on record for any of them at the block.

`0x1e54ac569440fa442bfa569710b3e6d584055dad` holds its module as an immutable.

## What this doesn't cover

- EIP-1167 clones and beacon proxies that never got a message.
- Contracts of the second search without `domains()` were tried for Base, Arbitrum One, OP Mainnet, BNB Chain and Solana only.
- The labels in `who can switch` come from calls at the block for a contract's own setting. About 40 contracts with another
  way were read by hand.
- The 186 contracts of the second search were read for ETH, for the token they name, for vault shares and for the right to
  mint an xERC20. About 25 of them have unverified code or do something else than hold a token (`HyperlaneTribunal`,
  `HyperlaneArbiter`, `SolverNetInbox`, `SolverNetOutbox`, `PulseFactory`): money they move in another contract isn't
  counted. `BridgeAdapter` `0x18585670` was read further: it releases tokens from a vault that is empty at the block, and
  its governance can switch the module.

## Who can switch the coins' path

For messages from Base, Robinhood Chain and the other chains of Hyperlane's default routing, the coins' path passes
through routing contracts (`0x5777ee08`, `0x95606143`) that Hyperlane's Safe `0x562dfaac` owns, so that Safe can name
another module. For Elysium the coins' own module, which has no owner, asks `0xb6f86563` directly, so nobody can.

`module-06275026.tsv`: the 24 contracts that reach the module `0x062750269c37cf8d71128723a14f79281b4ea12f` at block 26,700,000, directly or through routing and aggregation modules. It names who can switch each one and what a false message makes it release. "counted with" joins accounts that share a signer.
