# Seven bridge escrows: a forged withdrawal, and the same one after the application's own switch

What does a forged withdrawal take from an application's own bridge, and does the application's own team have a fix? Runs
on a mainnet fork (anvil) at block 26,700,000, every contract running its real code and every call sent as the real
account. Output: `own_switch.log`.

| Escrow | Forged withdrawal pays | The team's own switch | The same withdrawal afterwards | The team's new code moves |
|---|---|---|---|---|
| Lido, Base `0x9de443ad` | all 24,126.70 wstETH | Lido's Agent `0x3e40d73e` upgrades the bridge | pays nothing | all |
| Lido, OP Mainnet `0x76943c0d` | all 14,165.29 wstETH | the same Agent | pays nothing | all |
| Sky, Base `0x7f311a4d` | all 10,829,628.90 sUSDS and 4,125,231.08 USDS | Sky's governance `0xbe8e3e36` sets the bridge's allowance to 0 and approves a new contract | pays nothing | all |
| Sky, OP Mainnet `0x46719477` | all 13,328,673.76 DAI, 3,947,361.59 sUSDS and 554.36 USDS | the same | pays nothing | all |
| The Graph, Arbitrum One `0x36aff700` | all 2,294,843,673.59 GRT, and up to 997,682,205.49 GRT more, newly minted | The Graph's Safe `0x48301fe5` revokes the gateway and approves a new contract | refused | all |
| Lido, Arbitrum One `0x0f25c1dc` | all 48,773.95 wstETH | Lido's Agent | refused | all |
| Sky, Arbitrum One `0xa10c7ce4` | all 426,995,432.17 sUSDS, 550,601.95 USDS and 10,954,015.50 DAI | Sky's governance | refused | all |

Another account is refused each switch.

**How the forged withdrawal is made.** The rollup's own proof isn't forged here; the cards on each rollup's verifier show
that step. On Base and OP Mainnet the run makes the portal deliver a message from the application's bridge on the rollup, as
it would once a false state had settled: the portal's `l2Sender` (slot 50) is set to the rollup's messenger, and the
portal calls `relayMessage`. On Arbitrum One the run has the rollup write a false withdrawals root to the outbox
(`updateSendRoot`), and any account then executes the withdrawal against it with a Merkle proof.

**What stands in for the new code.** Lido's upgrade goes to a contract that moves the bridge's wstETH only when the Agent
calls, a stand-in for a bridge that checks a post-quantum approval. Sky and The Graph approve a plain account as the new
spender, for the same purpose.

The helpers `fk.py` and `pqr.py` are in `portal-payout/`; the fork's port goes in `FP`. `sim.py` builds the same withdrawals as read-only calls for the cards' checks.
