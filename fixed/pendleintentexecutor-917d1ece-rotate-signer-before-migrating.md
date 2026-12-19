---
id: pendleintentexecutor-917d1ece-rotate-signer-before-migrating
format: 2
title: Intent executor's checker-signed fills wait for a checker the owner sets
status: confirmed
severity: INFORMATIONAL
justification: No checker or executor is set at the block, so no fill runs; once set, the checker key must stay a plain key.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x917d1ece709bce0901075731c254965522cbbaf3"
  name: "PendleIntentExecutor"
  project: pendle
  label:
  code: verified
  code_url: https://etherscan.io/address/0x917d1ece709bce0901075731c254965522cbbaf3#code
  proxy_of: "0xf274134cb3e7f7e099122e8544ae43b491ef362e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa28c08f165116587d4f3e708743b4dee155c5e64"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a checker and executor that stay plain keys, and re-key the checker before its account takes code.
evidence_level: source
checks:
- id: recover
  source: "0xf274134cb3e7f7e099122e8544ae43b491ef362e"
  file: IntentExecutorBase.sol
  line: 72
  has: isValidSignatureNow(checker_, _hashMulticall(multicall_), checkerSig)
  says: a multicall of fills needs a signature that verifies against the stored checker
  for: [what, evidence-1]
- id: eoa-only
  source: "0xf274134cb3e7f7e099122e8544ae43b491ef362e"
  file: IntentExecutorBase.sol
  lines: [67, 70]
  has: revert Errors.IntentNonEOA
  says: the caller must be the executor, and an executor or checker with any code, a delegation included, is refused
  for: [what, evidence-1, notes]
- id: rekey
  source: "0xf274134cb3e7f7e099122e8544ae43b491ef362e"
  file: IntentExecutorBase.sol
  lines: [103, 105]
  has: checker = checker_
  says: the owner alone sets or replaces the checker
  for: [what, action, justification]
- id: team
  source: "0xf274134cb3e7f7e099122e8544ae43b491ef362e"
  file: IntentExecutorBase.sol
  line: 43
  has: Pendle Intent Executor
  says: the verified base contract names Pendle as its team
  for: [project]
- id: checker
  call: "0x917d1ece709bce0901075731c254965522cbbaf3"
  fn: checker()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no checker is set at the block
  for: [what, evidence-2, justification]
- id: executor
  call: "0x917d1ece709bce0901075731c254965522cbbaf3"
  fn: executor()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no executor is set at the block, so no multicall can pass the caller check
  for: [what, evidence-2, justification]
- id: owner
  call: "0x917d1ece709bce0901075731c254965522cbbaf3"
  fn: owner()(address)
  is: "0x1fccc097db89a86bfc474a1028f93958295b1fb7"
  says: the proxy's owner at the block
  for: [justification, notes]
- id: owner-code
  code: "0x1fccc097db89a86bfc474a1028f93958295b1fb7"
  is: empty
  says: the owner is a plain key that can call setChecker and setExecutor
  for: [justification, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L441
  says: the post-snapshot bytecode sweep flagged this code comparing a recovered signer with a stored address
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x917d1ece709bce0901075731c254965522cbbaf3"]
  is: 0
  says: the proxy holds no ETH at the block
  for: [notes]
sources:
- who: "casparschwa"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every part of the card reads true at block 26,590,000 and against the verified source. The proxy's EIP-1967 slot names the implementation, whose multicall requires the caller to be the stored executor, refuses an executor or checker with any code (an EIP-7702 delegation included) and verifies the fill against the stored checker's signature; setChecker and setExecutor are owner-only, and at the block both roles read zero, so no fill can run. The owner is a live plain key. Informational is right for a migration notice: nothing breaks while the checker stays a plain key, and the owner can re-key before any account takes code. The severity rubric is the migration-notice one and the category is PQ-17's."
  claims: "502a621d5efa0ff86a9d3eaf0e80b6e231416e7cdf21a5580a44f7640c8fd3e7"
related: []
---

## What happens

This Pendle intent executor proxy runs fills only in a multicall that its executor sends with the checker's signature. At the block no checker or executor is set, so the signed path is dormant until the owner sets them. Once set, a checker whose account takes code stops fills until re-keyed.

## Evidence

- The [verified implementation](https://etherscan.io/address/0xf274134cb3e7f7e099122e8544ae43b491ef362e#code) checks the multicall against the stored checker and refuses an executor or checker that has any code.
- `checker()` and `executor()` read the zero address at block 26,590,000 ([the proxy](https://etherscan.io/address/0x917d1ece709bce0901075731c254965522cbbaf3)).

## Reviewer notes

### Mechanism

The address is a proxy of PendleIntentExecutor 0xf274134c, whose own entry (an uninitialized implementation) was moved here. multicall (IntentExecutorBase.sol lines 62-75) requires the caller to be the executor, the executor and the checker to have no code (lines 67-70: the contract treats an EIP-7702 delegation as code, so a delegated checker would shut the path even today), an unexpired deadline, and a checker signature checked with OpenZeppelin SignatureChecker (ECDSA first, then ERC-1271). With executor and checker zero, no multicall can run. setExecutor and setChecker (lines 98-105) are owner-only, so the owner, a plain key, reopens the path. Fill functions are onlyExecutor inside a multicall; no owner function fills an intent, so there is no direct twin. In a simulation (tx.origin 0) all these guards are skipped (lines 66 and 88); on chain every transaction has an origin, so they always run.

### Checks

- Header facts at block 26,590,000 (proxy of 0xf274134c; admin 0xa28c08f1, a contract).
- checker() and executor() read zero; filler() reads 0x8d3606ec; owner() 0x1fccc097 has no code; pendingOwner() reads zero.
- value at block 26,590,000: $0.
- Confirmed at block 26,590,000 (parithosh:01a25f3a-cd7a, Zhipu (GLM)): the EIP-1967 implementation slot of the proxy reads 0x…f274134c and the admin slot 0xa28c08f1, so the proxy runs the verified code; the owner has no code; the proxy holds 0 ETH and no ERC-20 was ever transferred to or from it (XATU canonical_execution_erc20_transfers, full history to block 26,605,873); the compiled owner functions set only the executor, the checker and the filler, and none moves a token out.
- Every transaction that ever called the proxy to block 26,620,000 came from the owner 0x1fccc097 and succeeded: three setFiller before the block (26,541,543, 26,541,578), then setChecker and setExecutor at 26,597,259, after the snapshot block. No multicall ever ran. checker() reads 0x303844e7 (still no code) and executor() 0xf170d5ef (no code) after that block.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000, moved from the implementation entry pendleintentexecutor-f274134c (#1554, #1635; the address in use found by the #1565 search).
- 2026-12-11: confirmed and moved to findings/ by parithosh:01a25f3a-cd7a, Zhipu (GLM), another family than the finder's Claude reader (#1833); added the balance check, the simulation note and this history.
