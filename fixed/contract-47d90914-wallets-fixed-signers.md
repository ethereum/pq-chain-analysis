---
id: contract-47d90914-wallets-fixed-signers
format: 2
title: Two-owner multisig wallet whose fixed owners must not move to real code
status: candidate
severity: INFORMATIONAL
justification: Spends need two owner signatures; no function replaces an owner, so one moving to real code locks
  the wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  code: bytecode
  code_url: https://etherscan.io/address/0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the wallet's holdings out with both owners' signatures before either owner account takes real code.
evidence_level: bytecode
checks:
- id: owners
  call: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  fn: getOwners()(address[])
  is:
  - '0x02C63D0b7EF23407128Ea7E7ACd93377F0FD72B2'
  - '0xA8A0802224769a61D950Ee70419FAd07CbA27ecd'
  says: the wallet has two owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: required
  call: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  fn: getRequired()(uint256)
  is: '2'
  says: two signatures are required
  for:
  - evidence-1
  - justification
  - what
- id: spendnonce
  call: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  fn: getSpendNonce()(uint256)
  is: '0'
  says: the wallet has never spent
  for:
  - what
- id: spend
  bytecode: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  has: 6398ad68a7
  says: the code dispatches the signed spend entry 0x98ad68a7
  for:
  - action
  - what
- id: ecrecover
  bytecode: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  has: 6000865af1
  says: the recovery call forwards all gas
  for:
  - justification
  - what
- id: no-add
  selector: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  fn: addOwner(address)
  absent: true
  says: no addOwner
  for:
  - evidence-1
  - justification
  - what
- id: no-remove
  selector: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  fn: removeOwner(address)
  absent: true
  says: no removeOwner
  for:
  - justification
  - what
- id: no-replace
  selector: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  fn: replaceOwner(address,address)
  absent: true
  says: no replaceOwner
  for:
  - evidence-1
  - justification
  - what
- id: no-change-req
  selector: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  fn: changeRequirement(uint256)
  absent: true
  says: no changeRequirement
  for:
  - justification
  - what
- id: nonce-a
  nonce: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: 0
  says: first owner has sent nothing
  for:
  - what
- id: nonce-b
  nonce: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: 0
  says: second owner has sent nothing
  for:
  - what
- id: owner-map-1
  storage: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  slot: '0x8cadd419363facf21d9e51462c063b82d7e55a443dc7694543a2d892559ca076'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0x02c63d0b is set in the owner mapping at slot 0
  for:
  - notes
- id: owner-map-2
  storage: '0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5'
  slot: '0x5864f60902030fbde48eb2421cf3ed3996fddeb6e62aa9a6df2388dd8bdc9662'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0xa8a08022 is set in the owner mapping at slot 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-47d90914, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Older Ownbit-style 2-of-2 multisig (unverified), same owners as 0x2ae6d53f and 0x79e1e61b; re-rated
    from HIGH to INFORMATIONAL (PQ-17) as a migration notice, since no function replaces an owner. The refuter agreed.
    Reader correction: the author''s question (does the recovered address meet the stored owners?) answered from
    a heimdall decompile, which requires each recovered address to be set in the owner mapping at slot 0, and with
    two storage checks showing both owners set there; the whose question dropped (empty means not established).
    Stays a candidate: unverified code.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads show 2 fixed owners, 2 required, nonce 0, signed spend entry present, owner-change selectors absent and both owner nonces 0; no other card for this address"
  claims: "413a688121940dd1554c2bf010aaf890d836b34eb0454442ab267a14a4815224"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This multisig wallet spends only with ECDSA signatures from both of its two owners. Its code has no function to change owners. An owner whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. Neither owner has sent a transaction and the wallet has never spent.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x47d9091441dae42e1b43b8b2714b1a7b001d7fc5#code) lists two owners, requires two signatures and has no owner-changing function.

## Reviewer notes

### Mechanism

Unverified bytecode with six selectors: getOwners, getRequired, getSpendNonce, generateMessageToSign(address,uint256), a pure constant (MAX_OWNER_COUNT idiom of the Ownbit multisig) and the spend entry 0x98ad68a7(address,address,uint256,uint256[],uint256[],uint256[]) taking v/r/s arrays. The spend path calls the ecrecover precompile forwarding all gas (GAS then CALL, bytes 6000865af1), and the only SSTORE in the runtime increments the spend nonce (slot 3). Owners (slot 2 array, length 2) and required (2) are written only at deployment. A heimdall 0.9.2 decompile of the code shows the spend function requiring each recovered address to be set in the mapping at slot 0 (require(storage_map_d[address(var_c)].field_0)); both owners are set there (checks owner-map-1 and -2).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS opcode before CALL), not a constant.
- Ruled out: a proxy or upgrade: no DELEGATECALL and no upgrade selector (tool facts).
- Ruled out: owner already moved: both owners have no code and nonce 0 at the block.
- Ruled out: ERC-1271 path: no isValidSignature selector in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
