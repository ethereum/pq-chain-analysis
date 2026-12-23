---
id: blsverifier-c0dd691e-eip2537-preconf
format: 2
title: Ditto x Mezo vault moves user funds on an aggregate BLS signature
status: confirmed
severity: MEDIUM
justification: 'A 4-of-5 aggregate BLS12-381 signature over tasks that move the vault; the fix is a new operator stack.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xc0dd691e7da580cd75e84ce789f5dea341d1ba21"
  name: "BLSVerifier"
  project: ditto-mezo
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc0dd691e7da580cd75e84ce789f5dea341d1ba21#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 926
  whose: users
  basis: escrow
activity:
  txs_90d:
  last: 2026-09-23
impact: funds-loss
action: Redeploy the operator stack with post-quantum signatures, or move the vault's funds out before the keys weaken.
evidence_level: source
checks:
- id: bls-check
  source: "0xc0dd691e7da580cd75e84ce789f5dea341d1ba21"
  file: src/BLSVerifier.sol
  line: 120
  has: sigOk = BLS.pairingCheck(aggPk, hm, aggSigG2);
  says: the task check ends in a BLS12-381 pairing over the aggregate of the signer keys
  for: [what, evidence-1, justification]
- id: threshold
  source: "0xc0dd691e7da580cd75e84ce789f5dea341d1ba21"
  file: src/BLSVerifier.sol
  line: 103
  has: want = whitelist.threshold();
  says: enough signers means at least the whitelist's threshold
  for: [what, notes]
- id: consumer-gate
  source: "0xc0dd691e7da580cd75e84ce789f5dea341d1ba21"
  file: src/BLSVerifier.sol
  line: 38
  has: if (msg.sender != consumer) revert NotConsumer(msg.sender);
  says: only the single consumer contract can consume a verified task
  for: [what, notes]
- id: whitelist-set
  call: "0xc0dd691e7da580cd75e84ce789f5dea341d1ba21"
  fn: whitelist()(address)
  is: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  says: the keys come from the operator whitelist at 0xe03d2dfb
  for: [what, notes]
- id: ops-count
  call: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  fn: operatorCount()(uint256)
  is: 5
  says: the operator set has 5 members
  for: [notes, justification]
- id: ops-threshold
  call: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  fn: threshold()(uint256)
  is: 4
  says: 4 of the 5 keys are enough for a task
  for: [notes, justification]
- id: task-exec
  tx: "0x36a5f2bb6a86642d6002d26af770fd5265a2db1a60551503156c8b10f6c5e5ab"
  to: "0x7817548be174c22decde831ea9d514927fd0d286"
  ok: true
  says: the consumer executed a signed task, which moved 925.83 USDC out of the vault buffer
  for: [evidence-2, notes]
- id: buffer-balance
  call: "0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d"
  fn: balanceOf(address)(uint256)
  args: ["0x944c7f5e08686117a5bf66be56b2b4bae869642c"]
  is: 6537536
  says: the vault buffer holds 6,537,536 raw units (6 decimals) of Spark Savings USDC, about 6.54 tokens
  for: [notes, evidence-3]
- id: consumer-upgrade
  call: "0x51ba77cc93977b17672bec1ec381dd65620210c4"
  fn: owner()(address)
  is: "0xe7f61a4646307a36e0d0cfa9097dc476a73522be"
  says: the consumer's proxy admin is owned by a single EOA, which can replace the executor
  for: [justification, action]
- id: team
  source: "0xc0dd691e7da580cd75e84ce789f5dea341d1ba21"
  file: src/Types.sol
  line: 4
  has: Shared frozen types for the Ditto x Mezo async MUSD vault
  says: the source names the Ditto x Mezo async MUSD vault
  for: [project]
sources:
- who: "skylenet:T-01a27d0b-3716-73e5-a3da-fda4420b6c14"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds"
  claims: "dfc3d7c4aa92bb31b21469d949a0e23f3c8a61cef56d6962e859b7350129690d"
related: []
---

## What happens

The Ditto x Mezo vault's tasks need an aggregate BLS12-381 signature: signers picked by bitmap from a 5-operator whitelist, at least 4. The consumer executes a verified task; tasks allocate, bridge and fund withdrawals from the vault. Whoever recovers 4 of the 5 keys signs any task.

## Evidence

- [verifyAndConsume](https://etherscan.io/address/0xc0dd691e7da580cd75e84ce789f5dea341d1ba21#code) ends in a BLS12-381 pairing over the aggregate of the whitelist keys named by the signer bitmap.
- The [consumer](https://etherscan.io/address/0x7817548be174c22decde831ea9d514927fd0d286) executed a verified task that [moved 925.83 USDC](https://etherscan.io/tx/0x36a5f2bb6a86642d6002d26af770fd5265a2db1a60551503156c8b10f6c5e5ab) out of the vault buffer.
- The [vault buffer](https://etherscan.io/address/0x944c7f5e08686117a5bf66be56b2b4bae869642c) holds about 6.54 Spark Savings USDC, a savings token over USDC, and the vault's batches float a working balance through it.

## Reviewer notes

### Mechanism

`verifyAndConsume` (line 37) is callable only by the immutable `consumer` (0x7817…, the vault's task executor behind an upgradeable proxy). `_check` (line 97) counts the bitmap's set bits against `whitelist.threshold()` (4 of 5), requires every set bit to be an active operator, aggregates their BLS12-381 G1 keys with the G1ADD precompile, hashes the task to G2 with the EIP-2537 hash-to-curve precompile and checks the aggregate signature with the pairing precompile 0x0f. Consumed nonces are replay-guarded until expiry. Task types in `src/Types.sol`: ALLOCATE, DEALLOCATE, BRIDGE_BACK, CLEAR_BATCH, POST_NAV and the swap legs — the vault's whole funding and settlement path. The whitelist's BLS library (src/libraries/BLS.sol) calls 0x0b, 0x0d, 0x0f and 0x11.

### Checks

- All state read at block 26,438,999 through the archive proxy. operatorCount 5, threshold 4, activeBitmap 0x1f (all five active), dittoGuardian 0xe7f6…22be, mezoGuardian 0x4371…6167.
- value: the forged-task release pool taken as what a verified task moved in its one executed run, 925.83 USDC (the tx check). The vault buffer itself holds 6.54 Spark Savings USDC at the block (a savings token over USDC, at or above the peg); the buffer also reaches the yield venues the ALLOCATE tasks fund.
- The consumer proxy 0x7817…d286 runs an unverified executor; its ProxyAdmin 0x51ba…cc (owner 0xe7f6…22be, the same EOA as the vault's dittoGuardian and the deployer) can upgrade it. The whitelist and this verifier are not proxies and have no upgrade function.
- A second live whitelist copy at 0x2d43a6d5 (same code, guardians 0x0a2c…f3f5 and 0x0308…584c, also 5 operators at threshold 4) was proposed a key rotation in July 2026; no consumer of it was identified.
- Team: `src/Types.sol` line 4 reads "Shared frozen types for the Ditto x Mezo async MUSD vault"; the Mezo and Ditto names appear throughout the task-type constants.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999; filed as a candidate, MEDIUM (exposure rubric: the fix is a new deployment of the operator stack).
- 2026-12-16: confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)): every check re-run at block 26438999; pattern (PQ-6) and MEDIUM rating re-judged against the classical-exposure rubric (a new deployment the vault's users move to; the consumer's proxy admin also gives an upgrade path). The verifier and the whitelist are two contracts of one story; the funds impact is carried here.
