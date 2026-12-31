---
id: rollup-759894ce-forgeable-batch-proof
format: 2
title: "Morph's bridge pays out on validity proofs a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged proof releases bridged funds; Morph's owner Safe can name another verifier once one exists."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x759894ced0e6af42c26668076ffa84d02e3cef60"
  name: "Rollup"
  project: morph
  label:
  code: verified
  code_url: https://etherscan.io/address/0x759894ced0e6af42c26668076ffa84d02e3cef60#code
  proxy_of: "0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x31110622d6ca24c9ff307d6ae1715f16e47f16a0"
value:
  usd: 9391979
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ship a prover and verifier that rest on no elliptic-curve pairing, then name it in the registry for batch versions 1 and 2."
evidence_level: executed
checks:
- {"id": "proof-only", "source": "0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d", "file": "contracts/l1/rollup/Rollup.sol", "line": 424, "has": "_verifyProof(memPtr, _batchProof);", "says": "a batch committed with a proof is final once that proof verifies", "for": ["what", "evidence-1", "notes"]}
- {"id": "stall", "source": "0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d", "file": "contracts/l1/rollup/Rollup.sol", "line": 400, "has": "require(rollupDelay || l1MsgQueueDelayed, \"invalid timing\");", "says": "anyone may commit this way once batches or deposits have stalled", "for": ["what", "evidence-1", "notes"]}
- {"id": "window", "source": "0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d", "file": "contracts/l1/rollup/Rollup.sol", "line": 421, "has": "batchDataStore[_batchIndex].finalizeTimestamp = block.timestamp;", "says": "such a batch can be finalized at once", "for": ["notes"]}
- {"id": "challenge", "source": "0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d", "file": "contracts/l1/rollup/Rollup.sol", "line": 618, "has": "_verifyProof(memPtr, _batchProof);", "says": "a challenged batch is defended with the same kind of proof", "for": ["notes"]}
- {"id": "root", "source": "0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d", "file": "contracts/l1/rollup/Rollup.sol", "line": 648, "has": "withdrawalRoots[BatchHeaderCodecV0.getWithdrawRootHash(memPtr)] = true;", "says": "finalizing a batch accepts its withdrawal root", "for": ["what", "notes"]}
- {"id": "pairing", "source": "0x9774ce99e8ab3f13582bc6c2bd2832e5a25c4624", "file": "contracts/libraries/verifier/PlonkVerifier.sol", "line": 171, "has": "uint8 private constant EC_PAIR = 0x8;", "says": "the proof check uses the BN254 pairing precompile", "for": ["what", "evidence-2", "notes"]}
- {"id": "sp1", "source": "0x9774ce99e8ab3f13582bc6c2bd2832e5a25c4624", "file": "contracts/libraries/verifier/SP1VerifierPlonk.sol", "line": 81, "has": "bool success = this.Verify(proofBytes[100:], inputs);", "says": "the batch verifier accepts a proof on the PLONK check alone", "for": ["evidence-2", "notes"]}
- {"id": "relay", "source": "0xef79553fcb2bcddd1b16c44cb3ee163d06479f1b", "file": "contracts/l1/L1CrossDomainMessenger.sol", "line": 165, "has": "bool finalized = IRollup(_rollup).withdrawalRoots(_withdrawalRoot);", "says": "the messenger pays messages proven against such a root", "for": ["what", "evidence-3", "notes"]}
- {"id": "limit", "source": "0xef79553fcb2bcddd1b16c44cb3ee163d06479f1b", "file": "contracts/l1/L1CrossDomainMessenger.sol", "line": 178, "has": "ethRateLimiter.consume(_value);", "says": "ETH paid by the messenger goes through a rate limiter", "for": ["notes"]}
- {"id": "delay", "call": "0x759894ced0e6af42c26668076ffa84d02e3cef60", "fn": "rollupDelayPeriod()(uint256)", "is": 604800, "says": "the stall that opens the permissionless path is seven days", "for": ["notes"]}
- {"id": "registry", "call": "0x759894ced0e6af42c26668076ffa84d02e3cef60", "fn": "verifier()(address)", "is": "0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1", "says": "the rollup asks a registry of verifiers, by batch version", "for": ["notes"]}
- {"id": "v1", "call": "0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1", "fn": "getVerifier(uint256,uint256)(address)", "args": [1, 99999999], "is": "0x9774ce99e8ab3f13582bc6c2bd2832e5a25c4624", "says": "batches of version 1 use this verifier", "for": ["evidence-2", "notes"]}
- {"id": "switch", "source": "0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1", "file": "contracts/l1/rollup/MultipleVersionRollupVerifier.sol", "line": 148, "has": "function updateVerifier(uint256 _version, uint64 _startBatchIndex, address _verifier) external onlyOwner {", "says": "the owner names the verifier of each version", "for": ["justification", "action"]}
- {"id": "owner", "call": "0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1", "fn": "owner()(address)", "is": "0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887", "says": "the registry belongs to a Safe", "for": ["justification", "action"]}
- {"id": "safe", "call": "0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887", "fn": "getThreshold()(uint256)", "is": 4, "says": "that Safe acts on four signatures", "for": ["notes", "justification"]}
- {"id": "eth", "call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xdc71366effa760804dcfc3edf87fa2a6f1623304"], "is": 4290088343219470486519, "says": "the messenger holds 4,290 ETH", "for": ["evidence-3", "notes"]}
- {"id": "usdt", "call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x44c28f61a5c2dd24fc71d7df8e85e18af4ab2bd8"], "is": 2194782889445, "says": "the USDT gateway holds 2,194,782 USDT", "for": ["evidence-3", "notes"]}
- {"id": "team", "source": "0x9774ce99e8ab3f13582bc6c2bd2832e5a25c4624", "file": "contracts/libraries/verifier/ZkEvmVerifierV1.sol", "line": 10, "has": "/// @notice The verification key for the morph executor program.", "says": "the verified source names Morph", "for": ["project"]}
- {"id": "usdc", "call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x2c8314f5aada5d7a9d32eefebfc43accabe1b289"], "is": 510208933779, "says": "the USDC gateway holds 510,208 USDC", "for": ["notes"]}
- {"id": "fork-run", "ref": "https://github.com/ethereum/pq-chain-analysis/blob/d63ab6d067b5513f09dfd70f9d8fc749b5730e58/eth-holders/README.md", "says": "the record of the fork run of the stall path", "for": ["notes"]}
- id: v2
  call: '0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 2
  - 99999999
  is: '0xf5317b0ae650c32cf9a8343f4b708e460d60ecca'
  says: batches of version 2 use a second verifier, which the Rollup also accepts
  for:
  - notes
  - justification
  - action
