---
id: contract-879dd17e-rotate-signer-before-migrating
format: 2
title: Signed calls stop if this contract's oracle account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle moves to real code, and the owner can replace the oracle key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x879dd17e9849858b4b2c3c2fde022fd32e267aaf'
  code: bytecode
  code_url: https://etherscan.io/address/0x879dd17e9849858b4b2c3c2fde022fd32e267aaf#code
  proxy_of: '0xa0352ead72f6db7212315dbe9703fb1485a1b6e5'
  copies: 2
  family: 668c7d93e6cacdfe1980535a3e089ff4
  upgradeable: 'yes'
  admin: '0x64af97228361e018f59cff527a65ad52f395eece'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle with changeOracle before its account takes real code; the new oracle must be an address
  with no code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xa0352ead72f6db7212315dbe9703fb1485a1b6e5'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp-load
  bytecode: '0xa0352ead72f6db7212315dbe9703fb1485a1b6e5'
  has: 61012d546001600160a01b0316612c2f612bf3611e44
  says: a signed function loads the oracle address from slot 301 (0x12d) before recovering the signer
  for:
  - evidence-1
  - justification
  - what
- id: cmp-eq
  bytecode: '0xa0352ead72f6db7212315dbe9703fb1485a1b6e5'
  has: 5b6001600160a01b031614612c5557
  says: the recovered signer is compared with that address, and only equality skips the revert
  for:
  - evidence-1
  - justification
  - what
- id: slot
  storage: '0x879dd17e9849858b4b2c3c2fde022fd32e267aaf'
  slot: 301
  is: '0x841aed43551e1cac47629149373116d43ce5c2bb'
  says: slot 301 of the proxy holds the oracle address
  for:
  - what
- id: oracle
  call: '0x879dd17e9849858b4b2c3c2fde022fd32e267aaf'
  fn: ORACLE_ADDRESS()(address)
  is: '0x841aed43551e1cac47629149373116d43ce5c2bb'
  says: the oracle the contract trusts
  for:
  - notes
- id: oracle-code
  code: '0x841aed43551e1cac47629149373116d43ce5c2bb'
  is: delegation
  target: '0x88cf071b4bf5facab6712070a671f71282188d46'
  says: the oracle account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: setter
  call: '0x879dd17e9849858b4b2c3c2fde022fd32e267aaf'
  data: '0x47c421b5000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x64af97228361e018f59cff527a65ad52f395eece'
  is: 0x
  says: changeOracle to a new address without code succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-owner
  call: '0x879dd17e9849858b4b2c3c2fde022fd32e267aaf'
  data: '0x47c421b5000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: 'Ownable: caller is not the owner'
  says: changeOracle refuses any caller but the owner
  for:
  - evidence-2
- id: refuse-code
  call: '0x879dd17e9849858b4b2c3c2fde022fd32e267aaf'
  data: '0x47c421b5000000000000000000000000841aed43551e1cac47629149373116d43ce5c2bb'
  from: '0x64af97228361e018f59cff527a65ad52f395eece'
  reverts_with: '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001310000'
  says: changeOracle refuses an address with code, a delegated account included (reason '1')
  for:
  - action
- id: owner
  call: '0x879dd17e9849858b4b2c3c2fde022fd32e267aaf'
  fn: owner()(address)
  is: '0x64af97228361e018f59cff527a65ad52f395eece'
  says: the owner that can call changeOracle
  for:
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x64af97228361e018f59cff527a65ad52f395eece'
  is: empty
  says: the owner is a key without code
  for:
  - notes
- id: owner-live
  nonce: '0x64af97228361e018f59cff527a65ad52f395eece'
  min: 52
  says: the owner key has sent 52 transactions
  for:
  - notes
- id: no1271
  bytecode: '0xa0352ead72f6db7212315dbe9703fb1485a1b6e5'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the implementation
  for:
  - notes
- id: no1271-legacy
  bytecode: '0xa0352ead72f6db7212315dbe9703fb1485a1b6e5'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the implementation
  for:
  - notes
- id: not-paused
  call: '0x879dd17e9849858b4b2c3c2fde022fd32e267aaf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: not-stopped
  call: '0x879dd17e9849858b4b2c3c2fde022fd32e267aaf'
  fn: stopped()(bool)
  is: false
  says: the contract is not stopped
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-879dd17e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy with an unverified implementation whose three signed functions accept a call only if
    ecrecover equals the stored oracle (slot 301); the owner, a live key, can set a new oracle with changeOracle,
    which refuses an address with code, so the replacement must have none. Migration notice, INFORMATIONAL (PQ-17),
    down from the study''s LOW. Bytecode evidence plus simulated calls, a candidate; the refuter agreed. Reader:
    no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode loads slot 301 and reverts unless the recovered signer equals it; the oracle is a 7702 delegation; changeOracle succeeds from owner 0x64af\u2026 and refuses others and coded addresses"
  claims: "bddf7c200856b78ca86e0c4cc5a1061578d624936960c5cdde680a4cdfc7c442"
related: []
---

## What happens

Its signed functions recover an ECDSA signer and revert unless it equals the oracle address stored in the contract. The oracle holds an EIP-7702 delegation, which keeps working; if it takes real code, those calls fail until the owner sets a new oracle.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa0352ead72f6db7212315dbe9703fb1485a1b6e5#code) compares the signer that ecrecover returns with the stored oracle address and reverts if they differ.
- The [owner](https://etherscan.io/address/0x64af97228361e018f59cff527a65ad52f395eece) can replace the oracle with changeOracle; other callers are refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is unverified; this reading is from its bytecode and a decompilation of it. Three signed entry points (two unnamed functions with a 65-byte signature, selectors 0x8f8fa9b7 and 0xbde32d5c, and a branch of 0x89d71651) hash their arguments with the Ethereum signed-message prefix, recover the signer through a shared helper that calls the ecrecover precompile with all remaining gas, load slot 301 (ORACLE_ADDRESS), and revert with 'X' unless the two are equal. changeOracle (0x47c421b5) requires msg.sender == owner (slot 151), rejects the zero address, rejects any address with code (an EIP-7702 delegated account included, since its code size is 23), rejects the current value, then writes slot 301. The owner is also the UUPS upgrade admin; a committee of three (committee[0] is the owner) can replace the owner by two votes (voteChangeOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an oracle with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the implementation's bytecode.
- Ruled out: a fixed gas amount: the precompile call passes GAS, all remaining gas.
- Ruled out: the oracle already being real code: it holds an EIP-7702 delegation, which still recovers under the change.
- Ruled out: a closed path: paused() and stopped() are both false at the block.
- Ruled out: an unused implementation: the proxy is initialized (owner and oracle set in its own storage).
- Ruled out: the study's example transaction 0xda50ea4c…c177 (block 16,570,015) calls selector 0x8455ff9e, which the current implementation does not have, so it is not cited for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
