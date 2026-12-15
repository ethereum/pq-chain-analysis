---
id: sdadelegate-4a904834-7702-own-key-only
format: 2
title: Delegate signature checks compare with the account's own address
status: confirmed
severity: INFORMATIONAL
justification: Its signature checks compare the recovered address with the account itself; a migration notice for
  the key holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  name: SDADelegate
  code: verified
  code_url: https://etherscan.io/address/0x4a904834a5d6d46243bf712dc734bc9881c373d7#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move the account's key to another signer before the account takes real code instead of this delegation.
evidence_level: source
checks:
- id: name
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 27
  has: contract SDADelegate is
  says: the contract is named SDADelegate
  for:
  - name
- id: intent
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 26
  has: is the EIP-7702 delegate
  says: its author says it is an EIP-7702 delegate
  for:
  - what
- id: fn
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 63
  has: function executeInstruction(
  says: the function is named executeInstruction
  for:
  - evidence-1
  - what
- id: first
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 90
  has: if (executionState.executionCount == 0) {
  says: the signature check runs when the instruction's executionCount is 0
  for:
  - evidence-1
- id: cmp
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 100
  has: if (signer != address(this)) revert InvalidSignature();
  says: when the executionCount is 0, executeInstruction reverts unless the recovered signer is the contract's own
    address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  lines:
  - 240
  - 243
  has: ECDSA.tryRecoverCalldata(hash, signature) == address(this)
  says: isValidSignature returns the magic value only when the recovered address is the contract's own address
  for:
  - justification
  - what
- id: ok
  call: '0xf44a6cdeb1c99f85f59087f0f909d33bf2387cd0'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x24e0e8f6ec953eb8e2a4405c9590f53dee44a6eb0b3a36219ac859b0041f5624091d639557ef1a1f89d781b79b2e71322db1995a0599e819368eb4eac547ecd11b'
  is: '0x1626ba7e'
  override:
    '0xf44a6cdeb1c99f85f59087f0f909d33bf2387cd0':
      code: '0xef01004a904834a5d6d46243bf712dc734bc9881c373d7'
  says: an account given the delegation to this code accepts a hash signed by its own key
  for:
  - action
  - justification
- id: bad
  call: '0xf44a6cdeb1c99f85f59087f0f909d33bf2387cd0'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x8b800230bd8e450958b74b02172be22e2b553b53f4071f328a65f604b3e968fe0f0fdc032a3f3c2e227d7ba263c7c4fd6374aef98ee4d934e5958159b59ed8a01c'
  is: '0x00000000'
  override:
    '0xf44a6cdeb1c99f85f59087f0f909d33bf2387cd0':
      code: '0xef01004a904834a5d6d46243bf712dc734bc9881c373d7'
  says: the same call with the hash signed by another key returns zero instead
  for:
  - justification
- id: fn2
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 155
  has: function replaceInstruction(
  says: the function is named replaceInstruction
  for:
  - what
- id: cmp2
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 179
  has: if (signer != address(this)) revert InvalidSignature();
  says: replaceInstruction reverts unless the recovered signer is the contract's own address
  for:
  - action
  - justification
  - what
- id: fn3
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 194
  has: function deactivateInstruction(
  says: the function is named deactivateInstruction
  for:
  - what
- id: cmp3
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 226
  has: if (signer != address(this)) revert InvalidSignature();
  says: deactivateInstruction reverts unless the recovered signer is the contract's own address
  for:
  - action
  - justification
  - what
- id: fn4
  source: '0x4a904834a5d6d46243bf712dc734bc9881c373d7'
  file: src/delegate/SDADelegate.sol
  line: 240
  has: function isValidSignature(
  says: the function is named isValidSignature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x4a904834, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Its signature checks compare the recovered address with the account itself;
    a migration notice for the key holder.; the refuter was agree, with no objections. The wording the refuter or
    reviewer remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new
    refuter was run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every named function has a header check; cmp, cmp2, cmp3 (lines 100, 179, 226) and sig (240-243) read the signer != address(this) compare; ok/bad differ only in signer."
  claims: "997f29420fa604b66c71ea3a28e0833e4f1e4f0b8b97f585d2275071192d847b"
related: []
---

## What happens

This EIP-7702 delegate's executeInstruction, replaceInstruction, deactivateInstruction and isValidSignature compare the recovered signer with the account itself. An account that takes it as real code can no longer sign through them.

## Evidence

- [executeInstruction](https://etherscan.io/address/0x4a904834a5d6d46243bf712dc734bc9881c373d7#code) on an instruction's first execution reverts unless the signer is the account itself.

## Reviewer notes

### Mechanism

first and cmp show that when an instruction's executionCount is 0, executeInstruction needs the recovered signer to equal the contract's own address; cmp2 and cmp3 show the same compare in replaceInstruction and deactivateInstruction. sig shows isValidSignature returns the magic value when the recovered address is the contract's own address. ok and bad run isValidSignature on a throwaway account given the delegation: its own key returns the magic value, another key returns zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for other signers in isValidSignature: sig compares only with the account itself, as ok and bad show.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
