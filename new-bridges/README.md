# Forged payouts and the one-time-signer route on nine recent bridges and locks (#5740)

Foundry fork tests at block 26,724,900, under Prague rules, with every top-level call as its own transaction. `RPC=<archive node> bash run.sh` repeats them; `run.log` is the output. Test keys stand in for the signers in use: the contract's own admin adds or sets them.

| Contract | A forged payout | The fix, run |
|---|---|---|
| Lock bridge `0x8ac0785b…` | Two forged signatures (attester and cosigner), sent by any account, pay out the day's cap: 1% of a coin's supply. A second one the same day is refused | A contract with its own check becomes the admin, removes both signers, and sets two fresh ones for one release |
| Lock bridge `0x97d5621b…` (the same code, paused) | The same, after its admin ends the pause and its launcher creates a coin. It has none today | The same |
| RuneBridge `0x6fbca6ee…` | Two forged guardian signatures, sent by any account, mint up to what holders have moved out to Bitcoin | The same contract becomes the owner, removes all three guardians, and adds two fresh ones for one mint |
| OpDeployBridge `0x5cdd25ef…` | The same | The same |
| LockMintBridge `0x2e8ec51f…` | Refused from an account without the relayer role. A forger who also holds a relayer's key mints what it likes | The new contract becomes the only admin and the only relayer. Forged signatures from the old relayer's account are then refused, and a payout it approved goes through |
| KoreBTCBridge `0x228e764f…` | Refused from an account without the relayer role. A forger who also holds a relayer's key mints what it likes | The new contract becomes the only admin and the only relayer. Forged signatures from the old relayer's account are then refused, and a payout it approved goes through |
| EscrowVault `0xf3bc6fc9…` | Refused from an account without the relayer role. A forger who also holds a relayer's key takes the vault's ETH | The new contract becomes the only admin and the only relayer. Forged signatures from the old relayer's account are then refused, and a payout it approved goes through |
| Token locks `0xc533cb95…` and `0xfb210ac2…` | Refused: only the owner may send it. Sent by the owner, the signature passes and the call still fails, because the lock then asks its token to mint | Not needed |

**What the runs change first**

- The two rune bridges have no graduated coin yet. The runs launch one on each bridge's own launchpad and buy it out, two test guardians confirm it, and a holder moves 1,000,000 coins out.
- Nobody holds the relayer role on the three Kore contracts yet. The runs have the admin give it to an account, whose key the forger then holds. That is what a quantum computer gets once a relayer has sent a transaction. The KoreBTCBridge has no right to mint its token today, and the run grants it; the vault holds nothing, and the run puts 1 ETH there.
- On those three the signers' keys stay as they are: with the new contract as the only relayer, a forged signature has no way in. A relayer that keeps a plain account would have to move that account, and the admin's, to post-quantum authorisation instead; no run shows that.
- The locks have their owner's account as the only signer. The run puts USDT into one and gives the other the right to mint its coin; both calls fail all the same.
- The handover to the new contract is sent as the current admin or owner. It has to happen before that key can be forged.

The new contract's check is a hash commitment to a secret together with the exact calls, which stands in for a post-quantum signature. It never calls the fresh keys' accounts, so swapping their delegated code gains nothing (see `../delegation-swap/`).
