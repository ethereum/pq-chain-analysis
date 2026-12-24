---
id: depositor-ea82d32a-fixed-signer
format: 2
title: Batch deposits need an authority key that must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors lose the batch deposit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa'
  name: Depositor
  code: verified
  code_url: https://etherscan.io/address/0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the authority account free of real code, or deploy a new contract with a new authority before moving
  it.
evidence_level: source
checks:
- id: name
  source: '0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa'
  file: contracts/Depositor.sol
  line: 6
  has: contract Depositor {
  says: the contract is declared Depositor
  for:
  - name
- id: immut
  source: '0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa'
  file: contracts/Depositor.sol
  line: 9
  has: address public immutable authority;
  says: authority is an immutable
  for:
  - action
  - justification
  - what
- id: ctor
  source: '0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa'
  file: contracts/Depositor.sol
  line: 25
  has: authority = _authority;
  says: the constructor assigns the authority
  for:
  - what
- id: recover
  source: '0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa'
  file: contracts/Depositor.sol
  line: 41
  has: authority == ecrecover(
  says: the authority is compared with the ecrecover result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: amount
  source: '0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa'
  file: contracts/Depositor.sol
  line: 32
  has: require(msg.value == 32 ether * deposits.length
  says: the amount must equal 32 ether per deposit
  for:
  - notes
- id: auth
  call: '0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa'
  fn: authority()(address)
  is: '0x2684399Cc684E9818da7Bf99bf84Aa32912b7168'
  says: the stored authority
  for:
  - justification
  - what
- id: acode
  code: '0x2684399cc684e9818da7bf99bf84aa32912b7168'
  is: empty
  says: the authority account holds no code
  for:
  - what
- id: anonce
  nonce: '0x2684399cc684e9818da7bf99bf84aa32912b7168'
  is: 0
  says: the authority account has sent no transaction
  for:
  - what
- id: who-sends
  source: '0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa'
  file: 'contracts/Depositor.sol'
  line: 29
  has: 'function batchDeposit('
  says: 'batchDeposit does not test its sender: any account can send it with the signature'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xea82d32a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: What happens does not say the contract has seen no calls in 90 days (header shows 0 txs)'
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: batchDeposit compares an immutable authority with the ecrecover result and
    no setter exists; the refuter agreed; its one minor objection (What happens does not say no calls were made
    in 90 days) is a missing sentence, not a false one.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 9, 25, 41 show an immutable authority set in the constructor and compared with ecrecover; auth, acode and anonce read the key, empty code and nonce 0."
  claims: "9dc0133ad1161966560c23596661dae582e66b4c7b8acf0c6f5990c6aecf41e4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositors need the key's signature and lose the batch deposit; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "336558df4e8bd5a4a3de056d57ede30af85df1e2ff9bedaf5effb0ecbffa0780"
related: []
---

## What happens

Each batch deposit needs an outer signature that ecrecover must return as the authority address. The authority is set once in the constructor, and its account holds no code and has sent no transaction. Depositors can't make the key vouch.

## Evidence

- [batchDeposit](https://etherscan.io/address/0xea82d32ab1d3775380ccdbc03f8c0a5160c0c0fa#code) compares the authority with the ecrecover result.

## Reviewer notes

### Mechanism

recover: the authority is compared with ecrecover of the outer signature. immut and ctor: the authority is an immutable assigned in the constructor. auth, acode, anonce: the stored authority, its code and its nonce at the block. Under the amended EIP-8151 only the key's own code could vouch for its signature. Depositors lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: guards: msg.value must equal 32 ether per deposit (amount).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
