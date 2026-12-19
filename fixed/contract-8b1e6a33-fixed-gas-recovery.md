---
id: contract-8b1e6a33-fixed-gas-recovery
format: 2
title: Lottery can no longer draw a winner once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: From activation day every randomness proof fails, and the code has no way to change the gas it gives.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  code: bytecode
  code_url: https://etherscan.io/address/0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this lottery before EIP-8151 activates; its randomness proof check cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  has: 60006001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the oracle's proof callback
  for:
  - what
- id: random
  bytecode: '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  has: 72616e646f6d
  says: the code builds the oracle's 'random' data source query
  for:
  - evidence-1
  - what
- id: retry
  bytecode: '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  has: 52657175657374696e67206e6577
  says: on a failed proof the code logs 'Requesting new'
  for:
  - what
- id: stop
  bytecode: '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  has: 53746f7070696e67
  says: after repeated failed proofs the code logs 'Stopping'
  for:
  - what
- id: no-upgrade
  selector: '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: no-proxy
  storage: '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  is: 0
  says: the lottery holds no ETH
  for:
  - what
- id: tickets
  call: '0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484'
  fn: ticketsBought()(uint256)
  is: 0
  says: no tickets are sold in the current round
  for:
  - what
- id: oar-1-2021
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the oracle's first known sender had this count in 2021
  for:
  - what
- id: oar-1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and has sent nothing since
  for:
  - what
- id: oar-2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the oracle's second known sender in August 2021
  for:
  - what
- id: oar-2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oar-2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-8b1e6a33, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize lottery: the only call to 0x01 (0x3cae) has a constant 3,000 gas on the proof
    routine the callback runs, so no winner is ever drawn under EIP-8151; no proxy or upgrade path. PQ-14 CRITICAL,
    re-rated from MEDIUM; impact liveness (0 ETH, 0 tickets; the live owner can still call takeAll). Dormant: oracle
    silent since January 2022; forceRoll can request again. Refuter agreed; no corrections. Candidate on bytecode
    evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas finds 60006001610bb8f1 (3,000-gas CALL to 0x01) and no-upgrade/no-proxy pass, so every proof fails at activation with no way to raise the gas"
  claims: "aa32cb2c9e42ad0119b31e29fdf9ae18c07f7455f8cc0de655d7f309a06c67eb"
related: []
---

## What happens

This lottery takes its winner from oracle randomness and checks the proof with signature recoveries given a fixed 3,000 gas. Under EIP-8151 every proof then fails and no winner is drawn. It holds no ETH and no tickets are sold; the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484#code) calls the signature precompile with a constant 3,000 gas inside its randomness proof check.
- The [code](https://etherscan.io/address/0x8b1e6a33be6bb447ef4c6ad4b7051cd99e12d484#code) has no upgrade function and no proxy slot, so the fixed gas cannot be changed.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. The oracle callback __callback(bytes32,string,bytes) (0x38bbfa50) requires the caller to be the oracle's callback address, then runs the randomness proof check (internal routine at 0x10f9). That routine reaches the recovery helper at 0x3c85, which calls precompile 0x01 with a constant 0x0bb8 (3,000) gas at 0x3cae and reads the output buffer as the signer whatever the call returns; a failed call leaves the hash there, so the comparison with the oracle key fails. Under EIP-8151 a successful recovery needs 3,200 or 6,100 gas, so every proof fails. When the proof fails the callback does not draw: it logs LedgerFailed('Requesting new') and asks again while the counter in slot 0x15 is at most 2, else logs LedgerFailed('Stopping'). At the block slot 0x15 is 1, ticketsBought() is 0, the balance is 0 and owner() is an EOA with nonce 501. The only other owner functions are forceRoll (0xcbc9023c) and takeAll (0xde3bcb97); neither changes the proof check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade or setter that could change the gas: no EIP-1967 implementation slot, no upgradeTo selector, and the only owner functions are forceRoll and takeAll.
- Ruled out: the failure being read as success: the helper's output is compared with the oracle's key, and a failed call never matches, so the draw branch is skipped (retry or stop branch at 0x06c3).
- Ruled out: the path being closed for good: the owner is a live EOA (nonce 501) and forceRoll can request new randomness; the oracle may still answer from a sender nobody can list, so the path is dormant, not closed.
- Ruled out: an ERC-1271 path: the proof is checked against a public key hashed into an address, not against an account, so no code-size branch applies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
