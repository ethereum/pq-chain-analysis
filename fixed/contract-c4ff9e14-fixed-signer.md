---
id: contract-c4ff9e14-fixed-signer
format: 2
title: Signed orders stop if the executor's fixed owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner key moves its account to real code; the executor holds nothing.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  code: decompiled
  code_url: code/0x477089501d9059ce2dc0fa4c5e6a56ec0ce25796bd8a962261cd5eb8bb6bdddd.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Deploy a new executor with another owner key before the owner 0x4c07…58d5 moves its account to real code.
evidence_level: executed
checks:
- id: mode3
  bytecode: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  has: 5b604051928391600360208401
  says: 'adce8a24 unlocks the PoolManager with mode 3 after its OWNER compare (0x349) and nonce SSTORE (0x366):
    state-changing'
  for:
  - what
- id: mode2
  bytecode: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  has: 5b604051928391600260208401
  says: '60b9af76 unlocks with mode 2 after the OWNER compare (0x830) and nonce SSTORE (0x849): state-changing'
  for:
  - what
- id: cmp1
  bytecode: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  has: 5b6001600160a01b03807f0000000000000000000000004c078f5c6d8ae27109385dec542e21781d4f58d5169116036104c557
  says: 'adce8a24: recovered vs OWNER, mismatch jumps to the revert at 0x4c5'
  for:
  - action
  - justification
  - what
- id: cmp2
  bytecode: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  has: 5b947f0000000000000000000000004c078f5c6d8ae27109385dec542e21781d4f58d5956001600160a01b038716906001600160a01b031603610c0f57
  says: '60b9af76: recovered vs OWNER, mismatch jumps to the revert at 0xc0f'
  for:
  - action
  - justification
  - what
- id: exec
  bytecode: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  has: 5b604051809260208201600190526040820160409052
  says: execute builds its unlock payload with the mode byte fixed at 1
  for:
  - what
- id: execgate
  bytecode: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  has: 6044354211610c2c5760015460ff8116
  says: execute checks only the deadline and the lock flag, no CALLER
  for:
  - notes
- id: cbdisp
  bytecode: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  has: 6e04444c5dc75cb358380d2e3de08a903303611dbc57
  says: the callback accepts only the PoolManager
  for:
  - notes
- id: cbmode
  bytecode: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  has: 60038214611c85575060011461189557
  says: 'the callback: mode 3 -> 0x1c85 (burn claims + take to a signed recipient), mode 1 -> 0x1895 (execute''s
    swap), else mode 2'
  for:
  - what
- id: relayer
  bytecode: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  has: 5b163303610c0f57
  says: '60b9af76: CALLER must equal the order''s relayer'
  for:
  - notes
- id: deleg
  code: '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  is: delegation
  says: OWNER holds an EIP-7702 delegation today
  for:
  - what
- id: replay-code
  replay: '0x0d6f6ce3668688bd85da7b732757a412491c3ab9bed8ccec8fd5b1e2dcbaf414'
  run: eip8151_signer_code
  ok: false
  says: the signed trade fails with real code at OWNER
  for:
  - evidence-1
  - what
- id: replay-8151
  replay: '0x0d6f6ce3668688bd85da7b732757a412491c3ab9bed8ccec8fd5b1e2dcbaf414'
  run: eip8151
  ok: true
  says: passes under EIP-8151 alone
  for:
  - evidence-1
  - what
- id: owner
  call: '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  data: '0xd737d0c7'
  is: '0x0000000000000000000000004c078f5c6d8ae27109385dec542e21781d4f58d5'
  says: OWNER is the constant 0x4c07...58d5
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc4ff9e14824c78d5d55889b3177980f18b30d5e2'
  is: '0'
  says: the executor holds no ETH
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c4ff9e14-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap contract: the signed order (0x60b9af76) and signed withdrawal (0xadce8a24) change
    state and require the constant OWNER 0x4c07...58d5''s signature, with no caller check; execute only runs a plain
    swap; no setter, so if OWNER takes code those stop and the fix is a new deployment: a migration notice. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17. The refuter answered the author''s question; a second round agreed.'
related: []
---

## What happens

A relayed order and a claims withdrawal run only with a signature of the owner fixed in the code; the public swap cannot do either. If the owner's account takes real code, both stop; its EIP-7702 delegation today keeps working.

## Evidence

- [A real relayed order](https://etherscan.io/tx/0x0d6f6ce3668688bd85da7b732757a412491c3ab9bed8ccec8fd5b1e2dcbaf414) passes under EIP-8151 and reverts on the fork once the owner has real code.

## Reviewer notes

### Mechanism

From the bytecode: 0x60b9af76 requires the caller to be the order's relayer, recovers the order signature and reverts unless it equals the constant OWNER 0x4c078f5c6d8ae27109385dec542e21781d4f58d5, marks the nonce used and unlocks the Uniswap V4 PoolManager in mode 2. 0xadce8a24 does the same check and unlocks in mode 3 (burn claims and take them to a signed recipient). The public execute 0x3593564c always unlocks in mode 1, a plain swap, and cannot reach modes 2 or 3. No CALLER comparison with OWNER exists, and no function changes OWNER.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the owner: CALLER is compared only with WETH, the PoolManager and the relayer.
- Ruled out: an ERC-1271 path: none in the code.
- Ruled out: a break with nobody migrating: the replay passes under EIP-8151 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
