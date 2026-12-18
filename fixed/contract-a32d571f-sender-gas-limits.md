---
id: contract-a32d571f-sender-gas-limits
format: 2
title: Signed batch submissions sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Each submission's sender sets its gas limit; a real one with 748 gas to spare runs out of gas under
  EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  code: decompiled
  code_url: code/0xef6bc0ed44a7e9e6d7acb9a258ee4f0d81dfe6bee33d45f75f968da3285cac5c.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x3904f3da4399f6a03531c7abd8bc86bb8fa3bf0c'
value:
  usd: 23922
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Have whoever sends batch submissions re-estimate gas after EIP-8151 activates, or pad tight limits before
  then.
evidence_level: bytecode
checks:
- id: submit-sel
  bytecode: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  has: 632ba5ab69
  says: the dispatcher has selector 0x2ba5ab69, the batch submission called in the replayed transaction
  for:
  - evidence-1
  - what
- id: valset-sel
  bytecode: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  has: 63f2b53307
  says: the code has state_lastValsetCheckpoint(), a stored validator set checkpoint
  for:
  - what
- id: rec-gas
  bytecode: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  has: 6020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54'
  to: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  ok: true
  says: a real batch submission to this contract, limit 159,104, gasUsed 153,393, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: queued
  logs: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  topic: '0x9f27bd9d120f925eddd3d7ea63b92f8531e4a5c20aaaa3c185a713d56ebde35c'
  from: 26382034
  to: 26382034
  count: 1
  says: the submission emitted one event for batch nonce 2
  for:
  - what
- id: sender-code
  code: '0xf7d4448165d4965e4983d931cfa3991fc98fe681'
  is: empty
  says: 'the sender has no code: it sets its own gas limit'
  for:
  - action
  - evidence-2
  - justification
- id: s1-code
  code: '0xe1ad8f5e5183241f1f2dc99ab3d6dc6e4ce82b2b'
  is: empty
  says: the first validator recovered in the submission has no code
  for:
  - what
- id: s2-code
  code: '0x2bd81599f49b2fc5ec042ab82183a954850c1992'
  is: empty
  says: the second validator recovered in the submission has no code
  for:
  - what
- id: s3-code
  code: '0xe3ce654ff2604428eddbb49558fb21b3d63d11b0'
  is: empty
  says: the third validator recovered in the submission has no code
  for:
  - what
- id: unpaused
  call: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: r-today
  replay: '0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54'
  run: today
  ok: true
  says: the submission succeeds replayed as sent, 153,393 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54'
  run: eip8151
  ok: false
  says: under EIP-8151 the same submission runs out of gas at its limit of 159,104
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  fn: owner()(address)
  is: '0x3904f3da4399f6a03531c7abd8bc86bb8fa3bf0c'
  says: the owner is 0x3904f3da...bf0c
  for:
  - notes
- id: guardian
  call: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  fn: guardian()(address)
  is: '0x3904f3da4399f6a03531c7abd8bc86bb8fa3bf0c'
  says: the guardian is the same account as the owner
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  is: '23928294922'
  says: the contract holds 23,928.294922 USDC
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a32d571f, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified bridge-like contract: batch submission (no caller check) recovers validator signatures
    through address 1 with no fixed gas. Submission 0xe9299a8a recovers 3 cold validators (+9,300) with limit 159,104
    against a smallest passing 158,356 (748 spare; author''s and refuter''s eth_call bisects) and runs out of gas
    under EIP-8151 alone. Not paused today. LOW PQ-18, liveness, whose not established, candidate (no more-gas run;
    unverified). Refuter agreed with no objection.'
related: []
---

## What happens

This unverified contract takes batches carrying validator signatures; each is recovered with ecrecover, and the code fixes no gas amount for the recovery. Under EIP-8151 a real batch submission sent with 748 gas to spare runs out of gas; it succeeds today.

## Evidence

- [The contract's bytecode](https://etherscan.io/address/0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f#code) recovers signers by a call to the ecrecover precompile given all remaining gas less 1/64.
- [A real batch submission](https://etherscan.io/tx/0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54) succeeds replayed today and runs out of gas replayed under EIP-8151 at its sender's limit of 159,104.

## Reviewer notes

### Mechanism

The code is unverified; the decompiler did not resolve selector 0x2ba5ab69. Its calldata in 0xe9299a8a has the shape of a Gravity-style batch submission: a validator set (four addresses, each with power 0x40000000, nonce 0), four (v, r, s) signatures of which three are set, an amount of 2,440.2064 USDC (6 decimals), one destination, batch nonce 2 and a timeout block. The trace window shows three recoveries in it, to 0xe1ad8f5e...2b2b, 0x2bd81599...1992 and 0xe3ce654f...11b0, none with code; the call emits one event that queues batch 2. The recovery is the standard Solidity STATICCALL to address 1 given GAS, so the code fixes no gas amount. The recovered validators are read only from calldata before their recovery, so their addresses are cold and EIP-8151 adds 3,100 gas to each, 9,300 in all. Transaction 0xe9299a8a (block 26,382,034) is 0xf7d4448165d4965e4983d931cfa3991fc98fe681 calling the contract directly, limit 159,104, gasUsed 153,393 after refunds. Reader's bisect with eth_call at block 26,382,033: 158,356 is the smallest passing limit (748 spare); the eip8151 replay runs out of gas. Not re-runnable. At the block the contract is not paused; 0x3904f3da...bf0c is its owner and guardian.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery is a STATICCALL to address 1 given GAS (bytes 855afa after GAS).
- Ruled out: a bundled signature from another contract: 0xe9299a8a is the sender's direct call of this contract; the three signatures recovered in it are this contract's own check.
- Ruled out: a signer migration notice: with code at the signer the eip8151_signer_code replay reverts; that is a separate validator-key issue, not folded here.
- Ruled out: a claim about every submission: only the replayed submission's margin is measured; limits padded by more than 3,100 per signature, and estimates made after activation, pass.
- Ruled out: the filed format-1 card says the transaction passes with more gas: no more-gas run is in this dossier, so this card stays a candidate.

### Questions

- Replay 0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54 with run eip8151_more_gas: the dossier has only today, eip8151, eip8151_signer_code and eip8151_signer_delegated, so the gas this submission needs under EIP-8151 is not measured.
- The code is unverified: who runs it (project, relayer) is not shown on chain here, and whose USDC it holds is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