- id: v0-unset
  call: '0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 0
  - 99999999
  is: '0x0000000000000000000000000000000000000000'
  says: the registry has no verifier for version 0, so a batch of that version cannot be proven
  for:
  - notes
- id: v3-unset
  call: '0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 3
  - 99999999
  is: '0x0000000000000000000000000000000000000000'
  says: the registry has no verifier for version 3, so a batch of that version cannot be proven
  for:
  - notes
- id: max-version
  source: '0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d'
  file: contracts/l1/rollup/Rollup.sol
  line: 293
  has: require(batchDataInput.version <= 2, "invalid version");
  says: the Rollup accepts batch versions up to 2
  for:
  - notes
  - action
- id: hash-v1
  call: '0x9774ce99e8ab3f13582bc6c2bd2832e5a25c4624'
  fn: VERIFIER_HASH()(bytes32)
  is: '0x5a093a2fcb46394f5cadfe55c44d4d572fad9cec7aeb38026b0278322ef07fac'
  says: the version 1 verifier is the SP1 PLONK verifier with this program hash
  for:
  - notes
- id: hash-v2
  call: '0xf5317b0ae650c32cf9a8343f4b708e460d60ecca'
  fn: VERIFIER_HASH()(bytes32)
  is: '0x5a093a2fcb46394f5cadfe55c44d4d572fad9cec7aeb38026b0278322ef07fac'
  says: the version 2 verifier reports the same SP1 PLONK program hash
  for:
  - notes
  - action
- id: safe-sets-v1
  call: '0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1'
  data: '0x9551230600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000011812000000000000000000000000000000000000000000000000000000000000c0de'
  from: '0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887'
  is: 0x
  says: the Safe can name a new verifier for version 1 from the first unfinalized batch
  for:
  - notes
  - justification
  - action
- id: safe-sets-v2
  call: '0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1'
  data: '0x9551230600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000011846000000000000000000000000000000000000000000000000000000000000c0de'
  from: '0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887'
  is: 0x
  says: the Safe can name a new verifier for version 2 as well, from its latest start batch
  for:
  - notes
  - justification
  - action
- id: stranger-refused
  call: '0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1'
  data: '0x9551230600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000011812000000000000000000000000000000000000000000000000000000000000c0de'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'any other account is refused: only the owner Safe can change a verifier'
  for:
  - notes
- id: v2-start-floor
  call: '0x5d1584c27b4ad233283c6da1ca1b825d6f220ec1'
  data: '0x9551230600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000011812000000000000000000000000000000000000000000000000000000000000c0de'
  from: '0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887'
  reverts: true
  says: a version 2 verifier cannot start before the current one (batch 71,750)
  for:
  - notes
- id: rollup-open
  call: '0x759894ced0e6af42c26668076ffa84d02e3cef60'
  fn: paused()(bool)
  is: false
  says: the Rollup is not paused, so the proof-only path is open
  for:
  - notes
- id: rollup-owner
  call: '0x759894ced0e6af42c26668076ffa84d02e3cef60'
  fn: owner()(address)
  is: '0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887'
  says: the same Safe owns the Rollup
  for:
  - notes
