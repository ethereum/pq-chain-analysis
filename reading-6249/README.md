# Reading of #6249

Checks to paste into the entries of #6249, and the two scripts that made them. Every read is at block 26,731,353, and every check passes `tools/verify.py`.

| File | What it shows |
|---|---|
| `contract-7c6ac393-refund.yaml`, `contract-c3cab050-refund.yaml` | A refund that the depositor claims pays out only with two notaries' signatures too |
| `dualityv4zk-b7f6c893.yaml` | With a verifier that accepts any proof, a stranger withdraws every outstanding note; what the pool holds, and whose it is |

`refund.py` writes a deposit into the escrow by override, lets a depositor contract approve the claim, and signs as two test notaries. `duality.py` reads the verified source from `/tmp/s49/duality`, and builds the withdrawal from the pool's own hash function and current root.
