---
id: contract-71d1bdf5-fixed-gas-recovery
format: 2
title: Oraclize random number contract rejects every proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The proof check's fixed 3,000 gas is below the new price, so it fails for good, and the code cannot
  change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  code: bytecode
  code_url: https://etherscan.io/address/0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop relying on this contract for random numbers before EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  has: 600060006000600060405188815287602082015286604082015285606082015260208160808360006001610bb8f1
  says: the recovery writes hash, v, r, s to memory and calls the precompile with a constant 3,000 gas, output over
    the input
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rc
  bytecode: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  has: 5b60ff166000141561074057
  says: when the proof check returns a nonzero code, the callback jumps to its end without storing anything
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  has: 7f4c000000000000000000000000000000000000000000000000000000000000001415
  says: the proof check first requires the Oraclize random-DS proof prefix
  for:
  - what
- id: cbgate
  bytecode: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  has: 5b600160a060020a031633600160a060020a031614151561057e57
  says: the callback continues only when the caller is the callback address Oraclize's connector names
  for:
  - what
- id: store
  bytecode: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  has: 811561000257066006556005805474ff0000000000000000000000000000000000000000191660a060020a1790556107406102ef56
  says: on a good proof the callback stores the hashed result modulo a bound in slot 6
  for:
  - what
- id: owner-gate
  bytecode: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  has: 600554600090819081908190600160a060020a0390811633909116141561078057
  says: requestRandom does nothing unless the caller is the address in slot 5
  for:
  - what
  - whose
- id: owner
  storage: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  slot: '0x5'
  is: '0x000000000000000000000000176fca8fabed57be158c2dcb8847d6999e1a2855'
  says: slot 5 holds the owner 0x176f...2855
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x176fca8fabed57be158c2dcb8847d6999e1a2855'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x176fca8fabed57be158c2dcb8847d6999e1a2855'
  is: 42
  says: the owner has sent 42 transactions
  for:
  - notes
- id: dispatch
  bytecode: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  has: 60e060020a600035046327dc297e81146100665780633780149a1461011157806338bbfa501461014d57806359e02dd7146101e1578063a4ece52c14610266578063da9f7550146102eb578063de8fa43114610399575b61000256
  says: the dispatcher lists seven functions (two callbacks, newNumber, peek, pop, requestRandom, getSize); any
    other call hits an invalid jump
  for:
  - action
  - evidence-2
  - justification
- id: no-proxy
  storage: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-2
  - whose
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the Oraclize resolver names connector 0x3dbd...fcf6
  for:
  - notes
- id: unreg1
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the first known sender is not a registered callback address at the block
  for:
  - notes
- id: unreg2
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not a registered callback address at the block
  for:
  - notes
- id: s1nonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first sender's count at the block
  for:
  - what
- id: s1nonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second sender's count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: unchanged since block 14,000,000 (2022-01-13)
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
- who: r-71d1bdf5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize random-number consumer whose ledger-proof check gives ecrecover a fixed 3,000
    gas; under EIP-8151 every proof fails and the callback skips the only write of the random number, so the queue
    it feeds never fills. PQ-14 with no update path: CRITICAL from MEDIUM by the fixed-gas rule. Idle, not closed:
    the connector can still register a callback sender. Refuter agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proof check gives ecrecover a fixed 3,000 gas and the callback skips the only write of the number on failure; no proxy, upgrade or setter"
  claims: "ab62196907fb712667d7ca94d3b73c4bbaa33a52f5b4c8b9c36d51aade37b6a3"
related: []
---

## What happens

The owner asks Oraclize for a random number; the callback stores it only if Oraclize's signed proof checks out. That check gives signature recovery a fixed 3,000 gas, too little under EIP-8151, so every proof fails. Oraclize's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81#code) calls the signature precompile with a constant 3,000 gas in its proof check and stores nothing when the check fails.
- The [contract](https://etherscan.io/address/0x71d1bdf5bdcb5c854bf2b5032059736d0e323e81#code) has seven functions and none upgrades it or changes the check; it holds no ETH.

## Reviewer notes

### Mechanism

Unverified code (old solc). Dispatcher: __callback(bytes32,string), newNumber(uint256), __callback(bytes32,string,bytes), peek(), pop(), requestRandom(), getSize(); anything else hits an invalid jump. requestRandom and newNumber do nothing unless the caller is the address in slot 5 (0x176f...2855, an account without code, nonce 42); requestRandom sends an Oraclize random-DS query (7 bytes, 200,000 callback gas). The 3-argument callback requires msg.sender == oraclize_cbAddress() (via resolver 0x1d3b... and connector 0x3dbd...), then runs the standard Oraclize random-DS proof check (proof must start with 'L','P',1). Its verifySig calls 0x01 with a literal 3,000 gas (0x1a9f: PUSH1 01 PUSH2 0bb8 CALL), output written over the input, so on failure the read address is the hash, never the session key. A nonzero return code makes the callback return at 0x0740 without storing; on success it stores keccak(result) mod n in slot 6 or creates a small contract and adds it to the stack contract in slot 8. Under EIP-8151 a valid recovery costs 3,200 or 6,100 gas, so every proof fails. No proxy slot, no upgrade selector, no setter for the owner, resolver or gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a handled failure: the CALL result is ignored and the stale output word is compared, so a failed recovery is a rejected proof (bytecode at 0x1a9f-0x1abb and 0x0666).
- Ruled out: an update path: not a proxy (EIP-1967 slot empty), no upgradeTo, and the seven-function dispatcher has no setter.
- Ruled out: a closed path: the owner 0x176f...2855 is an account without code with 42 transactions, so it can still ask for numbers; Oraclize's admin can register new callback senders in the connector.
- Ruled out: the known senders: the connector's cbAddress() returns zero for both 0x2658...2d51 and 0x0000...324b at the block, so neither can call the callback today.

### Questions

- Whether any Oraclize callback sender is registered in connector 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6 at the block is not established: the mapping cannot be listed without logs. Both known senders are unregistered and silent since January 2022; if none exists, callbacks already never arrive and the change adds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
