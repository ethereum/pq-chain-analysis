---
id: contract-5a215aa9-rotate-signer-before-migrating
format: 2
title: Price attester must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Reports stop being accepted if the attester's account takes real code; the owner can set a new attester.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  code: bytecode
  code_url: https://etherscan.io/address/0x5a215aa9883cefe5fa74085ba66288388b83700c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8be826082c0fbaec485048aa26ef42ac147898ec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the attester with setAttester, through the owner timelock and its two-day delay, before that account
  moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas
  for:
  - justification
  - what
- id: compare
  bytecode: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  has: 5b6001600160a01b0316146104fc576040516361330e9360e01b815260040160405180910390fd
  says: the recovered address is compared with the loaded attester and the call reverts on mismatch
  for:
  - evidence-1
  - justification
  - what
- id: attester-slot
  bytecode: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  has: 5b6001549091506001600160a01b03166104d561
  says: the submit path loads storage slot 1, the attester, for the comparison
  for:
  - evidence-1
  - what
- id: attester-store
  storage: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  slot: '0x1'
  is: '0x0000000000000000000000005598aa9146215bc13eb26f2c692ad1461fd32982'
  says: slot 1 holds the attester address
  for:
  - what
- id: attester-code
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: the attester has no code at the block
  for:
  - evidence-2
- id: setter
  bytecode: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  has: 5b5f546001600160a01b031633146103f6576040516330cd747160e01b815260040160405180910390fd5b6001600160a01b03811661041d5760405163d92e233d60e01b815260040160405180910390fd5b600180546001600160a01b0319166001600160a01b038316908117909155
  says: setAttester checks the caller is the owner (slot 0), refuses zero and writes the new attester to slot 1
  for:
  - action
  - evidence-2
  - justification
- id: owner-only
  call: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  fn: setAttester(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  reverts_with: '0x30cd7471'
  says: setAttester from anyone but the owner reverts with NotOwner
  for:
  - action
  - justification
- id: owner
  call: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  fn: owner()(address)
  is: '0x8be826082c0fbaec485048aa26ef42ac147898ec'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: delay
  call: '0x8be826082c0fbaec485048aa26ef42ac147898ec'
  fn: getMinDelay()(uint256)
  is: '172800'
  says: the owner is a timelock with a two-day minimum delay
  for:
  - action
  - evidence-2
- id: floor
  call: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  fn: floorWei()(uint256)
  is: '0'
  says: no floor is recorded at the block
  for:
  - what
- id: no-1271
  bytecode: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x5a215aa9883cefe5fa74085ba66288388b83700c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a215aa9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by bytecode and state checks: the only recovery is a STATICCALL to precompile 1 whose result is compared with slot 1 (the attester, no code), setAttester is owner-only (non-owner call reverts) and the owner is a timelock with a 172800-second delay, floorWei reads 0, and no ERC-1271 selector is present. It stays a candidate with open questions, as an unverified contract should."
  claims: "d448b166edc4c425f5901a51040d8ed799beb967315be35d5dd582d19e0b9de0"
related: []
---

## What happens

This unverified contract records a signed price report only if the signature recovers to one stored attester address. If the attester's account takes real code, no report is accepted; an EIP-7702 delegation keeps working. At the block its recorded floor price reads zero.

## Evidence

- The [contract's code](https://etherscan.io/address/0x5a215aa9883cefe5fa74085ba66288388b83700c#code) compares the recovered address with the stored attester and reverts otherwise.
- The [attester](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982) is a plain account with no code at the block; the owner, a timelock, can replace it.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (a decompiler's output was used as a lead only). Selector 0xa3959c87 takes a report struct and a signature. At 0x46b it builds a digest that includes chainid and this address, loads slot 1 (the attester), calls the recovery helper at 0xdca (65-byte signature, low-s check, STATICCALL to precompile 1 with all remaining gas at 0xe7f) and at 0x4d5-0x4fb compares the recovered address with slot 1, reverting with 0x61330e93 on mismatch, before it writes the report state. setAttester (0x9daf85ab, body at 0x3cc-0x43b) requires msg.sender == slot 0 (owner, reverting NotOwner 0x30cd7471), refuses the zero address and writes slot 1. The owner at the block is an OpenZeppelin-style TimelockController (getMinDelay 172800 s). The attester is an account with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attester with code: the runtime code has no CALL opcode, a single STATICCALL (the one to the precompile), and neither isValidSignature selector.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL at 0xe7f), so the higher recovery price does not break it by itself.
- Ruled out: a direct path that records a report without a signature: the only other writers are owner functions (setQuestion 0x38923a5c resets the report, setMaxAge, setAttester, transferOwnership).
- Ruled out: a closed path: the submit entry has no pause flag in the disassembly, and the owner can set a new question and attester.

### Questions

- Who holds the timelock's proposer and executor roles, and who holds the attester key? Both need the timelock's and this contract's logs.
- Which contracts read this floor? No dependent was listed; whose money relies on it is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
