---
id: contract-c8215b9c-rotate-signer-before-migrating
format: 2
title: "The executor's signed batches stop if its signer's account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the signer's account takes real code; the manager, a fixed Safe, can set another signer."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc8215b9cd704e679f299be354749c7420c8851d4#code
  proxy_of:
  copies: 1
  family: "0x2ac9aeab701bde7d605d891d6b00b13984f0bb5d0c42a84d0265a067fb53e2a3"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Have the manager Safe call setSigner with a new signer before the current signer's account replaces its 7702 delegation with code."
evidence_level: "bytecode"
checks:
- id: compare
  bytecode: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  has: "6001600160a01b03909116146110ed56"
  says: the recovered signer must equal the address stored in slot 1, which signer() reads
  for: [what, evidence-1]
- id: other-key-refused
  call: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  data: "0xd8b4618900000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001be7735fd67d20a4e70fbc941385320c74658a0de69a3cfd4ccc4baad33e35d55627dc99b358fd65a73f0a4d65cc68a6afb00e608ae85f9f5d8c61d2aebd1b0b66"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "invalid signature"
  says: an empty execute batch with a valid signature by another key (0xf39f…2266) over its calldata is refused as an invalid signature
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, notes]
- id: no-1271-legacy
  bytecode: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  has: "20c13b0b"
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, notes]
- id: self-only
  call: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  data: "0x643ad74f00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "only self"
  says: an unsigned batch entry point, well formed with an empty list, answers only the contract itself
  for: [notes]
- id: execute-calls-outside
  call: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  data: "0xbc8ffacc00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: _executeCalls with an empty batch reverts when called from outside a running batch
  for: [notes]
- id: manager-gate
  bytecode: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  has: "7f00000000000000000000000026c82fefc09f391a52a5e493581b0e9644b8fbd06001600160a01b0316330361001a57600180546001600160a01b0319166001600160a01b0392909216919091179055"
  says: setSigner reverts unless the caller is the fixed manager, then writes the new signer to slot 1
  for: [justification, action, evidence-2]
- id: signer
  call: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  fn: signer()(address)
  is: "0x000000000000000000000000b222da0f9c22ad2addcb0b0d6b150f398e44157a"
  says: the stored signer at the block
  for: [what, evidence-2]
- id: set-signer-revert
  call: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: setSigner from an unrelated account reverts
  for: [justification, evidence-2]
- id: set-signer-manager
  call: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x26c82fefc09f391a52a5e493581b0e9644b8fbd0"
  is: "0x"
  says: the same setSigner call from the manager succeeds
  for: [justification, action, evidence-2]
- id: manager-safe
  call: "0x26c82fefc09f391a52a5e493581b0e9644b8fbd0"
  fn: getThreshold()(uint256)
  is: 2
  says: the manager is a Safe that needs 2 owner signatures
  for: [justification, action, evidence-2]
- id: manager-owners
  call: "0x26c82fefc09f391a52a5e493581b0e9644b8fbd0"
  fn: getOwners()(address[])
  is:
  - "0x0833b82f58bb52b52b7200b38c67652a8536599b"
  - "0xec9a9fe433ba5b3bbc71acfbeb8a57e2376e25f2"
  - "0x2ecb1cd5d2657477aa622ccf1c556ebcade6edef"
  says: the manager Safe has 3 owners
  for: [evidence-2, notes]
- id: signer-delegated
  code: "0xb222da0f9c22ad2addcb0b0d6b150f398e44157a"
  is: delegation
  target: "0xaec9d6a9fb5446627debfcbbcda8bbc851541ef7"
  says: the signer is an EIP-7702 delegation today, which still recovers under EIP-8151
  for: [what, justification, evidence-2]
- id: signer-nonce
  nonce: "0xb222da0f9c22ad2addcb0b0d6b150f398e44157a"
  is: 14
  says: the signer's account has sent 14 transactions, so its key is live
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed batches require ecrecover to equal slot 1 (other key refused), no ERC-1271 selector, unsigned twins are only-self; setSigner answers only the fixed 2-of-3 Safe manager"
  claims: "e35a3b7acf19899c8b3bef64d401e73991369a0b3e6e387923c24e747bb894eb"
related: []
---

## What happens

This executor runs its batches only when a signature appended to the calldata recovers to the signer it stores. That signer is a 7702-delegated account, which still recovers under EIP-8151; real code in its place stops every signed path until the manager, a fixed Safe, sets another signer.

## Evidence

- [The contract](https://etherscan.io/address/0xc8215b9cd704e679f299be354749c7420c8851d4#code) runs a batch only if the signature appended to it recovers to the signer in storage slot 1; another key gets "invalid signature".
- [setSigner](https://etherscan.io/address/0xc8215b9cd704e679f299be354749c7420c8851d4#code) answers only the fixed [manager](https://etherscan.io/address/0x26c82fefc09f391a52a5e493581b0e9644b8fbd0), a 2-of-3 Safe; the [signer](https://etherscan.io/address/0xb222da0f9c22ad2addcb0b0d6b150f398e44157a) is a 7702-delegated account.

## Reviewer notes

### Mechanism

The runtime (8,697 bytes, unverified) holds six ecrecover sites, one in each signed entry point: execute (0xd8b46189), executeEth (0xbbdfe799) and four unnamed batch functions (0x6804fef4, 0x835715ad, 0xb624807d, 0xbfc495da). Each hashes the calldata without its last 65 bytes, reads v, r and s from those bytes, and requires the recovered address to equal slot 1, else "invalid signature". inputPermit and inputPermit2 take a token permit, not the stored signer's signature. setSigner (0x6c19e783) requires msg.sender to equal the immutable manager and writes slot 1. signer() reads slot 1: 0xb222da0f…, whose code is the 7702 designator for 0xaec9d6a9…, so under EIP-8151 it still recovers; real code in its place stops every signed path until the manager rotates it.

### Checks

- Header facts at block 26,590,000; row 321 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x2ac9aeab`, 1 address of the sweep runs this code.
- Probe: an empty execute batch signed over its calldata by a throwaway key (0xf39f…2266, recovery checked off chain) reaches the signer comparison and reverts "invalid signature".
- Ruled out a direct twin: the two unsigned batch functions (0x0ce049c6, 0x643ad74f) revert "only self" for any other caller, and _executeCalls reverts outside a running batch (it requires a transient slot that the batch entry points set). inputPermit calls the token's permit and inputPermit2 calls Permit2; neither reads slot 1.
- Ruled out ERC-1271: neither isValidSignature selector is in the code. Ruled out other writers of slot 1: the only SSTOREs are setSigner, setAllowedTarget (a mapping, manager only) and a mapping flag; the DELEGATECALLs go to manager-allowed batch targets or the transient target of a running batch, so only the signer's own batch or the manager can reach them.
- The manager 0x26c82fef… is a Safe 1.3.0 with 3 owners and threshold 2; the signer has nonce 14.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): dropped the claim that the permit inputs need the signer (they call the token's permit or Permit2); named the six signed entry points; added a well-formed other-key probe, the manager's successful setSigner, the manager Safe, the no-ERC-1271 and no-twin checks; action starts with a verb; Evidence split in two.
