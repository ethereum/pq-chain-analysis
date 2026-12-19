---
id: contract-bb623896-fixed-gas-recovery
format: 2
title: Random-number jackpot cannot accept any draw result once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The draw callback fails for every proof on activation day, and the code has no upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this jackpot before EIP-8151 activates; its proof check cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  has: 60208160808360006001610bb8f1
  says: the call to the signature-check precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  has: 6104a7858585610e33565b60ff161415156104b657600080fd5b
  says: the callback reverts unless the proof check returns 0
  for:
  - evidence-2
  - justification
  - what
- id: callback
  selector: '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  fn: __callback(bytes32,string,bytes)
  says: the code has the oracle's proof callback
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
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
  - '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  is: 0
  says: the contract holds no HEX
  for:
  - what
- id: oracle-a-2021
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known oracle sender's count at block 12,000,000
  for:
  - what
- id: oracle-a-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oracle-b-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second known oracle sender's count in August 2021
  for:
  - what
- id: oracle-b-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oracle-b-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: trywin-reverts
  call: '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  fn: tryWin()(bytes32)
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: a new draw request reverts at the block
  for:
  - notes
- id: started
  call: '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  fn: startedAt()(uint256)
  is: 1578093633
  says: the jackpot was started on 2020-01-03
  for:
  - notes
- id: owner
  storage: '0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c'
  slot: '0x6'
  is: '0x000000000000000000000000252cab6ea812f72fe3b784b98ff0d162b634e67e'
  says: the owner slot holds 0x252c…e67e
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-bb623896, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified HEX-themed draw contract: its own code checks the oracle''s random-number proof with
    one fixed 3,000-gas precompile call, and both callback versions revert on a failed proof; no proxy, DELEGATECALL
    or upgrade. Re-rated MEDIUM to CRITICAL, PQ-14. Holds nothing; dormant because it lacks ETH for the oracle fee
    (a 1 ETH state-override test draws), and the oracle is silent since January 2022. Refuter agreed; no correction
    by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified HEX-themed draw contract: its own code checks the oracle's random-number proof with one fixed 3,000-gas precompile call, and both callback versions revert on a failed proof; no proxy, DE..."
  claims: "656d9d59cae58b99900f858b4262bddb813684e97b565e7a3083787eaa8577f6"
related: []
---

## What happens

This jackpot takes a random number from an oracle and accepts it only after checking the oracle's signed proof with a fixed 3,000 gas. Under EIP-8151 every proof fails and the answer is refused. It holds nothing; the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c#code) gives the signature check a constant 3,000 gas while it verifies the oracle's proof.
- The [draw callback](https://etherscan.io/address/0xbb623896fa9fa698dc0706f1cd62a26d217b1f7c#code) reverts unless that proof verifies; the code has no proxy slot and no upgrade function.

## Reviewer notes

### Mechanism

tryWin() (0x44d62f90) sends an Oraclize random query and stores the caller under the query id (mapping slot 9). __callback(bytes32,string,bytes) (0x38bbfa50, body at 0x0499) first runs the Oraclize proof return-code routine (0x0e33) and reverts unless it returns 0 (bytes at 0x049d-0x04b5). That routine verifies the Ledger proof with verifySig (0x2918), which calls safer_ecrecover (0x3785) with v=27 and v=28; safer_ecrecover calls precompile 0x01 with a constant 3,000 gas (0x37a7-0x37b1: PUSH1 0x20 DUP2 PUSH1 0x80 DUP4 PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 CALL) and reads its output buffer, which on failure still holds the hash, so the recovered address never matches and the proof fails. __callback(bytes32,string) (0x27dc297e) forwards to the same body with an empty proof. On success the callback hashes the result, emits it with the player and clears the query. This is the only call to 0x01 in the runtime (one 0x0bb8 CALL site, no CREATE opcode, code ends at 0x424a before the metadata). State at the block: started (startedAt 1578093633, 2020-01-03), pot 10, 0 ETH, 0 HEX; tryWin reverts at the block (a call with 1 ETH given to the contract by state override succeeds, so the oracle fee is what is missing). Owner in slot 6 is 0x252cab6ea812f72fe3b784b98ff0d162b634e67e, an account without code with nonce 1,134; the owner can only call start and flushDevFees, neither of which touches the proof check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second recovery path with all gas: the runtime has a single CALL to 0x01, with the constant 3,000 gas.
- Ruled out: a recovery only inside deployed creation code: the runtime has no CREATE or CREATE2, and the 3,000-gas call sits at 0x37ae, inside the runtime before the metadata at 0x424b.
- Ruled out: a result that gates nothing: the callback reverts on a nonzero proof return code (0x04ab-0x04b5), so the draw answer is never published or recorded.
- Ruled out: an upgrade or setter that replaces the check: no DELEGATECALL, EIP-1967 slot empty, no upgradeTo; the owner's functions (start, flushDevFees) do not touch the proof.
- Ruled out: funds at stake today: 0 ETH and 0 HEX at the block; the code writes the prize mapping (slot 8) only to zero, in claim, so no path credits a prize.
- Ruled out: path closed for good: not shown; the contract has no ETH for the oracle fee and the oracle's known senders are silent, but anyone can give the contract ETH (for example by self-destruct) and a valid proof can still be delivered.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