- id: safe-nonce-now
  call: '0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887'
  fn: nonce()(uint256)
  is: 33
  says: the Safe has executed 33 transactions by this block
  for:
  - notes
- id: safe-nonce-then
  call: '0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887'
  fn: nonce()(uint256)
  is: 24
  at: 25200000
  says: 'it had executed 24 around block 25,200,000: nine more since'
  for:
  - notes
- id: safe-nonce-recent
  call: '0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887'
  fn: nonce()(uint256)
  is: 32
  at: 26600000
  says: 'it had executed 32 at block 26,600,000: its latest execution came within the last 100,000 blocks'
  for:
  - notes
- id: safe-no-guard
  storage: '0xf101f7f59a348c1f971a2bc64fdbda58c7bbd887'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no transaction guard
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: commitBatchWithProof is permissionless after the 7-day stall (line 400, 604800), finalizes on _verifyProof alone (421-424), BN254 PLONK verifier, messenger pays on the root; $9,391,979 matches feeds."
  claims: "c00f303589d88e950052898f349a9f392469437aed496098ae19d1e3328475f5"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 19 checks hold; the pinned fork record shows 200 ETH, 2,194,782.89 USDT and 510,208.40 USDC paid out on the stall path, and the two caveats the notes repeat"
  claims: "0405a05d64e191db36658edf01356b293854351a0ff02dc6294bad50c1dfc1af"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 35 checks pass; the live 4-of-6 Safe owns the registry and can name a new verifier for both live batch versions (1 and 2); value and MEDIUM hold."
  claims: "95818b3465f27c5f11e421119ec6d6cd9e39001aee5e6b67dbc3853e1a26b89c"
related: []
---

## What happens

Morph's bridge pays withdrawals listed in a finalized batch. If batches stall for seven days, anyone can finalize one with a validity proof alone. A quantum computer could forge that proof, invent withdrawals and take the bridged tokens.

## Evidence

- [commitBatchWithProof](https://etherscan.io/address/0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d#code) lets any sender commit a batch once the chain has stalled, on a proof and no other approval.
- The [verifier](https://etherscan.io/address/0x9774ce99e8ab3f13582bc6c2bd2832e5a25c4624#code) for version 1 batches accepts a PLONK proof checked with the BN254 pairing.
- The [messenger](https://etherscan.io/address/0xdc71366effa760804dcfc3edf87fa2a6f1623304#code) holds 4,290 ETH, and the USDT gateway behind it holds 2,194,782 USDT.

## Reviewer notes

### Mechanism

commitBatchWithProof (line 382) needs a stall of rollupDelayPeriod, either since the last batch or in the L1 message queue, and then only _verifyProof (line 424). It sets the batch final at once (line 421). finalizeBatch stores its withdrawal root (line 648), and the messenger pays any message proven against that root. While batches keep coming, the second path needs an active submitter to post the false batch and the same forged proof to win a challenge (line 618).

### Checks

- Executed on a fork of block 26,700,000. After seven days without a batch, an account with no role committed and finalized a batch with the verifier replaced by one that accepts any proof, the stand-in for a forged one. It then took 200 ETH, all 2,194,782 USDT and 510,208 USDC. The real verifier refused the same batch.
- In that test the batches pending before it were skipped by writing storage; finalizing them first was not run. The second path, through the key of an active submitter, was read and not run.
- The messenger limits ETH to 200 at once and 200 a day, so its 4,290 ETH leave over about three weeks. The gateways have no such limit.
- Value, basis escrow: 4,290.09 ETH, 2,194,782.89 USDT and the 510,208.40 USDC its gateway counts as bridged, at the block, $9,391,979. Other bridged tokens were not priced.
- Fix: a new proof system is new software, then updateVerifier by the 4-of-6 Safe 0xf101f7f5: MEDIUM.
- eth_getCode at block 26,700,000: 2,796 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d
- EIP-1967 admin slot at block 26,700,000: 0x31110622d6ca24c9ff307d6ae1715f16e47f16a0
- Sourcify for 0x759894ced0e6af42c26668076ffa84d02e3cef60: verified, name TransparentUpgradeableProxy
- Sourcify for 0x213ce22b487b71ac68a1b5b12d2b93d1af30ea1d: verified, name Rollup
- value at block 26,700,000: 0.05 ETH + 1 priced token = $81

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written; the stall path executed on a fork.
- 2026-12-26: finder: checks added for facts the notes stated without one.
- 2026-12-27: #5798: fixer checks; the action names both live batch versions.
- 2026-12-31: the rollup runs new code (0x5ef32279) since block 26,741,686. The path stands: commitBatchWithProof still takes a batch from any sender after the delay, on the proof alone, and the registry names the same verifiers. New: a batch committed again under a stored blob hash must keep its last block number, message count and version. The messenger held 4,267 ETH at block 26,752,100 (#209).
