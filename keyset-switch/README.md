# Ending the BLS committee path on five Orbit rollups

Does one call by the rollup owner stop a forged data-availability vote, and what still works afterwards? Runs on a
mainnet fork (anvil) at block 26,700,000, each inbox running its real code, each call sent as the real account.

| Rollup | SequencerInbox | Batch poster | Caller of the setting (the rollup's owner) | Valid keysets at the block |
|---|---|---|---|---|
| GEN | `0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4` | `0xa341190e685b5cf170317443774c8f3c94ed45ba` | `0xa08998dec8a01fc8ea41463b921d54496ef8212b` | `c2c008db…` |
| Plume | `0x85ec1b9138a8b9659a51e2b51bb0861901040b59` | `0x74a0d46ba4f69cab77a459f8b12dc531c7dabf3c` | `0xd688dabdbb14d673898689135a23a174560c8c04` | `c2c008db…` |
| Reya | `0x6ca2a628fb690bd431f4aa608655ce37c66aff9d` | `0x312f51c032ea949b824381acb7b3f2c712593802` | `0x07390626b8bc2c04b1d93c7d246a0629198d7868` | `c2c008db…` and, from March 2024, `327553d6…` |
| LaserNet | `0x661b39a5eb200dfcbb436d98453bdbf88da02aa1` | `0xc7ef93fe91d4658bb422b11c5f8ae17ae3b86d36` | `0x0f8cf337d5a0a45e61559f6ab1999ff8aa0eacd5` | `c2c008db…` |
| SX Network | `0xd80a805c86c14c879420ec6acb366d04d318fc0c` | `0x2ea9bb3d1022b8e63366ae3ea48ada4e2cd2ac46` | `0x44ec40d86b4643bd5110ed07be188f8473ad2d3a` | `a7521277…` |

The result is the same on all five:

- **Before:** the inbox accepts a vote for invented data from the batch poster, and refuses it from another account.
- **The setting:** `invalidateKeysetHash`, sent by the rollup's owner, passes; another account is refused.
- **After:** the inbox refuses a vote under any registered keyset (`NoSuchKeyset`), still accepts a batch that carries
  its data as calldata, and the rollup's Outbox still pays a withdrawal under a confirmed root. On Reya, both valid
  keysets were invalidated.

What the runs do not show: the withdrawal's confirmed root was written into the Outbox for the test, so it shows the
payout step, not a confirmation. Whether each operator's node software posts calldata without a setting of its own was not
tested; the operator has to make it do so. A vote accepted before the setting stays in the chain's history.

`ks0.py` reads the five inboxes into `ks.json`; `ks_all.json` lists the other keysets their `SetValidKeyset` events name.
`ks1.py` is the run, `run.log` its output. Fork port in `FP`.
